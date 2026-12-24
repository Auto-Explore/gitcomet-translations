# The headings of the first columns.
# origin: ai
matrix-operation = 操作
    .area = 領域
    .release = GitComet Pro 版本

# Above a table with a selection of operations.
# $release: a version of GitComet Pro, such as 1.0.5.
# origin: ai
matrix-selected = Pro { $release } 中的部分操作

# Above a table: the forge, the area, and the release of GitComet Pro.
# $forge: the name of a forge, such as GitHub.
# $area: an area, such as Pull requests.
# $release: a version of GitComet Pro, such as 1.0.5.
# origin: ai
matrix-of-forge = { $forge } · Pro { $release } 中的{ $area }

# Above a table that compares releases of GitComet Pro.
# origin: ai
matrix-private = 開啟已核准的私有 pull request

# In that table: a release of GitComet Pro and the day it came out.
# $release: a version number, such as 1.0.4.
# $date: a date, such as 10 November 2026.
# origin: ai
matrix-released = Pro { $release }，發布於 { $date }

# A GitHub Enterprise Server (GHES) whose version GitComet could not find out.
# origin: ai
matrix-ghes-undetected = GHES 版本未偵測到
    .heading = 未偵測到版本的 GHES

# $product: the name of a forge, such as Gitea.
# $version: a version number, such as 1.26.
# origin: ai
matrix-requires = 需要 { $product } { $version } 或更新版本。

# In the list of versions: a heading.
# $release: a forge and its version, such as Gitea 1.26.
# origin: ai
matrix-and-later = { $release } 及更新版本

# A condition after either of the two texts above.
# origin: ai
matrix-condition =
    .if-enabled = 專案必須啟用 merge trains。
    .licensed-feature = GitLab 必須確認該專案擁有這項需要授權的功能。

# HTTP 405 is an error code. The text ends with a link.
# origin: ai
matrix-issue-threads = <strong>Gitea 1.23.0、1.24.0 和 1.25.0 · 審查討論串。</strong>解決或重新開啟討論串會傳回 HTTP 405，其狀態保持不變。請向管理員詢問能否升級到 Gitea 1.26 或更新版本。這兩項操作在 1.26.0 和 1.27.1 上均可正常使用。
    .link = Gitea 審查介面路由

# HTTP 404 is an error code. Gitea Actions is a name. The text ends with a link.
# origin: ai
matrix-issue-runs = <strong>Gitea 1.27.1 · 工作流程執行。</strong>從 GitComet 取消佇列中的執行，或核准被暫停的分叉執行，會傳回 HTTP 404。該執行仍處於佇列中或等待核准的狀態。請在 Gitea Actions 中開啟該執行來查看其狀態。
    .link = Gitea Actions 介面路由

# An area: signing in to a forge and choosing repositories.
# origin: ai
matrix-connection = 連線

# An area: a repository on the forge.
# origin: ai
matrix-repository = 版本庫

# An area: Explore is GitComet Pro's view of pull requests and issues. The word is the name of that view.
# origin: ai
matrix-explore = Explore

# An area: issues in the issue tracker.
# origin: ai
matrix-issues = 議題

# An area: labels and assignees of issues.
# origin: ai
matrix-issues-and-labels = 議題和標籤

# An area: a pull request as a whole.
# origin: ai
matrix-pull-requests = Pull request

# An area: the comments on a pull request.
# origin: ai
matrix-conversation = 對話

# An area: reviewing the changes of a pull request.
# origin: ai
matrix-review = 審查

# An area: a verdict is a reviewer's decision about a pull request.
# origin: ai
matrix-review-verdict = 審查結論

# An area: tasks, suggested changes and attachments.
# origin: ai
matrix-review-tools = 審查工具

# An area: merging a pull request and what happens to its branch.
# origin: ai
matrix-merge-and-history = 合併與歷史

# An area: a stack is a chain of pull requests where each one builds on the one below. PR means pull request.
# origin: ai
matrix-pr-stacks = PR 堆疊

# An area: CI means continuous integration: automatic builds and tests.
# origin: ai
matrix-ci-workflows = CI 工作流程

# An area: a run consists of jobs, and each job writes a log.
# origin: ai
matrix-ci-jobs-and-logs = CI 作業和記錄

# An area: what a person can do with a run.
# origin: ai
matrix-ci-run-actions = CI 執行動作

# An operation in the area “Connection”.
# origin: ai
matrix-connect-with-a-token = 使用權杖連線

