---
title: "安裝 GitComet Pro"
navTitle: "安裝 GitComet Pro"
description: "從你的帳號下載適用於 Linux、macOS 或 Windows 的 GitComet Pro，將其安裝在免費版旁邊，並保持更新。"
section: pro-get-started
sectionTitle: "快速上手"
sectionOrder: 102
order: 2
reviewedVersion: "1.0.0"
origin: ai
---

GitComet Pro 從你的帳號下載，而不是從公開的下載頁面下載。

## 下載

1. 在 [pro.gitcomet.dev](https://pro.gitcomet.dev/) 登入，然後開啟 **Downloads**。
2. 選擇適合你電腦的版本，然後選擇 **Download**。
3. 每個版本都列出其 SHA-256 總和檢查碼。如果想進行驗證，請將它與你下載的檔案進行比較。

| 平台 | 套件 |
| --- | --- |
| Linux x86-64 和 ARM64 | `.deb`、`.rpm` 或 `.tar.gz` |
| macOS，Apple 晶片和 Intel | `.dmg`，已簽署並經過公證 |
| Windows x86-64 和 ARM64 | `.msi`，已簽署 |

與免費版一樣，GitComet Pro 需要 Git 2.53 或更新版本。[安裝](/installation/)頁面說明了如何檢查 Git 版本，以及如何選擇 GitComet 使用的 Git 執行檔。

## 與免費版並存安裝

GitComet Pro 作為獨立的應用程式 `gitcomet-pro` 安裝，並在每個平台上將檔案儲存在自己的 `gitcomet-pro` 資料夾中。首次啟動時，它會提供複製免費版的工作階段、主題和版本庫清單的選項。它只複製而絕不移動這些內容，因此免費版保持原樣，解除安裝 Pro 也不會影響它。

## 更新

只要裝置處於登入狀態，Pro 每天會檢查一次新版本。Global Settings → **Account** 顯示已安裝的版本和上次檢查的時間；選擇 **Check now** 可立即檢查。

有新版本時，選擇 **Download**。套件會與公布的 SHA-256 進行核對。各類套件如何完成更新，請參閱[更新](/gitcomet-pro/getting-started/#updates)。

## 下一步

[在此裝置上啟用](/pro/get-started/activate/)。
