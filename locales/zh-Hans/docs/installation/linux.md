---
title: "Linux"
description: "在 Linux 上通过 apt、Fedora RPM、AUR、GURU、Nix、Homebrew、AppImage、deb 软件包或发布版压缩包安装 GitComet，并检查桌面运行环境的要求。"
section: Installation
sectionTitle: "安装"
sectionOrder: 2
order: 4
origin: ai
---

选择适合你的发行版和处理器（x86-64 或 ARM64）的软件包。GitComet 需要 Git 2.53 或更高版本，桌面应用还需要图形会话。

## apt（Debian/Ubuntu）

在基于 Debian 的系统上使用官方 apt 仓库。

```bash
curl -fsSL https://apt.gitcomet.dev/gitcomet-archive-keyring.gpg | sudo tee /usr/share/keyrings/gitcomet-archive-keyring.gpg >/dev/null
curl -fsSL https://apt.gitcomet.dev/gitcomet.sources | sudo tee /etc/apt/sources.list.d/gitcomet.sources >/dev/null
sudo apt update
sudo apt install gitcomet
```

官方 apt 软件包已声明图形界面的运行时依赖。如果在 Debian、Ubuntu 或 WSLg 上手动下载压缩包或二进制文件，请单独安装这些依赖。GitComet 使用 Fontconfig 查找字体，使用 Vulkan 或 EGL 渲染，在 Wayland 会话中还使用 Wayland 库：

```bash
sudo apt install libfontconfig1 libxcb1 libxkbcommon0 libxkbcommon-x11-0 libvulkan1 libegl1 libwayland-client0 libwayland-egl1
```

## RPM（Fedora）

从 [GitComet 发布版本](https://github.com/Auto-Explore/GitComet/releases)下载适合你的处理器的 `.rpm`。x86-64 系统选择 `x86_64`，ARM64 选择 `aarch64`。在下载目录中安装，并将示例文件名换成你下载的软件包：

```bash
sudo dnf install ./name-of-downloaded-file.rpm
```

该 RPM 支持 Fedora 42 及更高版本，需要 glibc 2.35 或更高版本。RHEL 9 及其重构建版本使用 glibc 2.34，无法安装此软件包。

## AUR（Arch Linux）

`gitcomet-bin` 软件包在基于 Arch 的系统上安装发布版二进制文件，支持 x86-64 和 ARM64。

```bash
git clone https://aur.archlinux.org/gitcomet-bin.git
cd gitcomet-bin && makepkg -si
```

软件包页面：

- [GitComet AUR 软件包](https://aur.archlinux.org/packages/gitcomet-bin)

## GURU（Gentoo Linux）

在 Gentoo 系统上使用 GURU。

```bash
emerge --ask dev-vcs/gitcomet
```

## Homebrew

GitComet 的 Homebrew cask 会安装 Linux AppImage，并提供 `gitcomet` 命令：

```bash
brew tap auto-explore/gitcomet
brew install --cask gitcomet
```

如果你的系统无法运行 AppImage，请改用 apt、Fedora RPM、AUR 软件包、`.deb` 或发布版压缩包。

## Nix 和 NixOS

不安装直接运行 GitComet：

```bash
nix run nixpkgs#gitcomet
```

或将它添加到你的用户配置文件：

```bash
nix profile install nixpkgs#gitcomet
```

在 NixOS 上，将 GitComet 添加到系统配置：

```nix
environment.systemPackages = with pkgs; [
  gitcomet
];
```

用 `sudo nixos-rebuild switch` 应用配置。你的频道是否提供该软件包，请查看 [Nixpkgs 软件包列表](https://search.nixos.org/packages?show=gitcomet&query=gitcomet)。

## AppImage

你也可以用 Linux AppImage 手动安装 GitComet：

1. 从 [GitComet 发布版本](https://github.com/Auto-Explore/GitComet/releases)下载适合你的架构的 `.AppImage`。
2. 将文件设为可执行。
3. 运行 AppImage。

```bash
chmod +x gitcomet-v*-linux-*.AppImage
./gitcomet-v*-linux-*.AppImage
```

在下载目录中运行这些命令，并确保只有你想启动的 AppImage 与该模式匹配。直接打开 AppImage 不会把 `gitcomet` 添加到 `PATH`；[设置 difftool 和 mergetool](/diff-and-merge-tools/) 时请使用它的完整路径。

## Debian 软件包或发布版压缩包

GitHub Releases 还提供 `.deb` 软件包和 `.tar.gz` 压缩包。请选择适合你的架构的 Linux 文件。用 `sudo apt install ./name-of-downloaded-file.deb` 安装下载的 `.deb`，并将文件名换成实际的软件包名称。

如果使用压缩包，请解压并启动其中的 `gitcomet` 二进制文件。在 Debian 或 Ubuntu 上，请安装上面列出的运行时库。

## Wayland、X11 和 WSLg

GitComet 优先使用 Wayland，必要时回退到 X11。在 WSL 中，请使用 WSLg 会话，并在发行版内安装 Linux 构建和运行时库。只有终端的 WSL 会话不提供桌面应用所需的显示环境。

## 验证

```bash
git --version
gitcomet --help
```

如果使用 AppImage 或解压的二进制文件，请用实际路径代替 `gitcomet`。然后启动应用并打开一个本地仓库，以便同时验证图形环境。
