#!/bin/bash
set -e

echo "=== VibeVoice 로컬 서버 시작 ==="

# Cleanup existing server
echo "기존 VibeVoice 서버 프로세스를 종료합니다..."
pkill -f "demo.web.app:app" || true
# Wait for port release
sleep 2

# Activate virtual environment
source venv/bin/activate

# Set environment variables
export MODEL_PATH="microsoft/VibeVoice-Realtime-0.5B"
export MODEL_DEVICE="mps"

# Add the repo root to PYTHONPATH so 'vibevoice' module can be imported
export PYTHONPATH=$PYTHONPATH:$(pwd)/VibeVoice

echo "설정 로드 완료."
echo "모델: $MODEL_PATH"
echo "장치: $MODEL_DEVICE"
echo "서버 주소: http://127.0.0.1:8000"

# Run from within the VibeVoice directory
cd VibeVoice

python -m uvicorn demo.web.app:app --host 127.0.0.1 --port 8000
