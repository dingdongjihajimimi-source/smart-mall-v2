#!/bin/bash

# 确保脚本在当前目录下运行
cd "$(dirname "$0")"

APP_NAME="customer-ui"
PID_FILE=".pid"

echo "🛑 停止 ${APP_NAME}..."

if [ -f "$PID_FILE" ]; then
    PID=$(cat "$PID_FILE")
    if ps -p $PID > /dev/null; then
        kill $PID
        echo "✅ 已停止进程 $PID"
        rm "$PID_FILE"
    else
        echo "⚠️  进程 $PID 不存在，清理 PID 文件"
        rm "$PID_FILE"
    fi
else
    # Fallback: 尝试通过端口查找 (适用于未通过脚本启动的情况)
    # create-vite 默认端口 3001 (在 vite.config.ts 中配置)
    PID=$(lsof -t -i:3001)
    if [ ! -z "$PID" ]; then
        kill $PID
        echo "✅ 通过端口 3001 停止了进程 $PID"
    else
        echo "⚠️  未找到运行中的 ${APP_NAME} 服务"
    fi
fi
