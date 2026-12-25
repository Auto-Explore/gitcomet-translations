---
title: "Explore"
description: "使用 GitComet Pro 的 Explore 工作空間，在本機版本庫的已核准遠端中瀏覽、篩選、建立和合併 pull request，處理議題，以及啟動、追蹤和重新執行工作流程。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 5
reviewedVersion: "1.1.0"
origin: ai
---

Explore 顯示已開啟的版本庫在程式碼託管平台上的動態：pull request、議題和工作流程執行。使用 History 和 Review 旁邊的 **Explore** 分頁開啟它。

Explore 需要與版本庫所在平台建立[程式碼託管平台連線](../forge-connections/)，並且該版本庫必須在此裝置上獲得核准。在此之前，Explore 會顯示 **Repository approval required** 以及用於解決此問題的按鈕。

你看到的操作取決於桌面應用程式的版本和平台版本。有關較舊的 GitHub Enterprise Server 版本以及各平台的功能，請參閱[程式碼託管平台支援表](../forge-support-matrix/)。

## 概觀

Explore 開啟時顯示 **Overview**，其中列出本機版本庫每個已核准遠端的開啟的 pull request、議題和執行。側邊欄依序列出 **Overview**、**Pull requests**、**Issues** 和 **Actions**，各帶一個計數。在 GitLab 上，它們顯示為 **Merge requests** 和 **Pipelines**。

- 側邊欄中的 **Remotes** 可將每個清單從 **All remotes** 縮小到一個遠端。
- **Saved groups** 會保留你經常使用的篩選條件，例如 **Opened by me** 或 **Review requested**。群組會針對該版本庫和帳號儲存在此裝置上。
- 標題列中的 **New** 用於建立 pull request 或議題。

選擇一列，可在 **Details** 面板中預覽。選擇 **Open** 或按 `Enter` 可開啟完整頁面。「上一頁」和「下一頁」會在你開啟過的清單、搜尋和頁面之間移動，範圍涵蓋 Explore、Review 和 History。

### 搜尋和篩選清單

**Search** 或 `/` 可篩選清單已載入的列。指令面板中的 **Search forge** 會移到同一個欄位。儲存的群組可以包含搜尋文字，平台在支援時會自行搜尋這些文字。

Pull request 清單的標題列中有一個檢視選單，包含 **Open**、**Yours**、**Review requested**、**Drafts**、**Merged** 和 **Closed**。**Filters** 按鈕可按 **Author**、**Label**、**Milestone**、**Reviews** 和 **Assignee** 縮小已載入的列，**Clear filters** 可移除這些篩選條件。只有當平台的清單包含相應資訊時，篩選條件才會出現。

按一下欄標題可對已載入的列排序。拖曳欄邊緣可調整寬度，按兩下邊緣可重設寬度。**Status** 欄以「已通過的檢查數 / 總數」開頭；末尾的 `+` 表示仍有更多結果正在到來。

## Pull request

Pull request 頁面有 **Overview**、**Commits** 和 **Checks** 分頁。若要閱讀變更的檔案，請選擇 **Review**，它會在 [Review](../review/) 中開啟該 pull request。

可用的 pull request 操作取決於你的平台、權限和 pull request 的狀態。

- 評論，以及核准或請求變更；
- 在平台上合併，平台仍會套用其要求的檢查和分支規則；
- **Mark pull request ready** 或 **Convert pull request to draft**，**Close pull request** 或 **Reopen pull request**，以及用 **Edit** 編輯標題和描述；
- 從可搜尋的清單中指定標籤、編輯負責人和請求審查；
- 使用 **Check out** 簽出 pull request 的目前修訂版本；請先提交或貯存本機變更；
- 使用 **Open on GitHub**（或你所用平台的名稱）在瀏覽器中開啟它。

在 GitHub 上，你可以請求團隊進行審查。當你的權杖可以讀取團隊時，**Load teams** 會列出它們；否則請在審查者欄位中輸入 `@organization/team`。

### 建立 pull request

