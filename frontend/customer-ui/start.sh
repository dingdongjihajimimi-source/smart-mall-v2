#!/bin/bash

# 确保脚本在当前目录下运行
cd "$(dirname "$0")"

APP_NAME="customer-ui"
PORT=3001
PID_FILE=".pid"

echo "🚀 启动 ${APP_NAME} (轻奢移动商城)..."

# 1. 加载 NVM 环境
export NVM_DIR="$HOME/.nvm"
if [ -s "$NVM_DIR/nvm.sh" ]; then
    \. "$NVM_DIR/nvm.sh"
    nvm use 20 > /dev/null
fi

# 2. 智能依赖检测
echo "🔍 检查依赖更新..."
if [ ! -d "node_modules" ] || [ "package.json" -nt "node_modules" ]; then
    echo "⚡ 检测到配置变更或首次运行，正在安装依赖..."
    npm install
    touch node_modules # 更新时间戳
else
    echo "✅ 依赖已是最新"
fi

# 3. 检查是否已经在运行
if [ -f "$PID_FILE" ]; then
    OLD_PID=$(cat "$PID_FILE")
    if ps -p $OLD_PID > /dev/null; then
        echo "⚠️  ${APP_NAME} 已经在运行中 (PID: $OLD_PID)"
        echo "如果是误报，请运行 ./stop.sh"
        exit 1
    else
        rm "$PID_FILE"
    fi
fi

# 4. 后台启动
echo "✨ 正在启动开发服务器..."
nohup npm run dev > app.log 2>&1 &
NEW_PID=$!
echo $NEW_PID > "$PID_FILE"

echo "✅ 服务已启动!"
echo "👉 PID: $NEW_PID"
echo "👉 访问: http://localhost:${PORT}"
echo "👉 日志: tail -f frontend/${APP_NAME}/app.log"
