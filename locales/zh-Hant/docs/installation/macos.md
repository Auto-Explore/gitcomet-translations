---
title: "macOS"
description: "在 macOS 13 或更新版本上，透過 Homebrew 或適用於 Apple 晶片及 Intel 的磁碟映像檔安裝 GitComet。驗證 Git 設定並排解常見的啟動問題。"
section: Installation
sectionTitle: "安裝"
sectionOrder: 2
order: 2
origin: ai
---

## Homebrew

GitComet 支援 Apple 晶片和 Intel Mac 上的 macOS 13 Ventura 或更新版本。

用 [Homebrew cask](https://formulae.brew.sh/cask/gitcomet) 安裝桌面應用程式和 `gitcomet` 指令：

```bash
brew install --cask gitcomet
```

此 cask 包含 `gitcomet setup`、`difftool` 和 `mergetool` 使用的指令，不需要另外的 CLI 套件。

## 磁碟映像檔（.dmg）

如果你不想使用 Homebrew，也可以用 macOS 磁碟映像檔手動安裝 GitComet：

1. 從 [GitComet 發行版本](https://github.com/Auto-Explore/GitComet/releases)下載適用於 `arm64`（Apple 晶片）或 `x86_64`（Intel）的 `.dmg` 檔案。
2. 開啟磁碟映像檔。
3. 將 GitComet 拖到「應用程式」檔案夾。
4. 從「應用程式」啟動 GitComet。

將應用程式拖到「應用程式」不會安裝 shell 指令。你可以直接呼叫應用程式套件中的執行檔：

```bash
/Applications/GitComet.app/Contents/MacOS/gitcomet --help
```

用同一路徑執行 `setup`，即可將應用程式註冊為 [Git 差異與合併工具](/diff-and-merge-tools/)。

## macOS 疑難排解

目前公開的 macOS 下載以經過公證的磁碟映像檔形式發行。如果 macOS 顯示應用程式已損毀或無法打開，請重新下載適合你的處理器的最新版本，並取代舊的應用程式。如果問題仍然存在，回報時請附上發行版檔名和 macOS 的確切訊息。

如果 GitComet 找不到 Git，請開啟 Global Settings → **Executables**，檢查偵測到的版本和路徑。選擇 Git 2.53 或更新版本的執行檔；你現有開發工具附帶的 Git 版本可能較舊。

從 Finder、Dock 或 `open` 啟動 GitComet 時，macOS 只提供最基本的 `PATH`。GitComet 會補上終端機通常具有的目錄：Homebrew（`/opt/homebrew/bin`、`/usr/local/bin`）、MacPorts（`/opt/local/bin`），以及 `/etc/paths` 和 `/etc/paths.d` 中的項目。這樣 Git 就能找到 `git-lfs`、憑證管理員和 `gpg` 等輔助程式。只由 shell 設定檔加入的目錄（例如 `~/.cargo/bin` 或版本管理工具的目錄）中的工具仍然找不到。請在 Git 設定中用絕對路徑指定這些輔助程式，或者在終端機中用 `gitcomet` 啟動 GitComet。

## 驗證

```bash
git --version
gitcomet --help
```

如果透過磁碟映像檔安裝，請使用上面的應用程式套件內執行檔路徑。從「應用程式」啟動 GitComet 並開啟一個版本庫，即可完成驗證。