**New** → **Create a pull request** 會開啟表單。在 GitLab 上，它顯示為 **Create a merge request**。

1. 在 **From** 和 **Into** 下選擇分支。變更的檔案會顯示在表單下方，選擇其中一個會在 **Details** 中顯示其差異。
2. 如果分支或其最新提交尚未出現在平台上，請在表單中選擇 **Push branch** 或 **Push commits**。
3. 輸入標題和描述。描述有 **Write** 和 **Preview** 分頁、格式按鈕，以及版本庫的 **Templates**。
4. 選擇 **Open draft pull request** 或 **Open pull request**。按鈕旁邊的選單可在 **Draft** 和 **Ready for review** 之間切換。如果平台支援草稿，則預設為草稿。

開啟 AI 後，一次請求即可草擬標題和描述。它只填寫為空的欄位。未完成的 pull request 會保留在側邊欄的 **Draft** 下，直到你開啟或捨棄它。

### 合併之後

合併後，對話框會保持開啟，直到平台確認合併。如果合併正在排隊，**Check again** 會讀取結果，而不會再次合併。

然後，**Clean up leftovers?** 會列出 pull request 留下的內容，每項都有一個核取方塊：

- 本機分支；如果目前已簽出該分支，可以選擇先切換到基礎分支；
- 遠端分支；
- 連結的工作區。移除工作區會刪除其資料夾，包括被忽略的檔案。

選擇 **Delete leftovers**，或選擇 **Done** 保留所有內容。通知會說明刪除了多少項，或哪些項無法刪除。

在 GitHub 上，已合併的 pull request 還提供 **Delete branch**。確認後，它會刪除平台上該 pull request 的分支，而你的本機分支會保留。權杖需要 **Contents: Read and write**。

## 議題

在 GitHub、GitLab、Gitea 和 Forgejo 上，**Issues** 區段列出版本庫的議題。開啟一個議題即可閱讀和加入評論、編輯它、變更其標籤和負責人，或將其關閉和重新開啟。**Create issue** 用於新建議題。

## 操作

**Actions** 列出執行，並在 **Workflows** 下列出你的平台可用的工作流程。其檢視選單提供 **All runs**、**In progress**、**Failed**、**Passed** 和 **Workflows**。開啟一個執行，即可檢視你的連線所支援的作業、記錄或產物。執行仍在進行時，Explore 會追蹤並重新整理它，直到結束。

已完成的作業會在其第一個失敗或已取消的步驟處開啟，其他步驟會在你選擇時載入。**Full log** 顯示整個作業的記錄。在 3.23 之前的 GitHub Enterprise Server 上，Explore 會改為載入整個作業的記錄。

根據平台的不同，你可以對執行使用 **Re-run**、**Re-run failed jobs**、**Re-run job**、**Cancel run**，並對等待核准的執行使用 **Approve workflow**。

### 啟動工作流程執行

1. 在 **Workflows** 中，選擇一個工作流程，然後選擇 **Run workflow**。
2. 選擇要在其上執行的分支或標籤，並填寫工作流程的輸入。表單會從平台上該參照處的工作流程檔案讀取輸入，因為平台將執行的就是這個檔案。
3. 確認。GitComet Pro 在每次執行前都會詢問，因為執行無法復原，並且它絕不會自行重試。

如果 GitComet 能識別新的執行，Explore 會選取並追蹤它。執行表單可用於 GitHub、GitLab、Gitea 1.25 及更新版本、Forgejo 15 及更新版本、Bitbucket Cloud，以及 Azure DevOps 的 YAML 管線。對於 Bitbucket Data Center，請使用外部 CI 服務啟動建置。

工作流程檔案從其他位置包含或匯入的設定不會被讀取，表單會說明這一點。

## Explore 能做什麼取決於你的權杖

Explore 能做的絕不會超出你的平台帳號及其憑證所允許的範圍。如果某個操作失敗或缺少，請檢查[程式碼託管平台連線](../forge-connections/#forge-setup)中為你的平台列出的權限。
