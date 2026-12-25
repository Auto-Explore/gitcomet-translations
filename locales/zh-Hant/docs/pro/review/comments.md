---
title: "評論、草稿與討論串"
navTitle: "評論、草稿與討論串"
description: "在 GitComet Pro 中對程式碼行發表評論，立即發布或儲存為審查草稿，回覆和解決討論串，並繼續待處理的審查。"
section: pro-review
sectionTitle: "審查"
sectionOrder: 104
order: 3
reviewedVersion: "1.1.0"
origin: ai
---

Review 中的評論就是程式碼託管平台自己的評論。它們顯示在差異中所評論的行之後，以及 **Discussion** 分頁中。

## 對程式碼行發表評論

1. 在差異中選取程式碼行，或以右鍵按一下某一行，然後選擇 **Comment**。按 `C` 可對所選的行發表評論。
2. 撰寫評論。
3. 選擇傳送方式：
   - **Comment** 立即將其發布到 pull request。
   - **Save as draft** 會將其保留到你[完成審查](/pro/review/verdicts/)為止。草稿會與你的結論一起發布。

如果發布失敗，編輯框會保持開啟並保留你的文字，同時說明原因。如果版本庫沒有平台連線，或版本庫未獲核准，評論會作為備註儲存在裝置上。

差異邊欄會顯示在某行發表評論的人的姓名首字母，**Changed files** 清單會顯示每個檔案的評論數。**Hide comment** 會隱藏差異中的評論卡片；按一下邊欄標記可重新顯示。

## 討論串

每則評論都是一個討論串。討論串顯示作者、時間、表情回應和回覆；如果由 pull request 的作者撰寫，還會顯示 **Author** 徽章。

- **Write a reply** 在討論串中回覆。
- 在支援解決討論的平台上，**Resolve** 將其標記為已解決，**Reopen** 重新開啟它。
- 在平台允許的情況下，**Edit** 和 **Delete** 可修改你自己的評論。
- 如果評論所在的行之後發生了變更，該評論會標記為 **Outdated**。

## 待處理的審查

在 GitHub、Gitea、Forgejo 和 Bitbucket Data Center 上，你在平台網站上開始但未提交的審查就是你的待處理審查。GitComet 會接續它：你儲存的草稿會加入其中，**Finish review** 會將它連同其評論一起提交。待處理審查開啟期間，平台不接受其他審查，因此 **Comment** 會等待並說明情況；**Save as draft** 仍然可用。

在 GitLab 上，草稿就是 GitLab 的草稿備註，在發布之前你也可以在 gitlab.com 上看到它們。

## 平台特有的內容

有些平台會在詳細資訊分頁中加入自己的部分：

- GitLab 上的 **Suggestions** 列出建議的變更。套用某則建議時，經你確認後會將其提交到來源分支。
- Bitbucket 上的 **Tasks and blockers** 列出 pull request 的任務。
- GitLab 17.11 及更新版本上的 **Merge train** 顯示 pull request 在合併列車中的位置。

## 後續步驟

[核准或請求變更](/pro/review/verdicts/)。
