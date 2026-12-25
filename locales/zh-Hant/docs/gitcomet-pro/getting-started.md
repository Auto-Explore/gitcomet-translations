---
title: "開始使用 GitComet Pro"
navTitle: "快速上手"
description: "選擇 GitComet Pro 方案，將其下載並安裝在免費版旁邊，把電腦連接到你的帳號，並保持 GitComet Pro 為最新版本。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 2
origin: ai
---

GitComet Pro 需要一個帳號和一個授權，並且要在使用它的每台電腦上進行一次性連接。你的帳號、授權、裝置和下載都在 [pro.gitcomet.dev/app](https://pro.gitcomet.dev/app) 的帳號應用程式中管理。

## 方案

| 方案 | 適用於 | 付費方式 |
| --- | --- | --- |
| **個人授權** | 你自己的工作，個人或商業用途皆可。 | 按月或按年訂閱。 |
| **組織授權** | 團隊。一張發票，席位由你自己管理。 | 每個席位按月或按年訂閱，每次購買 2 到 500 個席位。 |
| **搶先體驗授權（Early Access License）** | 在優惠開放期間持有搶先體驗邀請碼的使用者。 | 一次性付款。 |

[價格頁面](https://pro.gitcomet.dev/)顯示目前價格。每個方案都包含 GitComet Pro 的全部功能。每個帳號最多可以連接五台電腦；請參閱[連接這台電腦](#connect-this-computer)。

按月訂閱可以改為按年計費。請選擇 **Licence & billing** 下的 **Switch to yearly**；如果是組織授權，則在 **Organisation → Seats & billing** 下選擇。年度價格從下次續訂時開始生效，切換時不會收取任何費用，並且在此之前你都可以復原切換。

使用組織授權時，組織管理員在帳號應用程式的 **Organisation → Invitations** 中邀請成員。每位接受邀請的成員占用一個席位，並使用自己的帳號登入。席位和帳單位於 **Organisation → Seats & billing** 下。

## 建立帳號並購買授權

1. 開啟 [pro.gitcomet.dev](https://pro.gitcomet.dev/) 並建立帳號。
2. 驗證你的電子郵件地址。購買授權和連接電腦都需要先完成這一步。
3. 選擇方案並完成付款。隨後，你的授權會顯示在 **Licence & billing** 下。

我們建議在帳號的安全性設定中加入第二重驗證，即驗證器應用程式或通行密鑰。它可以保護你的授權和帳單。

## 下載和安裝

在帳號應用程式中開啟 **Download**，選擇適合你電腦的版本。每個下載連結在十分鐘後過期，頁面會顯示每個檔案的 SHA-256 總和檢查碼，方便你驗證下載內容。

| 平台 | 套件 |
| --- | --- |
| Linux x86-64 和 ARM64 | `.deb`、`.rpm` 或 `.tar.gz` |
| macOS（Apple 晶片和 Intel） | `.dmg` |
| Windows x86-64 和 ARM64 | `.msi` |

GitComet Pro 與免費版並存安裝。兩個應用程式以及它們的設定和當機記錄都分開儲存：免費版使用 `gitcomet` 的地方，GitComet Pro 使用 `gitcomet-pro`。Linux 套件名為 `gitcomet-pro`，不會與 `gitcomet` 衝突。

### 系統需求

- macOS 13 或更新版本。
- `git` 2.53 或更新版本，與免費版相同。請參閱[安裝](/installation/#requirements)。
- 連接電腦以及不時續訂授權時需要網際網路連線。

## 從 GitComet 匯入設定

當 GitComet Pro 首次啟動並發現免費版的設定時，會詢問 **Import your GitComet settings?** 選擇 **Import settings** 可複製你的版本庫清單、視窗版面配置和主題，選擇 **Skip** 則從頭開始。

匯入只會複製，絕不會移動任何內容。你的免費版 GitComet 安裝保持原樣，GitComet Pro 也絕不會寫入它的檔案。授權、裝置識別和憑證不會被匯入。這個問題只會詢問一次。

## 連接這台電腦

在電腦連接到擁有授權的帳號之前，GitComet Pro 會顯示 **Sign in to GitComet Pro**，而不是你的版本庫。

1. 選擇 **Connect this machine**。GitComet Pro 會在瀏覽器中開啟 [pro.gitcomet.dev/app/device](https://pro.gitcomet.dev/app/device)，並顯示一個八個字元的代碼。
2. 如有提示，請在瀏覽器中登入你的帳號。輸入 GitComet Pro 顯示的代碼，或檢查它是否已自動填入，然後選擇 **Connect device**。代碼的有效期為十分鐘。
3. 返回 GitComet Pro。它會檢查你的授權並開啟你的版本庫。

GitComet Pro 絕不會詢問你的密碼。連接顯示在 Global Settings（macOS 上為 `Cmd+,`，Windows 和 Linux 上為 `Ctrl+,`）→ **Account** 下，那裡也有 **Sign out**。

一個帳號最多可以連接五台電腦。連接第六台時，會中斷最久未使用的那一台。若要自行中斷某台電腦，請在帳號應用程式中開啟 **Devices** 並選擇 **Revoke**。

## 授權檢查與離線工作

GitComet Pro 在背景檢查你的授權並自動續訂。Global Settings → **Account** 顯示授權類型以及上次續訂的時間。如果續訂持續失敗，面板會顯示 **Renewing** 以及剩餘時間。

授權在到期之前可以離線使用：

- 訂閱：上次檢查後最多三天；
- 搶先體驗授權：上次檢查後最多 90 天。

如果訂閱付款失敗，在重試付款期間，授權會繼續有效三天。

當 GitComet Pro 無法使用授權時，會告訴你原因：

| 訊息 | 處理方法 |
| --- | --- |
| **No licence on this account** | 購買授權，或接受有空閒席位的組織的邀請，然後選擇 **Open account** 或再次檢查。 |
| **Licence expired** | 授權已到期且無法續訂。請連上網際網路並選擇 **Retry now**。 |
| **Licence refused** | 無法在此電腦上驗證授權。請重新登入以取得新的授權。 |
| **Offline** | 無法連線到 GitComet Pro，並且沒有可用的已儲存授權。請連上網際網路並選擇 **Retry now**。 |

## 更新

只要電腦處於登入狀態，GitComet Pro 每天會檢查一次新版本。有新版本時，底部列會顯示提示，Global Settings → **Account** → **Updates** 會顯示新版本和 **Download** 按鈕。**Check now** 可立即檢查。

**Download** 會在卡片中顯示進度，並提供 **Cancel**。GitComet Pro 會檢查套件的 SHA-256 總和檢查碼，然後提供 **Open package**，你執行安裝程式即可完成更新。

以 `.tar.gz` 方式安裝的 Linux 版本會就地更新。**Replace binaries** 會列出將要取代的資料夾和檔案。檢查無誤後，選擇 **Replace binaries**。選擇 **Restart now** 可啟動新版本。先前的執行檔會以 `gitcomet-pro.previous` 的名稱保留在旁邊。如果選擇 **Later**，底部列會顯示 **Restart to finish updating**。

## 解除安裝

請先在 Global Settings → **Account** 下登出，或在帳號應用程式的 **Devices** 下撤銷該電腦，這樣它就不再計入你的五台電腦。然後移除應用程式：

- **Linux：** `sudo apt remove gitcomet-pro` 或 `sudo dnf remove gitcomet-pro`；如果是 `.tar.gz` 安裝，則刪除解壓縮後的資料夾。
- **macOS：** 將 GitComet Pro 從「應用程式」移到垃圾桶。
- **Windows：** 從 **Settings → Apps → Installed apps** 解除安裝 GitComet Pro。

移除 GitComet Pro 不會影響免費版及其設定。程式碼託管平台的憑證會保留在作業系統的鑰匙圈中，直到你移除每個連線；請參閱[程式碼託管平台連線](../forge-connections/#reconnect-disable-or-remove-a-connection)。