# An operation in the area “Connection”.
# origin: ai
matrix-connect-using-browser-sign-in = 透過瀏覽器登入連線

# An operation in the area “Connection”.
# origin: ai
matrix-discover-repositories-accessible-to-the-account = 探索該帳號可存取的版本庫

# An operation in the area “Connection”. Approve: allow GitComet to work with the repository.
# origin: ai
matrix-approve-a-discovered-repository-on-this-device = 在此裝置上核准一個已探索到的版本庫

# An operation in the area “Repository”.
# origin: ai
matrix-check-the-current-account-s-access-to-an-approved-repository = 檢查目前帳號對已核准版本庫的存取權限

# An operation in the area “Repository”.
# origin: ai
matrix-publish-a-new-repository = 發布新版本庫

# An operation in the area “Repository”.
# origin: ai
matrix-read-issue-and-pull-request-templates = 讀取議題和 pull request 範本

# An operation in the area “Explore”.
# origin: ai
matrix-list-and-open-pull-requests-or-merge-requests = 列出並開啟 pull request 或合併請求

# An operation in the area “Explore”.
# origin: ai
matrix-list-and-open-issues = 列出並開啟議題

# An operation in the area “Explore”.
# origin: ai
matrix-search-pull-requests-and-supported-issue-lists = 搜尋 pull request 和受支援的議題清單

# An operation in the area “Issues”.
# origin: ai
matrix-create-an-issue = 建立議題

# An operation in the area “Issues”.
# origin: ai
matrix-edit-the-title-or-body-of-an-issue = 編輯議題的標題或內文

# An operation in the area “Issues”.
# origin: ai
matrix-close-or-reopen-an-issue = 關閉或重新開啟議題

# An operation in the area “Issues and labels”.
# origin: ai
matrix-list-repository-labels = 列出版本庫標籤

# An operation in the area “Issues and labels”.
# origin: ai
matrix-set-labels-on-an-issue-or-pull-request = 為議題或 pull request 設定標籤

# An operation in the area “Issues and labels”.
# origin: ai
matrix-list-eligible-issue-assignees = 列出可指派的議題負責人

# An operation in the area “Issues and labels”.
# origin: ai
matrix-set-issue-assignees = 設定議題負責人

# An operation in the area “Pull requests”.
# origin: ai
matrix-create-a-pull-request = 建立 pull request

# An operation in the area “Pull requests”.
# origin: ai
matrix-edit-a-pull-request = 編輯 pull request

# An operation in the area “Pull requests”.
# origin: ai
matrix-close-or-decline-a-pull-request = 關閉或拒絕 pull request

# An operation in the area “Pull requests”.
# origin: ai
matrix-reopen-a-closed-or-declined-pull-request = 重新開啟已關閉或已拒絕的 pull request

# An operation in the area “Pull requests”.
# origin: ai
matrix-convert-a-pull-request-to-draft = 將 pull request 轉為草稿

# An operation in the area “Pull requests”.
# origin: ai
matrix-mark-a-draft-pull-request-ready-for-review = 將草稿 pull request 標記為可以審查

# An operation in the area “Pull requests”. Head: the newest commit of the pull request. Worktree: a second working folder of a Git repository.
# origin: ai
matrix-check-out-the-reviewed-head-into-a-worktree = 把審查過的最新提交簽出到工作區

# An operation in the area “Pull requests”. Either side: the old and the new version of a file.
# origin: ai
matrix-list-changed-files-and-read-either-side-of-a-change = 列出變更的檔案，並讀取變更的任一邊

# An operation in the area “Pull requests”.
# origin: ai
matrix-list-commits-in-a-pull-request = 列出 pull request 中的提交

# An operation in the area “Pull requests”.
# origin: ai
matrix-read-a-single-commit-diff-from-the-forge = 從程式碼託管平台讀取單一提交的差異

# An operation in the area “Pull requests”.
# origin: ai
matrix-read-commit-checks-or-policy-status-for-a-pull-request = 讀取 pull request 的提交檢查或原則狀態

# An operation in the area “Pull requests”. Check: the result of an automatic test on a commit.
# origin: ai
matrix-read-check-summaries-for-several-pull-requests = 讀取多個 pull request 的檢查摘要

# An operation in the area “Pull requests”. Annotation: a note that an automatic check leaves on a line of code.
# origin: ai
matrix-read-individual-check-annotations = 讀取個別檢查註解

# An operation in the area “Pull requests”. Job log: the output of an automatic test.
# origin: ai
matrix-open-a-verified-check-s-matching-job-log = 開啟與已驗證的檢查對應的作業記錄

