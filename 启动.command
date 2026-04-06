#!/bin/bash
# 藏语召唤训练 · 本地启动脚本
# 双击此文件即可启动 App（需要 Python 3，macOS 自带）

cd "$(dirname "$0")"

# 如果 8888 端口已被占用，先关掉
lsof -ti:8888 | xargs kill -9 2>/dev/null
sleep 0.3

# 1 秒后自动在浏览器打开
(sleep 1 && open "http://localhost:8888") &

echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
echo "  藏语召唤训练 已启动"
echo "  地址：http://localhost:8888"
echo "  关闭此窗口即停止服务器"
echo "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"

python3 -m http.server 8888
