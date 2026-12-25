# The headings of the first columns.
# origin: ai
matrix-operation = 操作
    .area = 领域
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
matrix-private = 打开已批准的私有拉取请求

# In that table: a release of GitComet Pro and the day it came out.
# $release: a version number, such as 1.0.4.
# $date: a date, such as 10 November 2026.
# origin: ai
matrix-released = Pro { $release }，发布于 { $date }

# A GitHub Enterprise Server (GHES) whose version GitComet could not find out.
# origin: ai
matrix-ghes-undetected = GHES 版本未检测到
    .heading = 未检测到版本的 GHES

# $product: the name of a forge, such as Gitea.
# $version: a version number, such as 1.26.
# origin: ai
matrix-requires = 需要 { $product } { $version } 或更高版本。

# In the list of versions: a heading.
# $release: a forge and its version, such as Gitea 1.26.
# origin: ai
matrix-and-later = { $release } 及更高版本

# A condition after either of the two texts above.
# origin: ai
matrix-condition =
    .if-enabled = 项目必须启用 merge trains。
    .licensed-feature = GitLab 必须确认该项目拥有这项需要许可的功能。

# HTTP 405 is an error code. The text ends with a link.
# origin: ai
matrix-issue-threads = <strong>Gitea 1.23.0、1.24.0 和 1.25.0 · 评审讨论串。</strong>解决或重新打开讨论串会返回 HTTP 405，其状态保持不变。请向管理员询问能否升级到 Gitea 1.26 或更高版本。这两项操作在 1.26.0 和 1.27.1 上均可正常使用。
    .link = Gitea 评审接口路由

# HTTP 404 is an error code. Gitea Actions is a name. The text ends with a link.
# origin: ai
matrix-issue-runs = <strong>Gitea 1.27.1 · 工作流运行。</strong>从 GitComet 取消排队中的运行，或批准被暂停的复刻运行，会返回 HTTP 404。该运行仍处于排队或等待批准的状态。请在 Gitea Actions 中打开该运行来查看其状态。
    .link = Gitea Actions 接口路由

# An area: signing in to a forge and choosing repositories.
# origin: ai
matrix-connection = 连接

# An area: a repository on the forge.
# origin: ai
matrix-repository = 仓库

# An area: Explore is GitComet Pro's view of pull requests and issues. The word is the name of that view.
# origin: ai
matrix-explore = Explore

# An area: issues in the issue tracker.
# origin: ai
matrix-issues = 议题

# An area: labels and assignees of issues.
# origin: ai
matrix-issues-and-labels = 议题和标签

# An area: a pull request as a whole.
# origin: ai
matrix-pull-requests = 拉取请求

# An area: the comments on a pull request.
# origin: ai
matrix-conversation = 对话

# An area: reviewing the changes of a pull request.
# origin: ai
matrix-review = 评审

# An area: a verdict is a reviewer's decision about a pull request.
# origin: ai
matrix-review-verdict = 评审结论

# An area: tasks, suggested changes and attachments.
# origin: ai
matrix-review-tools = 评审工具

# An area: merging a pull request and what happens to its branch.
# origin: ai
matrix-merge-and-history = 合并与历史

# An area: a stack is a chain of pull requests where each one builds on the one below. PR means pull request.
# origin: ai
matrix-pr-stacks = PR 堆叠

# An area: CI means continuous integration: automatic builds and tests.
# origin: ai
matrix-ci-workflows = CI 工作流

# An area: a run consists of jobs, and each job writes a log.
# origin: ai
matrix-ci-jobs-and-logs = CI 作业和日志

# An area: what a person can do with a run.
# origin: ai
matrix-ci-run-actions = CI 运行操作

# An operation in the area “Connection”.
# origin: ai
matrix-connect-with-a-token = 使用令牌连接

# An operation in the area “Connection”.
# origin: ai
matrix-connect-using-browser-sign-in = 通过浏览器登录连接

# An operation in the area “Connection”.
# origin: ai
matrix-discover-repositories-accessible-to-the-account = 发现该账户可访问的仓库

# An operation in the area “Connection”. Approve: allow GitComet to work with the repository.
# origin: ai
matrix-approve-a-discovered-repository-on-this-device = 在此设备上批准一个已发现的仓库

