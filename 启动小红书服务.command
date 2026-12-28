#!/bin/zsh
set -eu
cd "${0:A:h}"
umask 077
export COOKIES_PATH="$PWD/runtime/data/cookies.json"
if /usr/bin/curl -fsS --max-time 2 http://127.0.0.1:18060/health >/dev/null 2>&1; then
  print "小红书服务已在运行：http://127.0.0.1:18060/mcp"
  read "?按回车关闭窗口"
  exit 0
fi
print "正在启动小红书发布服务，关闭此终端或按 Ctrl+C 可停止。"
print "MCP 地址：http://127.0.0.1:18060/mcp"
print "这是一项后台服务，没有自带网页管理界面。登录请双击扫码登录小红书。"
exec ./runtime/bin/xiaohongshu-mcp -port 127.0.0.1:18060 -headless=false
