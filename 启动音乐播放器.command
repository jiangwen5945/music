#!/bin/bash
# musicdl Web 播放器（Soundtrack · 声轨）一键启动
ROOT="$(cd "$(dirname "$0")" && pwd)"
cd "$ROOT/app" || exit 1
export PORT=8899
URL="http://127.0.0.1:8899"

if curl -s -o /dev/null --max-time 2 "$URL/"; then
    echo "服务已在运行，直接打开：$URL"
    open "$URL"
    exit 0
fi

echo "🎵 启动中，浏览器会自动打开：$URL"
echo "（关闭这个终端窗口，或按 Ctrl+C 即可停止）"
( sleep 3; open "$URL" ) &
exec "$ROOT/.venv/bin/python" app.py