# An operation in the area “Repository”.
# origin: ai
matrix-check-the-current-account-s-access-to-an-approved-repository = 检查当前账户对已批准仓库的访问权限

# An operation in the area “Repository”.
# origin: ai
matrix-publish-a-new-repository = 发布新仓库

# An operation in the area “Repository”.
# origin: ai
matrix-read-issue-and-pull-request-templates = 读取议题和拉取请求模板

# An operation in the area “Explore”.
# origin: ai
matrix-list-and-open-pull-requests-or-merge-requests = 列出并打开拉取请求或合并请求

# An operation in the area “Explore”.
# origin: ai
matrix-list-and-open-issues = 列出并打开议题

# An operation in the area “Explore”.
# origin: ai
matrix-search-pull-requests-and-supported-issue-lists = 搜索拉取请求和受支持的议题列表

# An operation in the area “Issues”.
# origin: ai
matrix-create-an-issue = 创建议题

# An operation in the area “Issues”.
# origin: ai
matrix-edit-the-title-or-body-of-an-issue = 编辑议题的标题或正文

# An operation in the area “Issues”.
# origin: ai
matrix-close-or-reopen-an-issue = 关闭或重新打开议题

# An operation in the area “Issues and labels”.
# origin: ai
matrix-list-repository-labels = 列出仓库标签

# An operation in the area “Issues and labels”.
# origin: ai
matrix-set-labels-on-an-issue-or-pull-request = 为议题或拉取请求设置标签

# An operation in the area “Issues and labels”.
# origin: ai
matrix-list-eligible-issue-assignees = 列出可指派的议题受理人

# An operation in the area “Issues and labels”.
# origin: ai
matrix-set-issue-assignees = 设置议题受理人

# An operation in the area “Pull requests”.
# origin: ai
matrix-create-a-pull-request = 创建拉取请求

# An operation in the area “Pull requests”.
# origin: ai
matrix-edit-a-pull-request = 编辑拉取请求

# An operation in the area “Pull requests”.
# origin: ai
matrix-close-or-decline-a-pull-request = 关闭或拒绝拉取请求

# An operation in the area “Pull requests”.
# origin: ai
matrix-reopen-a-closed-or-declined-pull-request = 重新打开已关闭或已拒绝的拉取请求

# An operation in the area “Pull requests”.
# origin: ai
matrix-convert-a-pull-request-to-draft = 将拉取请求转为草稿

# An operation in the area “Pull requests”.
# origin: ai
matrix-mark-a-draft-pull-request-ready-for-review = 将草稿拉取请求标记为可以评审

# An operation in the area “Pull requests”. Head: the newest commit of the pull request. Worktree: a second working folder of a Git repository.
# origin: ai
matrix-check-out-the-reviewed-head-into-a-worktree = 把评审过的最新提交检出到工作区

# An operation in the area “Pull requests”. Either side: the old and the new version of a file.
# origin: ai
matrix-list-changed-files-and-read-either-side-of-a-change = 列出更改的文件，并读取更改的任意一边

# An operation in the area “Pull requests”.
# origin: ai
matrix-list-commits-in-a-pull-request = 列出拉取请求中的提交

# An operation in the area “Pull requests”.
# origin: ai
matrix-read-a-single-commit-diff-from-the-forge = 从代码托管平台读取单个提交的差异

# An operation in the area “Pull requests”.
# origin: ai
matrix-read-commit-checks-or-policy-status-for-a-pull-request = 读取拉取请求的提交检查或策略状态

# An operation in the area “Pull requests”. Check: the result of an automatic test on a commit.
# origin: ai
matrix-read-check-summaries-for-several-pull-requests = 读取多个拉取请求的检查摘要

# An operation in the area “Pull requests”. Annotation: a note that an automatic check leaves on a line of code.
# origin: ai
matrix-read-individual-check-annotations = 读取单个检查注释

# An operation in the area “Pull requests”. Job log: the output of an automatic test.
# origin: ai
matrix-open-a-verified-check-s-matching-job-log = 打开与已验证的检查对应的作业日志

# An operation in the area “Conversation”.
# origin: ai
matrix-read-the-pull-request-conversation = 阅读拉取请求的对话

# An operation in the area “Conversation”.
# origin: ai
matrix-post-a-comment = 发表评论

# An operation in the area “Conversation”.
# origin: ai
matrix-edit-a-posted-comment = 编辑已发布的评论

