---
title: "審查"
description: "在 GitComet Pro 中逐個檔案地審查 pull request、分支和未提交的工作。收件匣顯示等待你處理的內容，標記會記住你讀過的內容，Finish review 會發布你的決定。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 6
reviewedVersion: "1.1.0"
origin: ai
---

Review 讓你在 GitComet 自己的檔案清單和差異檢視中逐個檔案地閱讀變更，並記住你已讀過的內容。使用 History 旁邊的 **Review** 分頁開啟它。

Review 從你的本機 Git 版本庫讀取變更。審查絕不會暫存、提交或合併任何內容。

## 審查收件匣

Review 開啟時顯示收件匣，其中列出這個版本庫中所有你可以審查的內容。側邊欄的 **Inbox** 群組用於篩選清單：

| 篩選條件 | 顯示內容 |
| --- | --- |
| **Everything** | 下面的所有列。 |
| **Your turn** | 請求你審查的 pull request、你的審查中有新提交的 pull request，以及需要你處理的你自己的 pull request，例如檢查失敗或有人請求變更之後。 |
| **In progress** | 你已開始的審查、你自己的草稿 pull request，以及本機工作：領先於基礎分支的分支、工作區和連結的工作區。 |
| **Waiting on others** | 其他所有開啟的 pull request。 |

Pull request 來自本機版本庫中每個已建立[程式碼託管平台連線](../forge-connections/)並獲核准的遠端。選擇某個遠端來代替 **All remotes**，即可只列出該遠端。已合併的 pull request 不會列出。

**Search reviews** 或 `/` 可篩選清單。清單標題中的兩個圖示按鈕可將其縮小到 **Needs attention** 或 **Changed since review**。如果在你閱讀之後 pull request 或分支又有了變化，對應列的 **Status** 欄會顯示 **New commits**。

選擇一列，可在 **Details** 面板中預覽，然後選擇 **Start review** 或 **Resume review**，或按 `Enter`。

### 審查其他內容

在側邊欄的 **Start a review** 下：

- **Working tree** 審查相對於 `HEAD` 的已暫存、未暫存和未追蹤的變更。
- **A branch or range** 比較任意的 base 和 head。比較從 head 離開 base 的位置開始，與 pull request 相同。
- **PR by number** 或 `Cmd+K` / `Ctrl+K` 可開啟清單尚未載入的 pull request。在 GitLab 上，它顯示為 **MR by number**。

## 閱讀和標記檔案

選擇一個檔案即可檢視其差異。讀完後將檔案標記為已檢閱。標記會記錄你讀過的內容：如果檔案之後發生變化，它會顯示 **Changed since review**，需要再次檢閱。

在差異工具列中開啟 **Scroll through all files** 後，Review 會在一個可捲動的檢視中顯示所有檔案。每個檔案的標題列都有一個核取方塊，可就地標記該檔案；`R` 可標記目前檔案而不捲動。

在差異底部列中開啟 **Auto-mark** 後，只要你看過檔案中的每處變更，該檔案就會被標記為已檢閱。Global Settings → **Code Review** → **Automatically mark viewed files reviewed** 用於設定 Auto-mark 是否預設開啟。

在 GitHub 上，你標記為已檢視的檔案也會同步到 pull request。在其他平台上，標記保留在此裝置上。

如果作者在你閱讀期間推送了變更，橫幅會提示有更新的修訂版本。在你選擇 **Advance** 之前，你會繼續閱讀已開啟的修訂版本；未變更檔案上的標記會保留。

| 按鍵 | 操作 |
| --- | --- |
| `J` | 下一個檔案 |
| `K` | 上一個檔案 |
| `R` | 將檔案標記為已檢閱或取消標記 |
| `U` | 將檔案標記為未檢閱 |
| `C` | 對所選的行發表評論 |
| `E` | 顯示檢查 |
| `Esc` | 返回收件匣 |
| `?` | 顯示這些按鍵 |

指令面板的 **Review:** 下也有相同的操作。在收件匣中，`Up` / `Down` 或 `K` / `J` 可在列之間移動，`Home` / `End` 可跳到第一列或最後一列。

## 詳細資訊分頁

對於開啟的審查，**Details** 面板有以下分頁：

- **Context**：變更的內容和從哪裡開始閱讀、相關檔案，以及所選檔案的擁有者。
- **Evidence**：pull request 的 **Checks** 及其註解。
- **Impact**：所選檔案的相關程式碼，例如新增的呼叫、呼叫端和相關測試。
- **Hotspots**：所變更的程式碼最近的變動頻率。
- **Discussion**：pull request 的評論討論串。你可以回覆、解決、編輯和刪除評論，也可以在所選行上加入自己的評論。所在行已變更的評論會標記為 **Outdated**。
- **Activity**：平台為該 pull request 提供的其他操作，例如通知設定。

## 完成審查

選擇 **Finish review**。自己標記最後一個檔案時也會開啟它。GitComet Pro 會顯示你還有多少檔案未檢閱、有多少討論串未解決，以及將發布多少則草稿評論。選擇 **Comment**、**Approve** 或 **Request changes**，然後選擇 **Finish review**，將你的審查及其草稿評論發布到平台。

**Exit review** 會結束審查，不給出結論，也不發布任何內容。

對於分支、範圍或未提交的工作，沒有可發布的內容，因此按鈕顯示 **Record decision**，決定保留在此裝置上。

完成後，**Discussion** 會顯示審查的結果，例如 **You approved this**，並提供 **Open pull request page**，以便在 [Explore](../explore/) 中繼續。

## 使用 AI 審查

在 pull request 上，**Report** 分頁包含 AI 報告：由你選擇的程式開發代理審查該 pull request，再由主管模型將它們的回答合併為發現。請參閱 [AI 審查報告](../ai-features/#ai-review-reports)。

## 堆疊的 pull request

當 pull request 屬於某個堆疊時，Review 會顯示相關的 pull request，並提供堆疊維護操作，例如 **Rebase stack**、**Merge bottom PR** 和 **Open next PR**。
