#!/bin/bash

cd "$(dirname "$0")"

APP_NAME="ai-service-python"
PID_FILE=".pid"
PORT=8085

echo "🛑 停止 ${APP_NAME}..."

if [ -f "$PID_FILE" ]; then
    PID=$(cat "$PID_FILE")
    if ps -p $PID > /dev/null 2>&1; then
        kill $PID
        echo "✅ 已停止进程 $PID"
        rm "$PID_FILE"
    else
        echo "⚠️  进程 $PID 不存在，清理 PID 文件"
        rm "$PID_FILE"
    fi
else
    # Fallback: 通过端口查找
    PID=$(lsof -t -i:$PORT 2>/dev/null)
    if [ ! -z "$PID" ]; then
        kill $PID
        echo "✅ 通过端口 $PORT 停止了进程 $PID"
    else
        echo "⚠️  未找到运行中的 ${APP_NAME} 服务"
    fi
fi
