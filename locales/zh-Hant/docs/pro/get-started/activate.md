---
title: "在此裝置上啟用"
navTitle: "在此裝置上啟用"
description: "使用代碼登入 GitComet Pro，查看已連接的裝置，並了解離線工作時會發生什麼。"
section: pro-get-started
sectionTitle: "快速上手"
sectionOrder: 102
order: 3
reviewedVersion: "1.0.0"
origin: ai
---

GitComet Pro 在每台裝置上都需要有效的授權。從應用程式登入你的 GitComet Pro 帳號即可啟用裝置。

## 連接這台電腦

1. 開啟 Global Settings → **Account**，選擇 **Connect this machine**。瀏覽器會隨之開啟。
2. 應用程式會顯示一個短代碼和用於輸入該代碼的網址。
3. 在瀏覽器中，如有提示，請登入你的帳號。在 **Connect a device** 中，輸入 GitComet Pro 顯示的代碼。
4. 頁面會顯示 **Device connected**。返回應用程式；它會檢查你的授權並解鎖。

在授權通過檢查之前，Pro 會顯示其授權畫面。開啟的版本庫和未完成的工作會保留在它後面。

## 裝置

你的帳號在 [pro.gitcomet.dev](https://pro.gitcomet.dev/) 的 **Devices** 頁面列出了 GitComet Pro 已登入你帳號的每台電腦。對於不再使用或已遺失的電腦，選擇旁邊的 **Revoke**；它將無法再檢查授權。在裝置本身上，使用 Global Settings → **Account** → **Sign out** 可登出。

## 離線工作

每次檢查授權時，裝置都會取得一個已簽署的授權，可在離線狀態下繼續使用一段時間。到期後，Pro 會顯示 **Your licence needs a check**：連上網際網路，然後選擇 **Check licence** 即可繼續。

離線工作只影響授權檢查。Git 和你的程式碼託管平台連線使用各自的網路存取，不會經過 GitComet 的伺服器。
