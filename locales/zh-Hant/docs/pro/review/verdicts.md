---
title: "核准或請求變更"
navTitle: "核准與請求變更"
description: "在 GitComet Pro 中使用 Comment、Approve 或 Request changes 完成審查，並了解每個程式碼託管平台接受哪些結論。"
section: pro-review
sectionTitle: "審查"
sectionOrder: 104
order: 4
reviewedVersion: "1.1.0"
origin: ai
---

閱讀完 pull request 後，完成審查，將你的結論、摘要和所有草稿作為一次審查傳送到程式碼託管平台。

## 完成審查

1. 在標題區選擇 **Finish review**。你自己標記最後一個檔案時也會開啟它。
2. 查看摘要：還有多少檔案未檢閱、有多少討論串未解決，以及將發布多少則草稿評論。
3. 選擇結論：**Comment**、**Approve** 或 **Request changes**。只會提供平台對該 pull request 接受的結論。
4. 如有需要，撰寫摘要。
5. 選擇 **Finish review**。結論、摘要和你的草稿會發布到平台。

結論適用於你正在閱讀的修訂版本。提交審查絕不會合併；參閱[檢查與合併](/pro/review/checks-and-merging/)。

**Exit review** 會結束審查，不給出結論，也不發布任何內容。

完成之後，**Discussion** 分頁會顯示審查的結果，例如 **You approved this** 或 **You asked for changes**。**Open pull request page** 會在 Explore 中開啟該 pull request，你可以在那裡合併它。

若要變更結論，請以不同的結論再次完成審查。

## 各平台的結論

有關特定版本的支援情況，請參閱[程式碼託管平台支援表](/gitcomet-pro/forge-support-matrix/)。

| 平台 | 提供的結論 |
| --- | --- |
| GitHub 和 GitHub Enterprise | Comment、Approve、Request changes |
| GitLab | Comment、Approve。GitLab 18.11 及更新版本還提供 Request changes。 |
| Azure DevOps | Comment、Approve |
| Bitbucket Cloud | Comment、Approve、Request changes |
| Bitbucket Data Center | Comment、Approve、Request changes（記錄為 **Needs work**） |
| Gitea 和 Forgejo | Comment、Approve、Request changes |

在 GitHub 上，pull request 的作者只能對其發表評論，草稿 pull request 也只接受評論。在這兩種情況下，GitComet 只提供 **Comment**。它根據連線所用的平台帳號來識別你，而不是根據連線的標籤。

## 沒有程式碼託管平台時

分支、工作區或範圍沒有可傳送的平台。**Finish review** 提供全部三種決定，**Record decision** 會將決定與你閱讀的內容一起儲存在裝置上。
