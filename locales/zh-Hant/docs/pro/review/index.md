---
title: "審查收件匣"
navTitle: "審查"
description: "在 GitComet Pro 中開啟 Review，查看等待你處理的 pull request、你已開始的審查，以及可以審查的本機分支和工作區。"
section: pro-review
sectionTitle: "審查"
sectionOrder: 104
order: 1
reviewedVersion: "1.1.0"
origin: ai
---

Review 是版本庫動作列中的一個檢視，位於 History 旁邊。它開啟時顯示審查收件匣：這個版本庫中所有你可以審查的內容。

## 收件匣顯示的內容

側邊欄中的 **Inbox** 群組用於篩選清單。

- **Your turn**：請求你審查的 pull request、你的審查中有新提交的 pull request，以及需要你處理的你自己的 pull request，例如檢查失敗或有人請求變更之後。
- **In progress**：你已開始的審查、你自己的草稿 pull request，以及本機工作。本機工作包括領先於基礎分支的每個分支、工作區和每個連結的工作區。
- **Waiting on others**：其他所有開啟的 pull request。
- **Everything**：以上全部。

Pull request 來自這個本機版本庫的每個已核准遠端，因此收件匣需要有[平台連線](/pro/forge-connections/)和[已核准的版本庫](/pro/forge-connections/approve-repositories/)才能列出它們。如果只想列出一個遠端，請選擇它來代替 **All remotes**。

每一列顯示其 **Status**、**Checks** 和 **Last activity**。如果你閱讀之後 pull request 或分支又有了變化，對應的審查會顯示 **New commits**。按 `/` 可搜尋清單。

沒有可審查的內容時，收件匣會顯示 **Nothing new to review**。

## 開啟審查

選取一列，可在詳細資訊面板中預覽。選擇 **Start review**，或對已開始的審查選擇 **Resume review**，也可以按 `Enter`。

## 審查未列出的內容

在側邊欄的 **Start a review** 下：

- **Working tree** 審查相對於 `HEAD` 的已暫存、未暫存和未追蹤的變更。
- **A branch or range** 比較你選擇的 base 和 head。比較從 head 離開 base 的位置開始，與 pull request 相同。
- **PR by number** 或 `Cmd+K` / `Ctrl+K` 可開啟清單尚未載入的 pull request。

## 沒有程式碼託管平台的審查

分支、工作區和範圍的審查方式與 pull request 相同：標記檔案、寫備註，最後做出決定。沒有程式碼託管平台時，評論會作為備註儲存在裝置上，**Record decision** 會將決定與你閱讀的內容一起儲存。不會向任何地方傳送內容。

## 後續步驟

- [審查 pull request](/pro/review/review-a-pull-request/)
- [評論、草稿與討論串](/pro/review/comments/)
- [核准或請求變更](/pro/review/verdicts/)
- [檢查與合併](/pro/review/checks-and-merging/)