# An operation in the area “Conversation”.
# origin: ai
matrix-delete-a-posted-comment = 删除已发布的评论

# An operation in the area “Conversation”.
# origin: ai
matrix-add-or-remove-a-reaction = 添加或移除表情回应

# An operation in the area “Conversation”.
# origin: ai
matrix-read-pull-request-activity = 查看拉取请求的动态

# An operation in the area “Conversation”. Subscription: whether the person gets notifications about it.
# origin: ai
matrix-read-or-change-a-pull-request-subscription = 查看或更改拉取请求的订阅

# An operation in the area “Review”.
# origin: ai
matrix-read-review-threads-and-their-comments = 阅读评审讨论串及其评论

# An operation in the area “Review”.
# origin: ai
matrix-post-an-inline-review-comment = 发布行内评审评论

# An operation in the area “Review”.
# origin: ai
matrix-reply-to-an-existing-review-thread = 回复现有的评审讨论串

# An operation in the area “Review”.
# origin: ai
matrix-resolve-or-reopen-a-review-thread = 解决或重新打开评审讨论串

# An operation in the area “Review”. Pending review: comments that only their author sees until the review is submitted.
# origin: ai
matrix-keep-a-pending-review-until-submission = 在提交之前保留待提交的评审

# An operation in the area “Review”.
# origin: ai
matrix-submit-an-existing-pending-review-on-the-forge = 提交代码托管平台上现有的待提交评审

# An operation in the area “Review”.
# origin: ai
matrix-discard-an-existing-pending-review-on-the-forge = 放弃代码托管平台上现有的待提交评审

# An operation in the area “Review”.
# origin: ai
matrix-append-a-comment-to-an-existing-pending-review-on-the-forge = 向代码托管平台上现有的待提交评审追加评论

# An operation in the area “Review”.
# origin: ai
matrix-read-or-submit-a-review = 读取或提交评审

# An operation in the area “Review”.
# origin: ai
matrix-dismiss-a-submitted-review = 撤销已提交的评审

# An operation in the area “Review”.
# origin: ai
matrix-mark-or-unmark-a-file-as-viewed = 将文件标记为已查看或取消标记

# An operation in the area “Review”.
# origin: ai
matrix-list-candidate-reviewers = 列出可选的评审者

# An operation in the area “Review”.
# origin: ai
matrix-request-or-remove-individual-reviewers = 请求或移除个人评审者

# An operation in the area “Review”.
# origin: ai
matrix-look-up-teams-and-request-or-remove-team-reviewers = 查找团队，并请求或移除团队评审者

# An operation in the area “Review verdict”.
# origin: ai
matrix-comment-without-a-verdict = 只评论，不给出结论

# An operation in the area “Review verdict”. The verdict: the changes are good.
# origin: ai
matrix-approve = 批准

# An operation in the area “Review verdict”. The verdict: something has to change first.
# origin: ai
matrix-request-changes = 请求更改

# An operation in the area “Review verdict”.
# origin: ai
matrix-withdraw-approval = 撤回批准

# An operation in the area “Review verdict”.
# origin: ai
matrix-withdraw-a-request-for-changes = 撤回更改请求

# An operation in the area “Review verdict”. A verdict of Azure DevOps. Shown there as “Approve with suggestions”.
# origin: ai
matrix-approve-with-suggestions = 批准并附带建议

# An operation in the area “Review verdict”. A verdict of Azure DevOps: the reviewer waits for the author. Shown there as “Wait for author”.
# origin: ai
matrix-vote-waiting-for-author = 投票为等待作者处理

# An operation in the area “Review verdict”. A verdict of Azure DevOps: the changes are refused.
# origin: ai
matrix-reject = 拒绝

# An operation in the area “Review verdict”. Take a verdict back, on Azure DevOps.
# origin: ai
matrix-clear-the-review-vote = 清除评审投票

# An operation in the area “Review tools”.
# origin: ai
matrix-list-structured-review-tasks = 列出结构化的评审任务

# An operation in the area “Review tools”.
# origin: ai
matrix-create-or-edit-a-review-task = 创建或编辑评审任务

# An operation in the area “Review tools”.
# origin: ai
matrix-resolve-or-reopen-a-review-task = 解决或重新打开评审任务

# An operation in the area “Review tools”.
# origin: ai
matrix-delete-a-review-task = 删除评审任务

