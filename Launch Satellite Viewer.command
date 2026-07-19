#!/bin/bash

set -u

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
PORT=8501

# Finder launches .command files without the shell profile, so uv's usual
# install locations are not on PATH yet.
PATH="$HOME/.local/bin:/opt/homebrew/bin:$PATH"

pause_on_error() {
  echo
  read -r -n 1 -p "Press any key to close..."
  echo
}

echo "Opening Satellite Viewer..."
cd "$PROJECT_DIR" || {
  echo "Error: could not open project directory."
  pause_on_error
  exit 1
}

if ! command -v uv >/dev/null 2>&1; then
  echo "Error: uv is not installed (https://docs.astral.sh/uv/)."
  pause_on_error
  exit 1
fi

echo "Syncing environment (venv + deps from uv.lock)..."
uv sync --quiet || {
  echo "Error: environment sync failed."
  pause_on_error
  exit 1
}

echo "Starting app..."
echo "A browser tab will open at http://localhost:$PORT"

uv run streamlit run "$PROJECT_DIR/src/app.py" \
  --server.port "$PORT" \
  --server.headless true &

STREAMLIT_PID=$!
sleep 2
open "http://localhost:$PORT"

wait "$STREAMLIT_PID"