# An operation in the area “Conversation”.
# origin: ai
matrix-read-the-pull-request-conversation = 閱讀 pull request 的對話

# An operation in the area “Conversation”.
# origin: ai
matrix-post-a-comment = 發表評論

# An operation in the area “Conversation”.
# origin: ai
matrix-edit-a-posted-comment = 編輯已發布的評論

# An operation in the area “Conversation”.
# origin: ai
matrix-delete-a-posted-comment = 刪除已發布的評論

# An operation in the area “Conversation”.
# origin: ai
matrix-add-or-remove-a-reaction = 新增或移除表情回應

# An operation in the area “Conversation”.
# origin: ai
matrix-read-pull-request-activity = 查看 pull request 的活動

# An operation in the area “Conversation”. Subscription: whether the person gets notifications about it.
# origin: ai
matrix-read-or-change-a-pull-request-subscription = 查看或變更 pull request 的訂閱

# An operation in the area “Review”.
# origin: ai
matrix-read-review-threads-and-their-comments = 閱讀審查討論串及其評論

# An operation in the area “Review”.
# origin: ai
matrix-post-an-inline-review-comment = 發布行內審查評論

# An operation in the area “Review”.
# origin: ai
matrix-reply-to-an-existing-review-thread = 回覆現有的審查討論串

# An operation in the area “Review”.
# origin: ai
matrix-resolve-or-reopen-a-review-thread = 解決或重新開啟審查討論串

# An operation in the area “Review”. Pending review: comments that only their author sees until the review is submitted.
# origin: ai
matrix-keep-a-pending-review-until-submission = 在送出之前保留待送出的審查

# An operation in the area “Review”.
# origin: ai
matrix-submit-an-existing-pending-review-on-the-forge = 送出程式碼託管平台上現有的待送出審查

# An operation in the area “Review”.
# origin: ai
matrix-discard-an-existing-pending-review-on-the-forge = 捨棄程式碼託管平台上現有的待送出審查

# An operation in the area “Review”.
# origin: ai
matrix-append-a-comment-to-an-existing-pending-review-on-the-forge = 向程式碼託管平台上現有的待送出審查追加評論

# An operation in the area “Review”.
# origin: ai
matrix-read-or-submit-a-review = 讀取或送出審查

# An operation in the area “Review”.
# origin: ai
matrix-dismiss-a-submitted-review = 撤銷已送出的審查

# An operation in the area “Review”.
# origin: ai
matrix-mark-or-unmark-a-file-as-viewed = 將檔案標記為已檢視或取消標記

# An operation in the area “Review”.
# origin: ai
matrix-list-candidate-reviewers = 列出可選的審查者

# An operation in the area “Review”.
# origin: ai
matrix-request-or-remove-individual-reviewers = 請求或移除個人審查者

# An operation in the area “Review”.
# origin: ai
matrix-look-up-teams-and-request-or-remove-team-reviewers = 尋找團隊，並請求或移除團隊審查者

# An operation in the area “Review verdict”.
# origin: ai
matrix-comment-without-a-verdict = 只評論，不給出結論

# An operation in the area “Review verdict”. The verdict: the changes are good.
# origin: ai
matrix-approve = 核准

# An operation in the area “Review verdict”. The verdict: something has to change first.
# origin: ai
matrix-request-changes = 請求變更

# An operation in the area “Review verdict”.
# origin: ai
matrix-withdraw-approval = 撤回核准

# An operation in the area “Review verdict”.
# origin: ai
matrix-withdraw-a-request-for-changes = 撤回變更請求

# An operation in the area “Review verdict”. A verdict of Azure DevOps. Shown there as “Approve with suggestions”.
# origin: ai
matrix-approve-with-suggestions = 核准並附帶建議

# An operation in the area “Review verdict”. A verdict of Azure DevOps: the reviewer waits for the author. Shown there as “Wait for author”.
# origin: ai
matrix-vote-waiting-for-author = 投票為等待作者處理

# An operation in the area “Review verdict”. A verdict of Azure DevOps: the changes are refused.
# origin: ai
matrix-reject = 拒絕

# An operation in the area “Review verdict”. Take a verdict back, on Azure DevOps.
# origin: ai
matrix-clear-the-review-vote = 清除審查投票

# An operation in the area “Review tools”.
# origin: ai
matrix-list-structured-review-tasks = 列出結構化的審查工作

# An operation in the area “Review tools”.
# origin: ai
matrix-create-or-edit-a-review-task = 建立或編輯審查工作

