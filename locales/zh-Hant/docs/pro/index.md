---
title: "GitComet Pro"
navTitle: "概觀"
description: "GitComet Pro 在 GitComet 的基礎上增加了什麼、需要什麼，以及從哪裡開始。在桌面上審查並核准六個程式碼託管平台上的 pull request。"
section: pro-overview
sectionTitle: "概觀"
sectionOrder: 101
order: 1
reviewedVersion: "1.1.0"
origin: ai
---

GitComet Pro 是 GitComet 的付費版。它是同一個桌面 Git 用戶端，並增加了 pull request 審查、程式碼託管平台工作空間和選用的 AI。[開源版文件](/)中的所有內容也適用於 Pro；這裡的頁面只介紹 Pro 增加的內容。

## Pro 增加的內容

- **Review** 在一個畫面中讀取 pull request、本機分支、工作區或連結的工作區，資料來自你本機的 Git。你可以將檔案標記為已檢閱，對程式碼行發表評論，最後給出結論並發布到程式碼託管平台。參閱[審查收件匣](/pro/review/)。
- **Explore** 列出每個已核准遠端的 pull request、議題和 CI 執行，並在平台支援時提供合併、自動合併、合併佇列和重新執行。參閱[檢查與合併](/pro/review/checks-and-merging/)。
- **Forge connections**：連接 GitHub、GitLab、Azure DevOps、Bitbucket、Gitea 和 Forgejo，託管或自架均可。可以同時連接多個帳號。參閱[連接程式碼託管平台](/pro/forge-connections/)。
- **程式開發代理**：你已經在使用的 Claude Code、Codex、OpenCode 和 Copilot CLI 等，會作為工作階段顯示在你的歷史旁邊。
- **選用的 AI**：使用你自己的供應商，提供提交訊息草稿、Review 中的解釋、pull request 的 AI 審查報告，以及合併衝突方面的協助。在你開啟之前，AI 處於關閉狀態。參閱[傳送的內容與關閉 AI](/pro/ai/)。

## Pro 的需求

- GitComet Pro 帳號和授權。帳號僅用於登入、授權和更新；參閱[在此裝置上啟用](/pro/get-started/activate/)。
- 與免費版相同，需要 Git 2.53 或更新版本。
- 若要使用程式碼託管平台功能，需要該平台的帳號。憑證儲存在裝置上作業系統的鑰匙圈中。

你的版本庫、pull request、評論和平台權杖絕不會經過 GitComet 的伺服器。桌面應用程式直接與你的程式碼託管平台通訊。

## 從這裡開始

1. [安裝 GitComet Pro](/pro/get-started/install/)
2. [在此裝置上啟用](/pro/get-started/activate/)
3. [連接程式碼託管平台](/pro/forge-connections/)並[核准版本庫](/pro/forge-connections/approve-repositories/)
4. [審查 pull request](/pro/review/review-a-pull-request/)

各版本的發行說明見 [GitComet Pro 更新日誌](https://gitcomet.dev/pro/changelog/)。

[GitComet Pro 參考](/gitcomet-pro/)介紹專案與設定檔、單一登入、隱私權與支援，以及[程式碼託管平台支援表](/gitcomet-pro/forge-support-matrix/)。
