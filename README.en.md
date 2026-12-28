# Xiaohongshu MCP Launch Scripts

[简体中文](README.md) · **English** · [Project details](https://a279679426.github.io/en/social-commerce-publishing-workflow.html)

## How do I start and stop a Xiaohongshu MCP server on macOS?

Manage QR login, startup and shutdown for a local Xiaohongshu MCP service with three macOS scripts.

## Quick start

The repository contains wrappers only. Place compatible xiaohongshu-login and xiaohongshu-mcp binaries in `runtime/bin/` and create `runtime/data/` for session state.

```sh
zsh 扫码登录小红书.command
zsh 启动小红书服务.command
```

After signing in, run `curl http://127.0.0.1:18060/health` in another terminal. Connect your MCP client to http://127.0.0.1:18060/mcp once healthy.

## Usage notes

All three command files passed zsh -n syntax checks. No account login or online publishing was tested.

The scripts do not publish posts on their own. Run the stop script after use. Keep `runtime/data/cookies.json` private on your machine.

## Files and resources

[扫码登录小红书.command](%E6%89%AB%E7%A0%81%E7%99%BB%E5%BD%95%E5%B0%8F%E7%BA%A2%E4%B9%A6.command) · [启动小红书服务.command](%E5%90%AF%E5%8A%A8%E5%B0%8F%E7%BA%A2%E4%B9%A6%E6%9C%8D%E5%8A%A1.command) · [停止小红书服务.command](%E5%81%9C%E6%AD%A2%E5%B0%8F%E7%BA%A2%E4%B9%A6%E6%9C%8D%E5%8A%A1.command)
