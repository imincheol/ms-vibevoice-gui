#!/bin/bash
set -e

# Activate virtual environment
source venv/bin/activate

# Set environment variables
# Using the HuggingFace ID as per documentation
export MODEL_PATH="microsoft/VibeVoice-Realtime-0.5B"
export MODEL_DEVICE="mps"  # Default to MPS for Mac

# Add the repo root to PYTHONPATH so 'vibevoice' module can be imported
export PYTHONPATH=$PYTHONPATH:$(pwd)/VibeVoice

echo "VibeVoice 웹 GUI를 시작합니다..."
echo "모델 경로: $MODEL_PATH"
echo "디바이스: $MODEL_DEVICE"
echo "서버가 시작되면 http://127.0.0.1:8000 로 접속하세요."

# Run using uvicorn
# We need to point to the app object in demo/web/app.py
# Since we are in the parent directory of VibeVoice, and PYTHONPATH includes VibeVoice,
# we can refer to the module. However, uvicorn imports modules.
# Better to validly construct the module path or run python -m uvicorn ...

# Let's run from within the VibeVoice directory to be safe with relative paths if any
cd VibeVoice

# Run uvicorn
# app file is at demo/web/app.py relative to VibeVoice root
# So module is demo.web.app
python -m uvicorn demo.web.app:app --host 127.0.0.1 --port 8000
