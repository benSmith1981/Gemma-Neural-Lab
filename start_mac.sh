#!/bin/bash
set -e
cd "$(dirname "$0")"
if ! command -v ollama >/dev/null 2>&1; then
  echo "Ollama is not installed or not on PATH. Install it from https://ollama.com/download"
  exit 1
fi
ollama pull gemma3:1b
python3 -m venv .venv 2>/dev/null || true
source .venv/bin/activate
python -m pip install --upgrade pip
pip install -r requirements.txt
echo "Starting Gemma Neural Lab at http://localhost:8501"
streamlit run app.py
