---
title: "Windows"
description: "在 Windows 上，透過 Microsoft Store、已簽署的 MSI 安裝程式或可攜式 ZIP 安裝適用於 x86-64 或 ARM64 的 GitComet。檢查 Git 需求並驗證設定。"
section: Installation
sectionTitle: "安裝"
sectionOrder: 2
order: 3
origin: ai
---

選擇適合你的電腦的 x86-64 或 ARM64 組建。還需要安裝 Git 2.53 或更新版本；GitComet 使用本機 Git 執行檔執行版本庫操作。

## Microsoft Store

{% include "store-badge.njk" %}

## MSI 安裝程式

已簽署的 MSI 安裝程式是在 Windows 上安裝 GitComet 的標準方式：

1. 從 [GitComet 發行版本](https://github.com/Auto-Explore/GitComet/releases)下載適合你的處理器的 `.msi` 安裝程式。
2. 執行安裝程式。
3. 依照安裝精靈中的步驟操作。
4. 從「開始」功能表或桌面捷徑啟動 GitComet。

## 可攜式 ZIP

如果你不想執行安裝程式，也可以使用可攜式 `.zip`：

1. 從 [GitComet 發行版本](https://github.com/Auto-Explore/GitComet/releases)下載可攜式 `.zip` 檔案。
2. 將壓縮檔解壓縮到你選擇的資料夾。
3. 開啟解壓縮後的資料夾。
4. 從該資料夾中的執行檔啟動 GitComet。

## 圖形算繪器

GitComet 的 **Automatic** 算繪器設定會在支援時嘗試 DirectX 12。如果偵測或初始化失敗，它會改用 DirectX 11 啟動，並為之後的啟動儲存這個相容性偏好。如果 GitComet 執行期間 DirectX 12 發生故障，視窗會切換到 DirectX 11 而不必重新啟動，GitComet 也會儲存同樣的偏好。

更新顯示卡驅動程式後，請開啟 Global Settings → **General** → **Graphics** → **Graphics renderer**，選擇 **Automatic** 以重新嘗試 DirectX 12。變更算繪器需要重新啟動，應用程式會提供 **Restart now** 或 **Later**。只更新驅動程式或應用程式不會重設已儲存的 DirectX 11 偏好。

## 驗證

安裝後，請確認 GitComet 能正常啟動並開啟本機版本庫。

用 `Ctrl+,` 開啟 Global Settings，然後選擇 **Executables**，檢查偵測到的 Git 版本和路徑。如果透過 **System PATH** 找不到你的 Git 安裝，請使用 **Custom executable**。

要在命令列中整合差異與合併，請在安裝目錄或解壓縮後的應用程式目錄中執行 `gitcomet.exe setup`，或使用執行檔的完整路徑。參閱[差異與合併工具](/diff-and-merge-tools/)。
