#!/bin/bash

cd "$(dirname "$0")"

APP_NAME="ai-service-python"
PORT=8085
PID_FILE=".pid"
VENV_DIR="venv"

echo "🚀 启动 ${APP_NAME} (Python AI 服务)..."

# 1. 检查 Python 环境
if ! command -v python3 &> /dev/null; then
    echo "❌ 未找到 python3，请先安装 Python 3.10+"
    exit 1
fi

# 2. 创建虚拟环境（如果不存在）
if [ ! -d "$VENV_DIR" ]; then
    echo "📦 创建 Python 虚拟环境..."
    python3 -m venv $VENV_DIR
fi

# 3. 激活虚拟环境
source $VENV_DIR/bin/activate

# 4. 智能依赖检测
echo "🔍 检查依赖更新..."
if [ ! -f "$VENV_DIR/.installed" ] || [ "requirements.txt" -nt "$VENV_DIR/.installed" ]; then
    echo "⚡ 安装/更新依赖..."
    pip install -r requirements.txt -q
    touch $VENV_DIR/.installed
else
    echo "✅ 依赖已是最新"
fi

# 5. 检查 .env 文件
if [ ! -f ".env" ]; then
    echo "⚠️  未找到 .env 文件，正在从模板创建..."
    cp .env.example .env
    echo "📝 请编辑 .env 文件配置您的 API Key"
fi

# 6. 检查是否已经在运行
if [ -f "$PID_FILE" ]; then
    OLD_PID=$(cat "$PID_FILE")
    if ps -p $OLD_PID > /dev/null 2>&1; then
        echo "⚠️  ${APP_NAME} 已经在运行中 (PID: $OLD_PID)"
        echo "如需重启，请先运行 ./stop.sh"
        exit 1
    else
        rm "$PID_FILE"
    fi
fi

# 7. 后台启动
echo "✨ 正在启动服务..."
nohup python -m uvicorn app.main:app --host 0.0.0.0 --port $PORT > app.log 2>&1 &
NEW_PID=$!
echo $NEW_PID > "$PID_FILE"

sleep 2

# 8. 检查启动状态
if ps -p $NEW_PID > /dev/null 2>&1; then
    echo "✅ 服务已启动!"
    echo "👉 PID: $NEW_PID"
    echo "👉 访问: http://localhost:${PORT}"
    echo "👉 API 文档: http://localhost:${PORT}/docs"
    echo "👉 日志: tail -f backend/ai-service-python/app.log"
else
    echo "❌ 启动失败，请检查日志:"
    tail -n 20 app.log
    exit 1
fi
