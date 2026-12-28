#!/bin/zsh
set -eu
cd "${0:A:h}"
if [[ -f runtime/service.pid ]]; then
  pid=$(cat runtime/service.pid)
  command_line=$(/bin/ps -p "$pid" -o command= 2>/dev/null || true)
  if [[ "$command_line" == *"$PWD/runtime/bin/xiaohongshu-mcp"* ]]; then
    /bin/kill -TERM "$pid"
    print "已停止本次后台启动的小红书服务。"
  else
    print "本次后台服务已停止；如从终端手动启动，请在相应终端按 Ctrl+C。"
  fi
else
  print "如从终端手动启动，请在相应终端按 Ctrl+C。"
fi
read "?按回车关闭窗口"