# An operation in the area “Review tools”.
# origin: ai
matrix-resolve-or-reopen-a-review-task = 解決或重新開啟審查工作

# An operation in the area “Review tools”.
# origin: ai
matrix-delete-a-review-task = 刪除審查工作

# An operation in the area “Review tools”.
# origin: ai
matrix-read-suggested-changes = 讀取建議的變更

# An operation in the area “Review tools”.
# origin: ai
matrix-apply-a-suggested-change-to-the-pull-request = 將建議的變更套用到 pull request

# An operation in the area “Review tools”.
# origin: ai
matrix-list-pull-request-attachments = 列出 pull request 的附件

# An operation in the area “Review tools”.
# origin: ai
matrix-upload-a-file-for-a-pull-request = 為 pull request 上傳檔案

# An operation in the area “Review tools”.
# origin: ai
matrix-delete-a-pull-request-attachment = 刪除 pull request 的附件

# An operation in the area “Merge and history”.
# origin: ai
matrix-merge-a-pull-request-with-a-merge-commit = 用合併提交來合併 pull request

# An operation in the area “Merge and history”. Squash: combine all commits into one.
# origin: ai
matrix-squash-and-merge-a-pull-request = 壓縮並合併 pull request

# An operation in the area “Merge and history”.
# origin: ai
matrix-rebase-and-merge-a-pull-request = 重定基底並合併 pull request

# An operation in the area “Merge and history”.
# origin: ai
matrix-update-the-pr-branch-by-merging-the-base = 合併基礎分支來更新 PR 分支

# An operation in the area “Merge and history”.
# origin: ai
matrix-update-the-pr-branch-by-rebasing = 透過重定基底來更新 PR 分支

# An operation in the area “Merge and history”.
# origin: ai
matrix-enable-or-disable-auto-merge-or-auto-complete = 啟用或停用自動合併或自動完成

# An operation in the area “Merge and history”.
# origin: ai
matrix-join-a-github-merge-queue = 加入 GitHub 合併佇列

# An operation in the area “Merge and history”.
# origin: ai
matrix-leave-a-github-merge-queue = 離開 GitHub 合併佇列

# An operation in the area “Merge and history”. Merge train: GitLab's queue of merge requests. MR means merge request.
# origin: ai
matrix-read-a-gitlab-merge-train-or-add-or-remove-an-mr = 讀取 GitLab merge train，或新增、移除 MR

# An operation in the area “Merge and history”.
# origin: ai
matrix-create-a-draft-revert-pull-request = 建立草稿形式的還原 pull request

# An operation in the area “Merge and history”.
# origin: ai
matrix-delete-a-merged-pull-request-s-branch = 刪除已合併 pull request 的分支

# An operation in the area “PR stacks”.
# origin: ai
matrix-discover-a-stack-of-prs-linked-by-their-branches = 探索透過分支相互關聯的 PR 堆疊

# An operation in the area “PR stacks”.
# origin: ai
matrix-read-native-github-stack-metadata = 讀取 GitHub 原生的堆疊中繼資料

# An operation in the area “PR stacks”. Give a pull request in the stack another base branch.
# origin: ai
matrix-retarget-a-layer-in-a-stack = 變更堆疊中某一層的目標分支

# An operation in the area “PR stacks”.
# origin: ai
matrix-merge-the-bottom-pull-request-in-a-stack = 合併堆疊中最底部的 pull request

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-workflows-or-pipeline-definitions = 列出工作流程或管線定義

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-and-open-repository-runs-or-builds = 列出並開啟版本庫的執行或建置

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-runs-for-one-specific-workflow = 列出某個特定工作流程的執行

# An operation in the area “CI workflows”.
# origin: ai
matrix-read-inputs-at-the-selected-ref-and-start-a-workflow = 讀取所選參照上的輸入並啟動工作流程

# An operation in the area “CI workflows”. workflow_dispatch is a name in GitHub's workflow files. Keep it as it is.
# origin: ai
matrix-maximum-github-workflow-dispatch-inputs = GitHub workflow_dispatch 輸入的最大數量

# An operation in the area “CI workflows”.
# origin: ai
matrix-find-the-new-github-run-after-manual-dispatch = 手動觸發後找到新的 GitHub 執行

