#!/bin/bash
rm -f debug_status.txt
echo "Starting debug..." > debug_status.txt
source venv/bin/activate >> debug_status.txt 2>&1
echo "Venv activated" >> debug_status.txt
which python >> debug_status.txt 2>&1
python --version >> debug_status.txt 2>&1
pip list >> debug_status.txt 2>&1
echo "Attempting uvicorn..." >> debug_status.txt
export MODEL_PATH="microsoft/VibeVoice-Realtime-0.5B"
export MODEL_DEVICE="mps"
export PYTHONPATH=$PYTHONPATH:$(pwd)/VibeVoice
cd VibeVoice
python -m uvicorn demo.web.app:app --host 127.0.0.1 --port 8000 >> ../debug_status.txt 2>&1
echo "Uvicorn exited" >> ../debug_status.txt
