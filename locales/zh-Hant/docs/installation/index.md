---
title: "安裝"
description: "透過你的平台支援的發行管道，在 macOS、Windows 或 Linux 上安裝 GitComet。"
section: Installation
sectionTitle: "安裝"
sectionOrder: 2
order: 1
origin: ai
---

使用套件管理員安裝 GitComet，或下載適合你的作業系統和處理器的版本。桌面版提供適用於 Linux、macOS 和 Windows 的 x86-64 與 ARM64 組建。

## 需求

- 系統中必須安裝 `git` 2.53 或更新版本。
- 桌面應用程式需要圖形工作階段。Linux 支援 Wayland、X11 和 WSLg。

在終端機中檢查 Git 版本：

```bash
git --version
```

Global Settings → **Executables** 會顯示 GitComet 偵測到的版本和執行檔。選擇 **System PATH**，或選擇 **Custom executable** 並指定你想用的 Git 執行檔。當桌面應用程式和終端機找到的 Git 安裝不同時，這項設定很有用。

如果 Git 版本較舊，GitComet 會顯示更新提示，並停用需要較新 Git 的功能，包括版本庫維護。如果你使用 `git-lfs` 或 `git-annex` 的大型檔案指令，請另外安裝它們；**Executables** 也會顯示這些工具是否可用。在 macOS 上，從 Finder 或 Dock 啟動的 GitComet 也會在 Homebrew 和 MacPorts 的目錄中尋找這些工具，參閱 [macOS 疑難排解](/installation/macos/#macos-troubleshooting)。

## 支援的平台

| 平台 | 安裝方式 |
| --- | --- |
| [macOS](/installation/macos/) | Homebrew 或磁碟映像檔；macOS 13 Ventura 或更新版本。 |
| [Windows](/installation/windows/) | Microsoft Store、已簽署的 MSI 安裝程式或可攜式 ZIP。 |
| [Linux](/installation/linux/) | apt、Fedora RPM、AUR、GURU、Nix、Homebrew、AppImage、`.deb` 或發行版壓縮檔。 |

## GitHub Releases

你也可以從 GitHub Releases 下載最新的預先建置執行檔和安裝程式：

- [GitComet 發行版本](https://github.com/Auto-Explore/GitComet/releases)

## 從原始碼建置

如果你想使用最新的開發版本、需要本機組建，或者上面的套件安裝方式不包含你的平台，可以從原始碼建置，這種方式在任何平台上都適用。

安裝 [Rust](https://rust-lang.org/)，版本以簽出的程式碼中 `Cargo.toml` 的要求為準，並安裝你的平台的原生建置工具：

- **Linux：** Clang、mold 3.0.0、C/C++ 工具鏈、`pkg-config`，以及 XCB 和 XKB 開發函式庫。在 Debian/Ubuntu 上，安裝 `build-essential clang pkg-config libxcb1-dev libxkbcommon-dev libxkbcommon-x11-dev`。建置之前，請依照[貢獻者設定說明](https://github.com/Auto-Explore/GitComet/blob/main/CONTRIBUTING.md#getting-started)安裝指定版本的 mold 連結器。
- **macOS：** Xcode，以及介面算繪器所需的 Metal 開發工具。
- **Windows：** 含有 **Desktop development with C++** 的 Visual Studio 2022 或 Build Tools、MSVC，以及 Windows 10/11 SDK。只有執行階段可轉散發套件不足以編譯應用程式。

```bash
git clone https://github.com/Auto-Explore/GitComet.git
cd GitComet
cargo build --release -p gitcomet --features ui-gpui,gix
cargo run --release -p gitcomet --features ui-gpui,gix -- /path/to/repo
```

建置桌面應用程式需要同時啟用上面所示的介面和 Git 後端功能。目前的貢獻者設定請參閱 [CONTRIBUTING.md](https://github.com/Auto-Explore/GitComet/blob/main/CONTRIBUTING.md)。

## 安裝檔案的位置

### GitComet 設定目錄的預設路徑

GitComet 將工作階段、設定和使用者主題儲存在每位使用者各自的應用程式資料目錄中，該目錄在首次啟動時建立。

| 平台 | 路徑 |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet`（未設定時使用 `~/.local/share/gitcomet`） |
| macOS | `~/Library/Application Support/gitcomet` |
| Windows | `%LOCALAPPDATA%\gitcomet`（未設定時使用 `%APPDATA%\gitcomet`） |

自訂主題從該目錄中的 `themes` 資料夾讀取，參閱[自訂主題](/themes/custom-themes/)。

當機記錄儲存在另外的位置，參閱[當機報告](/troubleshooting/crash-reports/)。