# An operation in the area “Review tools”.
# origin: ai
matrix-read-suggested-changes = 读取建议的更改

# An operation in the area “Review tools”.
# origin: ai
matrix-apply-a-suggested-change-to-the-pull-request = 将建议的更改应用到拉取请求

# An operation in the area “Review tools”.
# origin: ai
matrix-list-pull-request-attachments = 列出拉取请求的附件

# An operation in the area “Review tools”.
# origin: ai
matrix-upload-a-file-for-a-pull-request = 为拉取请求上传文件

# An operation in the area “Review tools”.
# origin: ai
matrix-delete-a-pull-request-attachment = 删除拉取请求的附件

# An operation in the area “Merge and history”.
# origin: ai
matrix-merge-a-pull-request-with-a-merge-commit = 用合并提交来合并拉取请求

# An operation in the area “Merge and history”. Squash: combine all commits into one.
# origin: ai
matrix-squash-and-merge-a-pull-request = 压缩并合并拉取请求

# An operation in the area “Merge and history”.
# origin: ai
matrix-rebase-and-merge-a-pull-request = 变基并合并拉取请求

# An operation in the area “Merge and history”.
# origin: ai
matrix-update-the-pr-branch-by-merging-the-base = 合并基础分支来更新 PR 分支

# An operation in the area “Merge and history”.
# origin: ai
matrix-update-the-pr-branch-by-rebasing = 通过变基来更新 PR 分支

# An operation in the area “Merge and history”.
# origin: ai
matrix-enable-or-disable-auto-merge-or-auto-complete = 启用或停用自动合并或自动完成

# An operation in the area “Merge and history”.
# origin: ai
matrix-join-a-github-merge-queue = 加入 GitHub 合并队列

# An operation in the area “Merge and history”.
# origin: ai
matrix-leave-a-github-merge-queue = 离开 GitHub 合并队列

# An operation in the area “Merge and history”. Merge train: GitLab's queue of merge requests. MR means merge request.
# origin: ai
matrix-read-a-gitlab-merge-train-or-add-or-remove-an-mr = 读取 GitLab merge train，或添加、移除 MR

# An operation in the area “Merge and history”.
# origin: ai
matrix-create-a-draft-revert-pull-request = 创建草稿形式的还原拉取请求

# An operation in the area “Merge and history”.
# origin: ai
matrix-delete-a-merged-pull-request-s-branch = 删除已合并拉取请求的分支

# An operation in the area “PR stacks”.
# origin: ai
matrix-discover-a-stack-of-prs-linked-by-their-branches = 发现通过分支相互关联的 PR 堆叠

# An operation in the area “PR stacks”.
# origin: ai
matrix-read-native-github-stack-metadata = 读取 GitHub 原生的堆叠元数据

# An operation in the area “PR stacks”. Give a pull request in the stack another base branch.
# origin: ai
matrix-retarget-a-layer-in-a-stack = 更改堆叠中某一层的目标分支

# An operation in the area “PR stacks”.
# origin: ai
matrix-merge-the-bottom-pull-request-in-a-stack = 合并堆叠中最底部的拉取请求

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-workflows-or-pipeline-definitions = 列出工作流或流水线定义

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-and-open-repository-runs-or-builds = 列出并打开仓库的运行或构建

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-runs-for-one-specific-workflow = 列出某个特定工作流的运行

# An operation in the area “CI workflows”.
# origin: ai
matrix-read-inputs-at-the-selected-ref-and-start-a-workflow = 读取所选引用上的输入并启动工作流

# An operation in the area “CI workflows”. workflow_dispatch is a name in GitHub's workflow files. Keep it as it is.
# origin: ai
matrix-maximum-github-workflow-dispatch-inputs = GitHub workflow_dispatch 输入的最大数量

# An operation in the area “CI workflows”.
# origin: ai
matrix-find-the-new-github-run-after-manual-dispatch = 手动触发后找到新的 GitHub 运行

# An operation in the area “CI workflows”. spec:inputs is a name in GitLab's pipeline files. Keep it as it is.
# origin: ai
matrix-start-a-gitlab-pipeline-that-declares-spec-inputs = 启动声明了 spec:inputs 的 GitLab 流水线

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-list-the-jobs-or-steps-of-a-run = 列出某次运行的作业或步骤

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-read-a-completed-job-log = 阅读已完成作业的日志

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-read-the-log-while-a-job-is-running = 在作业运行时阅读日志

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-list-and-download-run-artifacts = 列出并下载运行产物

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-the-whole-existing-run = 重新运行整个现有的运行

