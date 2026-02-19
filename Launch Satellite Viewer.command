#!/bin/bash

set -u

PROJECT_DIR="$(cd "$(dirname "$0")" && pwd)"
VENV_DIR="$PROJECT_DIR/venv"
PYTHON_BIN="$VENV_DIR/bin/python3"
PIP_BIN="$VENV_DIR/bin/pip"
PORT=8501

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

if ! command -v python3 >/dev/null 2>&1; then
  echo "Error: python3 is not installed."
  pause_on_error
  exit 1
fi

if [ ! -x "$PYTHON_BIN" ]; then
  echo "Creating virtual environment (venv)..."
  python3 -m venv "$VENV_DIR" || {
    echo "Error: failed to create virtual environment."
    pause_on_error
    exit 1
  }
fi

if ! "$PYTHON_BIN" -c "import numpy, plotly, skyfield, streamlit; from PIL import Image" >/dev/null 2>&1; then
  echo "Installing required packages..."
  "$PIP_BIN" install --upgrade pip
  "$PIP_BIN" install -r "$PROJECT_DIR/requirements.txt" || {
    echo "Error: package installation failed."
    pause_on_error
    exit 1
  }
fi

echo "Starting app..."
echo "A browser tab will open at http://localhost:$PORT"

"$PYTHON_BIN" -m streamlit run "$PROJECT_DIR/src/app.py" \
  --server.port "$PORT" \
  --server.headless true &

STREAMLIT_PID=$!
sleep 2
open "http://localhost:$PORT"

wait "$STREAMLIT_PID"
