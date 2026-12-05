#!/bin/bash
cd "$(dirname "$0")" || exit 1
PORT=8000
IP=$(ipconfig getifaddr en0 2>/dev/null || ipconfig getifaddr en1 2>/dev/null)
echo ""
echo "野心公司 · 本地测试服务"
echo "----------------------------------------"
echo "让 iPhone 和这台 Mac 连同一个 Wi-Fi，"
echo "然后用 Safari 打开："
if [ -n "$IP" ]; then
  echo "  http://$IP:$PORT"
else
  echo "  http://localhost:$PORT"
  echo "（没有拿到局域网 IP，请检查 Wi-Fi）"
fi
echo ""
echo "不要用微信内置浏览器；复制到 Safari 打开。"
echo "按 Ctrl+C 停止服务。"
echo "----------------------------------------"
echo ""
python3 -m http.server "$PORT"