# An operation in the area “CI run actions”. Run again is a button in GitComet Pro.
# origin: ai
matrix-start-a-new-pipeline-at-the-same-commit-using-run-again = 使用 Run again 在同一提交上启动新的流水线

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-the-failed-jobs-of-a-run = 重新运行某次运行中失败的作业

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-one-selected-job = 重新运行选定的一个作业

# An operation in the area “CI run actions”.
# origin: ai
matrix-cancel-a-run = 取消运行

# An operation in the area “CI run actions”. Held: the run waits until a person allows it.
# origin: ai
matrix-approve-a-held-workflow-run-from-a-fork = 批准来自复刻的被暂停的工作流运行

# In a cell: GitComet offers the action.
# origin: ai
matrix-yes = 是

# In a cell: GitComet tries the action, and the server decides whether it works.
# origin: ai
matrix-best-effort = 尽力而为

# In a cell: the server has to offer version 7.1 of its programming interface, which is called REST.
# origin: ai
matrix-needs-rest-7-1 = 需要 REST 7.1

# In a cell: signing in needs GitComet to be registered with the forge.
# origin: ai
matrix-registered-app = 已注册的应用

# In a cell: GitComet does not offer the action here.
# origin: ai
matrix-no = 否

# In a cell: works on the forge's own website, such as Gitea.com, and not on servers that people run themselves.
# origin: ai
matrix-hosted-only = 仅限官方托管

# In a cell: the forge's server searches.
# origin: ai
matrix-server-search = 服务器端搜索

# In a cell: only what GitComet has already loaded is searched.
# origin: ai
matrix-loaded-rows = 已加载的行

# In a cell: one request for several pull requests. GraphQL is a name.
# origin: ai
matrix-batched-graphql = 批量 GraphQL

# In a cell: one request for each pull request (PR). REST is a name.
# origin: ai
matrix-per-pr-rest = 逐个 PR 使用 REST

# In a cell: the action does not work at the moment. The word leads to an explanation.
# origin: ai
matrix-known-issue = 已知问题

# In a cell: the forge itself keeps the review until it is submitted.
# origin: ai
matrix-native-review = 原生评审

# In a cell: GitLab keeps each comment as a draft until it is published.
# origin: ai
matrix-draft-notes = 草稿备注

# In a cell: kept only on this device.
# origin: ai
matrix-local = 本地

# In a cell: kept in step with the forge.
# origin: ai
matrix-synced = 已同步

# In a cell: needs a paid plan of GitLab.
# origin: ai
matrix-licensed-feature = 需要许可的功能

# In a cell: the file becomes an upload of the GitLab project.
# origin: ai
matrix-project-upload = 上传到项目

# In a cell: a part of GitComet can do it, but the action is not offered. An adapter is the part that talks to one forge.
# origin: ai
matrix-adapter-only = 仅适配器支持

# In a cell: works when the project has turned it on.
# origin: ai
matrix-if-enabled = 启用后可用

# In a cell: works for pipelines that are written in YAML files.
# origin: ai
matrix-yaml-only = 仅限 YAML

# In a cell: a number that GitComet assumes, because the server does not say.
# origin: ai
matrix-25-assumed = 25（假定值）

# In a cell: not applicable: the row is about another product.
# origin: ai
matrix-n-a = 不适用

# In a cell: the server answers with the number (ID) of the new run.
# origin: ai
matrix-run-id = 运行 ID

# In a cell: it depends on the server.
# origin: ai
matrix-server-dependent = 取决于服务器

# In a cell: GitComet searches for the new run.
# origin: ai
matrix-run-lookup = 查找运行

# In a cell: works for pipelines that ask for no input values.
# origin: ai
matrix-no-inputs = 无输入

# In a cell: GitComet opens the forge's website for this action.
# origin: ai
matrix-browser = 浏览器

# In a cell: the action is available.
# origin: ai
matrix-enabled = 已启用

# In a cell: Explore, a view of GitComet Pro, does not open.
# origin: ai
matrix-explore-unavailable = Explore 不可用
