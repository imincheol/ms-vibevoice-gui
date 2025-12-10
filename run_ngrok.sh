#!/bin/bash

echo "=== Ngrok 시작 ==="

# Cleanup existing ngrok
echo "기존 Ngrok 프로세스를 종료합니다..."
# Kill by process name to avoid killing the script itself
killall ngrok 2>/dev/null || true
pkill -f "ngrok http" || true
sleep 1

echo "Ngrok 터널링 시작 (포트 8000)..."
ngrok http 8000