# An operation in the area “CI workflows”. spec:inputs is a name in GitLab's pipeline files. Keep it as it is.
# origin: ai
matrix-start-a-gitlab-pipeline-that-declares-spec-inputs = 啟動宣告了 spec:inputs 的 GitLab 管線

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-list-the-jobs-or-steps-of-a-run = 列出某次執行的作業或步驟

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-read-a-completed-job-log = 閱讀已完成作業的記錄

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-read-the-log-while-a-job-is-running = 在作業執行時閱讀記錄

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-list-and-download-run-artifacts = 列出並下載執行產物

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-the-whole-existing-run = 重新執行整個現有的執行

# An operation in the area “CI run actions”. Run again is a button in GitComet Pro.
# origin: ai
matrix-start-a-new-pipeline-at-the-same-commit-using-run-again = 使用 Run again 在同一提交上啟動新的管線

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-the-failed-jobs-of-a-run = 重新執行某次執行中失敗的作業

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-one-selected-job = 重新執行選取的一個作業

# An operation in the area “CI run actions”.
# origin: ai
matrix-cancel-a-run = 取消執行

# An operation in the area “CI run actions”. Held: the run waits until a person allows it.
# origin: ai
matrix-approve-a-held-workflow-run-from-a-fork = 核准來自分叉的被暫停的工作流程執行

# In a cell: GitComet offers the action.
# origin: ai
matrix-yes = 是

# In a cell: GitComet tries the action, and the server decides whether it works.
# origin: ai
matrix-best-effort = 盡力而為

# In a cell: the server has to offer version 7.1 of its programming interface, which is called REST.
# origin: ai
matrix-needs-rest-7-1 = 需要 REST 7.1

# In a cell: signing in needs GitComet to be registered with the forge.
# origin: ai
matrix-registered-app = 已註冊的應用程式

# In a cell: GitComet does not offer the action here.
# origin: ai
matrix-no = 否

# In a cell: works on the forge's own website, such as Gitea.com, and not on servers that people run themselves.
# origin: ai
matrix-hosted-only = 僅限官方代管

# In a cell: the forge's server searches.
# origin: ai
matrix-server-search = 伺服器端搜尋

# In a cell: only what GitComet has already loaded is searched.
# origin: ai
matrix-loaded-rows = 已載入的列

# In a cell: one request for several pull requests. GraphQL is a name.
# origin: ai
matrix-batched-graphql = 批次 GraphQL

# In a cell: one request for each pull request (PR). REST is a name.
# origin: ai
matrix-per-pr-rest = 逐一 PR 使用 REST

# In a cell: the action does not work at the moment. The word leads to an explanation.
# origin: ai
matrix-known-issue = 已知問題

# In a cell: the forge itself keeps the review until it is submitted.
# origin: ai
matrix-native-review = 原生審查

# In a cell: GitLab keeps each comment as a draft until it is published.
# origin: ai
matrix-draft-notes = 草稿備註

# In a cell: kept only on this device.
# origin: ai
matrix-local = 本機

# In a cell: kept in step with the forge.
# origin: ai
matrix-synced = 已同步

# In a cell: needs a paid plan of GitLab.
# origin: ai
matrix-licensed-feature = 需要授權的功能

# In a cell: the file becomes an upload of the GitLab project.
# origin: ai
matrix-project-upload = 上傳到專案

# In a cell: a part of GitComet can do it, but the action is not offered. An adapter is the part that talks to one forge.
# origin: ai
matrix-adapter-only = 僅轉接器支援

# In a cell: works when the project has turned it on.
# origin: ai
matrix-if-enabled = 啟用後可用

# In a cell: works for pipelines that are written in YAML files.
# origin: ai
matrix-yaml-only = 僅限 YAML

# In a cell: a number that GitComet assumes, because the server does not say.
# origin: ai
matrix-25-assumed = 25（假定值）

# In a cell: not applicable: the row is about another product.
# origin: ai
matrix-n-a = 不適用

# In a cell: the server answers with the number (ID) of the new run.
# origin: ai
matrix-run-id = 執行 ID

# In a cell: it depends on the server.
# origin: ai
matrix-server-dependent = 取決於伺服器

# In a cell: GitComet searches for the new run.
# origin: ai
matrix-run-lookup = 查找執行

# In a cell: works for pipelines that ask for no input values.
# origin: ai
matrix-no-inputs = 無輸入

# In a cell: GitComet opens the forge's website for this action.
# origin: ai
matrix-browser = 瀏覽器

# In a cell: the action is available.
# origin: ai
matrix-enabled = 已啟用

# In a cell: Explore, a view of GitComet Pro, does not open.
# origin: ai
matrix-explore-unavailable = Explore 無法使用
