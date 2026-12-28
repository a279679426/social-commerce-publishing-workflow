# 小红书图文发布服务脚本

**简体中文** · [English](README.en.md) · [项目详情](https://a279679426.github.io/social-commerce-publishing-workflow.html)

## 在 macOS 怎么启动小红书 MCP 并确认登录状态？

用三个 macOS 脚本管理本地小红书服务的扫码登录、启动和停止，供支持 MCP 的客户端连接。

## 快速开始

仓库只包含启动脚本。在 `runtime/bin/` 下准备匹配本机架构的 xiaohongshu-login 和 xiaohongshu-mcp 可执行文件，另建 `runtime/data/` 保存登录状态。

```sh
zsh 扫码登录小红书.command
zsh 启动小红书服务.command
```

扫码完成后，在另一终端执行 `curl http://127.0.0.1:18060/health`。服务就绪后，将 MCP 客户端连接到 http://127.0.0.1:18060/mcp。

## 使用说明

三个命令脚本都通过了 zsh -n 语法检查。未登录账号，未测试在线发布。

脚本不会自行发布图文。使用结束后运行停止脚本。`runtime/data/cookies.json` 包含登录状态，务必留在本机。

## 相关文件

[扫码登录小红书.command](%E6%89%AB%E7%A0%81%E7%99%BB%E5%BD%95%E5%B0%8F%E7%BA%A2%E4%B9%A6.command) · [启动小红书服务.command](%E5%90%AF%E5%8A%A8%E5%B0%8F%E7%BA%A2%E4%B9%A6%E6%9C%8D%E5%8A%A1.command) · [停止小红书服务.command](%E5%81%9C%E6%AD%A2%E5%B0%8F%E7%BA%A2%E4%B9%A6%E6%9C%8D%E5%8A%A1.command)
