#!/usr/bin/env bash
# Review changes with ocr (open-code-review) and Claude. Arguments go to `ocr review`:
#   scripts/ocr-review.sh                # uncommitted changes
#   scripts/ocr-review.sh --from main    # this branch
# Needs: npm i -g @alibaba-group/open-code-review, and OCR_CLAUDE_SVC_TOKEN.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

# ocr prefers ~/.opencodereview/config.json over env vars, so use a home of our own.
OCR_HOME="$(git rev-parse --absolute-git-dir)/ocr"
export OCR_HOME
export OCR_LLM_URL=https://api.anthropic.com
export OCR_LLM_PROTOCOL=anthropic
export OCR_LLM_MODEL="${OCR_MODEL:-claude-sonnet-5-5}"
export OCR_LLM_TOKEN="${OCR_CLAUDE_SVC_TOKEN:?set OCR_CLAUDE_SVC_TOKEN to an Anthropic API key}"

mkdir -p "$OCR_HOME"
exec ocr review "$@"
