#!/usr/bin/env bash
set -euo pipefail

# 1. Validate that a file was passed as an argument
if [[ $# -lt 1 ]]; then
  echo "Usage: $0 <path_to_wav_file>" >&2
  exit 1
fi

INPUT_WAV="$1"

if [[ ! -f "$INPUT_WAV" ]]; then
  echo "Error: File '$INPUT_WAV' does not exist." >&2
  exit 1
fi

# 2. Get the project root path regardless of where the script is run from
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
VENV_DIR="${SCRIPT_DIR}/.venv"

# 3. Activate the local virtual environment if it exists
if [[ -f "${VENV_DIR}/bin/activate" ]]; then
  # shellcheck source=/dev/null
  source "${VENV_DIR}/bin/activate"
else
  echo "Error: No .venv found in ${VENV_DIR}." >&2
  exit 1
fi

# 4. Verify that ffmpeg is installed
if ! command -v ffmpeg >/dev/null 2>&1; then
  echo "Error: ffmpeg is not installed. Install it with: brew install ffmpeg" >&2
  exit 1
fi

FILENAME="$(basename -- "$INPUT_WAV")"
BASENAME="${FILENAME%.*}"
WORK_DIR="${SCRIPT_DIR}/songs/${BASENAME}"
PADDED_WAV="${WORK_DIR}/${BASENAME}_padded.wav"

mkdir -p "${WORK_DIR}/midi"

echo "1/3 Standardizing audio and adding 4s of initial silence..."
ffmpeg -hide_banner -loglevel error -y -i "$INPUT_WAV" \
  -af "adelay=4000|4000" \
  -ar 44100 -ac 2 -sample_fmt s16 \
  "$PADDED_WAV"

echo "2/3 Separating stems (guitar and bass) with Demucs (using GPU MPS)..."
demucs -n htdemucs_6s -d mps -o "${WORK_DIR}/stems" "$PADDED_WAV"

STEM_DIR="${WORK_DIR}/stems/htdemucs_6s/${BASENAME}_padded"

echo "3/3 Transcribing guitar and bass to MIDI with Basic Pitch (CoreML)..."
basic-pitch --model-serialization coreml "${WORK_DIR}/midi" "${STEM_DIR}/guitar.wav" "${STEM_DIR}/bass.wav"

echo ""
echo "Done! Files generated in: ${WORK_DIR}"
echo "  - Base audio: ${PADDED_WAV}"
echo "  - MIDI Guitar: ${WORK_DIR}/midi/guitar_basic_pitch.mid"
echo "  - MIDI Bass: ${WORK_DIR}/midi/bass_basic_pitch.mid"