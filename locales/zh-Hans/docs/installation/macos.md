---
title: "macOS"
description: "在 macOS 13 或更高版本上，通过 Homebrew 或适用于 Apple 芯片及 Intel 的磁盘映像安装 GitComet。验证 Git 设置并排除常见的启动问题。"
section: Installation
sectionTitle: "安装"
sectionOrder: 2
order: 2
origin: ai
---

## Homebrew

GitComet 支持 Apple 芯片和 Intel Mac 上的 macOS 13 Ventura 或更高版本。

用 [Homebrew cask](https://formulae.brew.sh/cask/gitcomet) 安装桌面应用和 `gitcomet` 命令：

```bash
brew install --cask gitcomet
```

该 cask 包含 `gitcomet setup`、`difftool` 和 `mergetool` 使用的命令，不需要单独的 CLI 软件包。

## 磁盘映像（.dmg）

如果你不想使用 Homebrew，也可以用 macOS 磁盘映像手动安装 GitComet：

1. 从 [GitComet 发布版本](https://github.com/Auto-Explore/GitComet/releases)下载适用于 `arm64`（Apple 芯片）或 `x86_64`（Intel）的 `.dmg` 文件。
2. 打开磁盘映像。
3. 将 GitComet 拖到“应用程序”文件夹。
4. 从“应用程序”启动 GitComet。

将应用拖到“应用程序”不会安装 shell 命令。你可以直接调用应用包中的可执行文件：

```bash
/Applications/GitComet.app/Contents/MacOS/gitcomet --help
```

用同一路径运行 `setup`，即可将应用注册为 [Git 差异与合并工具](/diff-and-merge-tools/)。

## macOS 故障排除

目前公开的 macOS 下载以经过公证的磁盘映像形式发布。如果 macOS 提示应用已损坏或无法打开，请重新下载适合你的处理器的最新版本，并替换旧的应用。如果问题仍然存在，报告时请附上发布版文件名和 macOS 的确切提示信息。

如果 GitComet 找不到 Git，请打开 Global Settings → **Executables**，检查检测到的版本和路径。选择 Git 2.53 或更高版本的可执行文件；你现有开发工具附带的 Git 版本可能较旧。

从 Finder、Dock 或 `open` 启动 GitComet 时，macOS 只提供最基本的 `PATH`。GitComet 会补上终端通常具有的目录：Homebrew（`/opt/homebrew/bin`、`/usr/local/bin`）、MacPorts（`/opt/local/bin`），以及 `/etc/paths` 和 `/etc/paths.d` 中的条目。这样 Git 就能找到 `git-lfs`、凭据管理器和 `gpg` 等辅助程序。只由 shell 配置文件添加的目录（例如 `~/.cargo/bin` 或版本管理器的目录）中的工具仍然找不到。请在 Git 配置中用绝对路径指定这些辅助程序，或者在终端中用 `gitcomet` 启动 GitComet。

## 验证

```bash
git --version
gitcomet --help
```

如果通过磁盘映像安装，请使用上面的应用包内可执行文件路径。从“应用程序”启动 GitComet 并打开一个仓库，即可完成验证。
