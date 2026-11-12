#!/usr/bin/env bash
set -euo pipefail

# 1. Validar que se pasó un archivo como argumento
if [[ $# -lt 1 ]]; then
  echo "Uso: $0 <ruta_al_archivo.wav>" >&2
  exit 1
fi

INPUT_WAV="$1"

if [[ ! -f "$INPUT_WAV" ]]; then
  echo "Error: El archivo '$INPUT_WAV' no existe." >&2
  exit 1
fi

# 2. Obtener la ruta raíz del proyecto sin importar desde dónde se ejecute el script
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VENV_DIR="${SCRIPT_DIR}/.venv"

# 3. Activar el entorno virtual local si existe
if [[ -f "${VENV_DIR}/bin/activate" ]]; then
  # shellcheck source=/dev/null
  source "${VENV_DIR}/bin/activate"
else
  echo "Error: No se encontró .venv en ${VENV_DIR}." >&2
  exit 1
fi

# 4. Verificar que ffmpeg esté instalado
if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "Error: ffmpeg no está instalado. Instálalo con: brew install ffmpeg" >&2
  exit 1
fi

FILENAME="$(basename -- "$INPUT_WAV")"
BASENAME="${FILENAME%.*}"
WORK_DIR="${SCRIPT_DIR}/songs/${BASENAME}"
PADDED_WAV="${WORK_DIR}/${BASENAME}_padded.wav"

mkdir -p "${WORK_DIR}/midi"

echo "1/3 Estandarizando audio y agregando 4s de silencio inicial..."
ffmpeg -hide_banner -loglevel error -y -i "$INPUT_WAV" \
  -af "adelay=4000|4000" \
  -ar 44100 -ac 2 -sample_fmt s16 \
  "$PADDED_WAV"

echo "2/3 Separando stems (guitarra y bajo) con Demucs (usando GPU MPS)..."
demucs -n htdemucs_6s -d mps -o "${WORK_DIR}/stems" "$PADDED_WAV"

STEM_DIR="${WORK_DIR}/stems/htdemucs_6s/${BASENAME}_padded"

echo "3/3 Transcribiendo guitarra y bajo a MIDI con Basic Pitch (CoreML)..."
basic-pitch --model-serialization coreml "${WORK_DIR}/midi" "${STEM_DIR}/guitar.wav" "${STEM_DIR}/bass.wav"

echo ""
echo "¡Listo! Archivos generados en: ${WORK_DIR}"
echo "  - Audio base: ${PADDED_WAV}"
echo "  - MIDI Guitarra: ${WORK_DIR}/midi/guitar_basic_pitch.mid"
echo "  - MIDI Bajo: ${WORK_DIR}/midi/bass_basic_pitch.mid"

