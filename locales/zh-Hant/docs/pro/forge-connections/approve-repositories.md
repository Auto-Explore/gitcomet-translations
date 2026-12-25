---
title: "核准版本庫"
navTitle: "核准版本庫"
description: "選擇 GitComet Pro 的程式碼託管平台功能可以在此裝置上使用哪些版本庫，並了解核准會限制什麼、不會限制什麼。"
section: pro-forge-connections
sectionTitle: "程式碼託管平台連線"
sectionOrder: 103
order: 2
reviewedVersion: "1.0.0"
origin: ai
---

程式碼託管平台連線通常可以看到許多版本庫。GitComet Pro 只使用你在此裝置上核准的版本庫。一開始沒有任何版本庫獲得核准，重新連線也會清除已有的核准。

## 核准版本庫

1. 開啟 Global Settings → **Forge connections**，然後選擇連線。
2. 在 **Repository access** 下，GitComet 會列出平台提供的版本庫。使用 **Filter repositories** 或 **Load more repositories** 尋找版本庫。
3. 選擇版本庫即可核准它。它會顯示 **Approved**。

如果清單中沒有該版本庫，請選擇 **Verify repository URL** 並貼上其網址。驗證會檢查連線能否存取該版本庫，但不會核准它。之後再選擇它即可核准。

**Refresh repositories** 會重新載入清單，例如在你變更了 GitHub App 可以存取的版本庫之後。它會保留你的核准。

若要移除核准，請選擇已核准的版本庫，並確認 **Remove approval for this repository?**。

## 版本庫未獲核准時

在連線的版本庫清單中，未核准的版本庫會顯示 **Not approved on this device**。對於與之相符的本機版本庫，Explore 的 Pull requests、Issues 和 Actions 也會給出同樣的說明，並提供前往連線設定的捷徑，而 Review 不會列出其 pull request。在你核准該版本庫之前，不會就它向平台請求任何內容。

當本機版本庫的遠端與多個帳號上已核准的版本庫相符時，GitComet 會要求你從版本庫選單或 **Choose repository** 中選擇一個。

## 核准涵蓋的範圍

核准限制的是 GitComet Pro 的程式碼託管平台功能可以做什麼：列出 pull request、讀取審查和檢查、發布評論和結論，以及合併。它們不會改變：

- 平台上權杖或應用程式的權限，
- Git 用於抓取、拉取和推送的憑證，
- 你自己執行的程式開發代理可以存取的內容。

如需額外保護，請同時在平台上限制存取：僅在所選版本庫上安裝 GitHub App，或使用細粒度或限定於專案的權杖。
