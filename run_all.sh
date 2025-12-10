#!/bin/bash
set -e

echo "=== VibeVoice 전체 실행 (서버 + Ngrok) ==="

# Trap Ctrl+C to kill background processes
trap "kill 0" EXIT

# 1. Cleanup
echo "[초기화] 기존 프로세스 정리 중..."
pkill -f "demo.web.app:app" || true
killall ngrok 2>/dev/null || true
sleep 1

# 2. Start local server in background
echo "[1/3] 로컬 서버 시작 중 (백그라운드)..."
# We stream logs to server.log
./run_local.sh > server.log 2>&1 &
SERVER_PID=$!

# 3. Wait for server to be ready
echo "서버가 8000번 포트에서 시작되기를 기다리는 중..."
MAX_RETRIES=30
COUNT=0
URL="http://127.0.0.1:8000"

while ! lsof -i :8000 -sTCP:LISTEN >/dev/null; do
    sleep 1
    COUNT=$((COUNT+1))
    if [ $COUNT -ge $MAX_RETRIES ]; then
        echo "❌ 오류: 서버가 $MAX_RETRIES초 내에 시작되지 않았습니다."
        echo "=== server.log 내용 ==="
        cat server.log
        echo "======================="
        kill $SERVER_PID
        exit 1
    fi
done

echo "✅ 서버 준비 완료!"

# 4. Open Local Browser
echo "[2/3] 로컬 브라우저 실행 (GUI)..."
open "$URL" || echo "브라우저를 자동으로 열 수 없습니다. $URL 로 접속하세요."

# 5. Start Ngrok
echo "[3/3] Ngrok 터널 시작..."
./run_ngrok.sh
