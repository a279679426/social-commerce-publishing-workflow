#!/bin/zsh
set -eu
cd "${0:A:h}"
umask 077
export COOKIES_PATH="$PWD/runtime/data/cookies.json"
print "请使用小红书 App 扫描浏览器中的二维码，登录成功后程序会保存登录状态。"
./runtime/bin/xiaohongshu-login
print "登录检查已完成。"
read "?按回车关闭窗口"
