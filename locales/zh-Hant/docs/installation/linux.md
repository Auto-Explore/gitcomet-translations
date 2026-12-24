---
title: "Linux"
description: "在 Linux 上透過 apt、Fedora RPM、AUR、GURU、Nix、Homebrew、AppImage、deb 套件或發行版壓縮檔安裝 GitComet，並檢查桌面執行環境的需求。"
section: Installation
sectionTitle: "安裝"
sectionOrder: 2
order: 4
origin: ai
---

選擇適合你的發行版和處理器（x86-64 或 ARM64）的套件。GitComet 需要 Git 2.53 或更新版本，桌面應用程式還需要圖形工作階段。

## apt（Debian/Ubuntu）

在以 Debian 為基礎的系統上使用官方 apt 套件庫。

```bash
curl -fsSL https://apt.gitcomet.dev/gitcomet-archive-keyring.gpg | sudo tee /usr/share/keyrings/gitcomet-archive-keyring.gpg >/dev/null
curl -fsSL https://apt.gitcomet.dev/gitcomet.sources | sudo tee /etc/apt/sources.list.d/gitcomet.sources >/dev/null
sudo apt update
sudo apt install gitcomet
```

官方 apt 套件已宣告圖形介面的執行階段相依套件。如果在 Debian、Ubuntu 或 WSLg 上手動下載壓縮檔或執行檔，請另外安裝這些套件。GitComet 使用 Fontconfig 尋找字型，使用 Vulkan 或 EGL 算繪，在 Wayland 工作階段中還會使用 Wayland 函式庫：

```bash
sudo apt install libfontconfig1 libxcb1 libxkbcommon0 libxkbcommon-x11-0 libvulkan1 libegl1 libwayland-client0 libwayland-egl1
```

## RPM（Fedora）

從 [GitComet 發行版本](https://github.com/Auto-Explore/GitComet/releases)下載適合你的處理器的 `.rpm`。x86-64 系統選擇 `x86_64`，ARM64 選擇 `aarch64`。在下載目錄中安裝，並將範例檔名換成你下載的套件：

```bash
sudo dnf install ./name-of-downloaded-file.rpm
```

此 RPM 支援 Fedora 42 及更新版本，需要 glibc 2.35 或更新版本。RHEL 9 及其重新建置的版本使用 glibc 2.34，無法安裝此套件。

## AUR（Arch Linux）

`gitcomet-bin` 套件在以 Arch 為基礎的系統上安裝發行版執行檔，支援 x86-64 和 ARM64。

```bash
git clone https://aur.archlinux.org/gitcomet-bin.git
cd gitcomet-bin && makepkg -si
```

套件頁面：

- [GitComet AUR 套件](https://aur.archlinux.org/packages/gitcomet-bin)

## GURU（Gentoo Linux）

在 Gentoo 系統上使用 GURU。

```bash
emerge --ask dev-vcs/gitcomet
```

## Homebrew

GitComet 的 Homebrew cask 會安裝 Linux AppImage，並提供 `gitcomet` 指令：

```bash
brew tap auto-explore/gitcomet
brew install --cask gitcomet
```

如果你的系統無法執行 AppImage，請改用 apt、Fedora RPM、AUR 套件、`.deb` 或發行版壓縮檔。

## Nix 和 NixOS

不安裝直接執行 GitComet：

```bash
nix run nixpkgs#gitcomet
```

或將它加入你的使用者設定檔：

```bash
nix profile install nixpkgs#gitcomet
```

在 NixOS 上，將 GitComet 加入系統設定：

```nix
environment.systemPackages = with pkgs; [
  gitcomet
];
```

用 `sudo nixos-rebuild switch` 套用設定。你的頻道是否提供此套件，請查看 [Nixpkgs 套件清單](https://search.nixos.org/packages?show=gitcomet&query=gitcomet)。

## AppImage

你也可以用 Linux AppImage 手動安裝 GitComet：

1. 從 [GitComet 發行版本](https://github.com/Auto-Explore/GitComet/releases)下載適合你的架構的 `.AppImage`。
2. 將檔案設為可執行。
3. 執行 AppImage。

```bash
chmod +x gitcomet-v*-linux-*.AppImage
./gitcomet-v*-linux-*.AppImage
```

在下載目錄中執行這些指令，並確認只有你想啟動的 AppImage 符合該模式。直接開啟 AppImage 不會把 `gitcomet` 加入 `PATH`；[設定 difftool 和 mergetool](/diff-and-merge-tools/) 時請使用它的完整路徑。

## Debian 套件或發行版壓縮檔

GitHub Releases 還提供 `.deb` 套件和 `.tar.gz` 壓縮檔。請選擇適合你的架構的 Linux 檔案。用 `sudo apt install ./name-of-downloaded-file.deb` 安裝下載的 `.deb`，並將檔名換成實際的套件名稱。

如果使用壓縮檔，請解壓縮並啟動其中的 `gitcomet` 執行檔。在 Debian 或 Ubuntu 上，請安裝上面列出的執行階段函式庫。

## Wayland、X11 和 WSLg

GitComet 優先使用 Wayland，必要時改用 X11。在 WSL 中，請使用 WSLg 工作階段，並在發行版內安裝 Linux 組建和執行階段函式庫。只有終端機的 WSL 工作階段不提供桌面應用程式所需的顯示環境。

## 驗證

```bash
git --version
gitcomet --help
```

如果使用 AppImage 或解壓縮的執行檔，請用實際路徑代替 `gitcomet`。然後啟動應用程式並開啟一個本機版本庫，以便同時驗證圖形環境。
