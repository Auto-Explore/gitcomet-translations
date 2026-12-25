---
title: "檢查與合併"
navTitle: "檢查與合併"
description: "在 Review 中閱讀 pull request 的檢查和註解，然後在 GitComet Pro 的 Explore 中進行合併、更新，或使用自動合併和合併佇列。"
section: pro-review
sectionTitle: "審查"
sectionOrder: 104
order: 5
reviewedVersion: "1.1.0"
origin: ai
---

Review 顯示 pull request 的檢查是否通過。合併在 Explore 中進行，pull request 的動作都在那裡。

## Review 中的檢查

開啟 **Evidence** 分頁，或按 `E`。**Checks** 將每項檢查列為 **Passed**、**Failed**、**Running** 或 **Waiting**。**Annotations** 按檔案和行對檢查的註解進行分組；選取某項檢查可查看其註解。

檢查屬於某個修訂版本。如果你正在閱讀較舊的修訂版本，Evidence 會說明這些檢查針對平台上較新的版本。沒有 pull request 的分支和工作區沒有檢查。

## 在 Explore 中合併

從動作列開啟 Explore，選擇 **Pull requests**，然後開啟 pull request。完成審查後，Review 的 **Discussion** 分頁中的 **Open pull request page** 也會帶你到那裡。提供的動作取決於平台、版本庫的設定和你的權限；無法使用的動作會在工具提示中說明原因。

有關特定版本的支援情況，請參閱[程式碼託管平台支援表](/gitcomet-pro/forge-support-matrix/)。

| 平台 | 合併方式 | 其他動作 |
| --- | --- | --- |
| GitHub | 合併、壓縮、重定基底 | 自動合併、github.com 上的合併佇列、透過合併或重定基底更新 |
| GitLab | 合併、壓縮 | 自動合併、GitLab 17.11 及更新版本上的合併列車、透過重定基底更新 |
| Azure DevOps | 合併、壓縮、重定基底 | 自動完成 |
| Bitbucket Cloud | 合併、壓縮 | |
| Bitbucket Data Center | 合併、壓縮、重定基底 | |
| Gitea 和 Forgejo | 合併、壓縮、重定基底 | 透過合併或重定基底更新 |

當 GitHub 版本庫使用合併佇列時，會顯示 **Join merge queue** 和 **Leave merge queue**。**Enable auto-merge**（在 Azure DevOps 上為 **Enable auto-complete**）會在滿足要求時合併 pull request。

## 合併後清理

合併後，**Clean up leftovers?** 會列出該 pull request 留下的本機分支、遠端分支和連結的工作區。選擇要刪除哪些。參閱[合併之後](/gitcomet-pro/explore/#after-a-merge)。

## Actions 與執行

Explore → **Actions** 列出版本庫的 CI 執行。在平台支援的情況下，你可以閱讀作業記錄，並使用 **Re-run**、**Re-run failed jobs** 和 **Cancel run**。已完成的作業會在第一個失敗的步驟處開啟；其他步驟在你選取時載入。

## 衝突

有衝突的 pull request 會在 Review 的標題區顯示 **Conflicts**。**Resolve merge** 會選擇或新增一個帶有該 pull request 分支的本機工作區，並將 base 合併到其中，這樣你就可以在那裡使用 GitComet 的合併工具解決衝突。在你推送之前，不會推送任何內容。[差異與合併工具](/diff-and-merge-tools/)介紹合併工具，[傳送的內容與關閉 AI](/pro/ai/)介紹 **Resolve using AI**。
