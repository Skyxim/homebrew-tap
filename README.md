# Skyxim Homebrew Tap

Skyxim 个人开源项目的通用 Homebrew Tap，统一收录 CLI 工具（`Formula/`）与 macOS 应用（`Casks/`）。

## 添加 Tap

```bash
brew tap skyxim/tap
```

## 已收录项目

### Formulae（CLI 工具）

| 名称 | 说明 | 安装命令 |
| --- | --- | --- |
| [agent-switch](https://github.com/Skyxim/agent-switch) (`ags`) | AI Agent（Codex & Antigravity）多账号凭证切换与配额管理工具 | `brew install skyxim/tap/agent-switch` |

### Casks（macOS 应用）

| 名称 | 说明 | 安装命令 |
| --- | --- | --- |
| Blink | macOS 26+ Apple Silicon 原生极速截屏与贴图软件，内置 OCR 与可选智能隐私打码（GPLv3，待首个正式版 Release 发布后由 CI 自动同步） | `brew install --cask --no-quarantine skyxim/tap/blink` |

> **关于 ad-hoc 签名应用**：开源分发的 macOS 应用（如 Blink）采用 ad-hoc 签名且未经 Apple 公证。安装时建议附加 `--no-quarantine`；若首次启动遇到 Gatekeeper 提示，可执行 `xattr -cr /Applications/Blink.app`。

## 更新软件

```bash
brew update
brew upgrade skyxim/tap/agent-switch
brew upgrade --cask skyxim/tap/blink
```
