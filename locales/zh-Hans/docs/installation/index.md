---
title: "安装"
description: "通过你的平台支持的发布渠道，在 macOS、Windows 或 Linux 上安装 GitComet。"
section: Installation
sectionTitle: "安装"
sectionOrder: 2
order: 1
origin: ai
---

使用包管理器安装 GitComet，或下载适合你的操作系统和处理器的版本。桌面版提供适用于 Linux、macOS 和 Windows 的 x86-64 与 ARM64 构建。

## 要求

- 系统中必须安装 `git` 2.53 或更高版本。
- 桌面应用需要图形会话。Linux 支持 Wayland、X11 和 WSLg。

在终端中检查 Git 版本：

```bash
git --version
```

Global Settings → **Executables** 会显示 GitComet 检测到的版本和可执行文件。选择 **System PATH**，或选择 **Custom executable** 并指定你想用的 Git 可执行文件。当桌面应用和终端找到的 Git 安装不同时，这个设置很有用。

如果 Git 版本较旧，GitComet 会显示更新提示，并停用需要较新 Git 的功能，包括仓库维护。如果你使用 `git-lfs` 或 `git-annex` 的大文件命令，请单独安装它们；**Executables** 也会显示这些工具是否可用。在 macOS 上，从 Finder 或 Dock 启动的 GitComet 还会在 Homebrew 和 MacPorts 的目录中查找这些工具，参阅 [macOS 故障排除](/installation/macos/#macos-troubleshooting)。

## 支持的平台

| 平台 | 安装方式 |
| --- | --- |
| [macOS](/installation/macos/) | Homebrew 或磁盘映像；macOS 13 Ventura 或更高版本。 |
| [Windows](/installation/windows/) | Microsoft Store、已签名的 MSI 安装程序或便携版 ZIP。 |
| [Linux](/installation/linux/) | apt、Fedora RPM、AUR、GURU、Nix、Homebrew、AppImage、`.deb` 或发布版压缩包。 |

## GitHub Releases

你也可以从 GitHub Releases 下载最新的预构建二进制文件和安装程序：

- [GitComet 发布版本](https://github.com/Auto-Explore/GitComet/releases)

## 从源代码构建

如果你想使用最新的开发版本、需要本地构建，或者上面的软件包安装方式不包含你的平台，可以从源代码构建，这种方式在任何平台上都适用。

安装 [Rust](https://rust-lang.org/)，版本以检出的代码中 `Cargo.toml` 的要求为准，并安装你的平台的原生构建工具：

- **Linux：** Clang、mold 3.0.0、C/C++ 工具链、`pkg-config`，以及 XCB 和 XKB 开发库。在 Debian/Ubuntu 上，安装 `build-essential clang pkg-config libxcb1-dev libxkbcommon-dev libxkbcommon-x11-dev`。构建之前，请按照[贡献者设置说明](https://github.com/Auto-Explore/GitComet/blob/main/CONTRIBUTING.md#getting-started)安装指定版本的 mold 链接器。
- **macOS：** Xcode，以及界面渲染器所需的 Metal 开发工具。
- **Windows：** 带有 **Desktop development with C++** 的 Visual Studio 2022 或 Build Tools、MSVC，以及 Windows 10/11 SDK。仅有运行时可再发行组件不足以编译应用。

```bash
git clone https://github.com/Auto-Explore/GitComet.git
cd GitComet
cargo build --release -p gitcomet --features ui-gpui,gix
cargo run --release -p gitcomet --features ui-gpui,gix -- /path/to/repo
```

构建桌面应用需要同时启用上面所示的界面和 Git 后端功能。当前的贡献者设置请参阅 [CONTRIBUTING.md](https://github.com/Auto-Explore/GitComet/blob/main/CONTRIBUTING.md)。

## 安装文件的位置

### GitComet 设置目录的默认路径

GitComet 将会话、设置和用户主题保存在每个用户各自的应用数据目录中，该目录在首次启动时创建。

| 平台 | 路径 |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet`（未设置时使用 `~/.local/share/gitcomet`） |
| macOS | `~/Library/Application Support/gitcomet` |
| Windows | `%LOCALAPPDATA%\gitcomet`（未设置时使用 `%APPDATA%\gitcomet`） |

自定义主题从该目录中的 `themes` 文件夹读取，参阅[自定义主题](/themes/custom-themes/)。

崩溃日志保存在另外的位置，参阅[崩溃报告](/troubleshooting/crash-reports/)。
