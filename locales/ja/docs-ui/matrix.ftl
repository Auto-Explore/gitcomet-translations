# The headings of the first columns.
# origin: ai
matrix-operation = 操作
    .area = 分野
    .release = GitComet Proのリリース

# Above a table with a selection of operations.
# $release: a version of GitComet Pro, such as 1.0.5.
# origin: ai
matrix-selected = Pro { $release }の主な操作

# Above a table: the forge, the area, and the release of GitComet Pro.
# $forge: the name of a forge, such as GitHub.
# $area: an area, such as Pull requests.
# $release: a version of GitComet Pro, such as 1.0.5.
# origin: ai
matrix-of-forge = { $forge } · Pro { $release }の{ $area }

# Above a table that compares releases of GitComet Pro.
# origin: ai
matrix-private = 承認済みの非公開プルリクエストを開く

# In that table: a release of GitComet Pro and the day it came out.
# $release: a version number, such as 1.0.4.
# $date: a date, such as 10 November 2026.
# origin: ai
matrix-released = Pro { $release }、{ $date }リリース

# A GitHub Enterprise Server (GHES) whose version GitComet could not find out.
# origin: ai
matrix-ghes-undetected = GHESのバージョン未検出
    .heading = バージョン未検出のGHES

# $product: the name of a forge, such as Gitea.
# $version: a version number, such as 1.26.
# origin: ai
matrix-requires = { $product } { $version }以降が必要です。

# In the list of versions: a heading.
# $release: a forge and its version, such as Gitea 1.26.
# origin: ai
matrix-and-later = { $release }以降

# A condition after either of the two texts above.
# origin: ai
matrix-condition =
    .if-enabled = プロジェクトでmerge trainsが有効になっている必要があります。
    .licensed-feature = プロジェクトでこのライセンス機能が使えることを、GitLabが確認する必要があります。

# HTTP 405 is an error code. The text ends with a link.
# origin: ai
matrix-issue-threads = <strong>Gitea 1.23.0、1.24.0、1.25.0 · レビュースレッド。</strong>スレッドを解決または再開するとHTTP 405が返り、状態は変わりません。Gitea 1.26以降について管理者に相談してください。1.26.0と1.27.1では、どちらの操作も動作しました。
    .link = Giteaのレビュー用ルート

# HTTP 404 is an error code. Gitea Actions is a name. The text ends with a link.
# origin: ai
matrix-issue-runs = <strong>Gitea 1.27.1 · ワークフローの実行。</strong>GitCometから、待機中の実行をキャンセルしたり、保留中のforkの実行を承認したりすると、HTTP 404が返ります。実行は待機中または承認待ちのままです。Gitea Actionsでその実行を開き、状態を確認してください。
    .link = Gitea Actionsのルート

# An area: signing in to a forge and choosing repositories.
# origin: ai
matrix-connection = 接続

# An area: a repository on the forge.
# origin: ai
matrix-repository = リポジトリ

# An area: Explore is GitComet Pro's view of pull requests and issues. The word is the name of that view.
# origin: ai
matrix-explore = Explore

# An area: issues in the issue tracker.
# origin: ai
matrix-issues = issue

# An area: labels and assignees of issues.
# origin: ai
matrix-issues-and-labels = issueとラベル

# An area: a pull request as a whole.
# origin: ai
matrix-pull-requests = プルリクエスト

# An area: the comments on a pull request.
# origin: ai
matrix-conversation = 会話

# An area: reviewing the changes of a pull request.
# origin: ai
matrix-review = レビュー

# An area: a verdict is a reviewer's decision about a pull request.
# origin: ai
matrix-review-verdict = レビューの判定

# An area: tasks, suggested changes and attachments.
# origin: ai
matrix-review-tools = レビューツール

# An area: merging a pull request and what happens to its branch.
# origin: ai
matrix-merge-and-history = mergeと履歴

# An area: a stack is a chain of pull requests where each one builds on the one below. PR means pull request.
# origin: ai
matrix-pr-stacks = PRのスタック

# An area: CI means continuous integration: automatic builds and tests.
# origin: ai
matrix-ci-workflows = CIワークフロー

# An area: a run consists of jobs, and each job writes a log.
# origin: ai
matrix-ci-jobs-and-logs = CIのジョブとログ

# An area: what a person can do with a run.
# origin: ai
matrix-ci-run-actions = CI実行の操作

# An operation in the area “Connection”.
# origin: ai
matrix-connect-with-a-token = トークンで接続する

# An operation in the area “Connection”.
# origin: ai
matrix-connect-using-browser-sign-in = ブラウザーでのサインインで接続する

# An operation in the area “Connection”.
# origin: ai
matrix-discover-repositories-accessible-to-the-account = アカウントでアクセスできるリポジトリを検出する

# An operation in the area “Connection”. Approve: allow GitComet to work with the repository.
# origin: ai
matrix-approve-a-discovered-repository-on-this-device = 検出したリポジトリをこのデバイスで承認する

# An operation in the area “Repository”.
# origin: ai
matrix-check-the-current-account-s-access-to-an-approved-repository = 承認済みリポジトリに対する現在のアカウントのアクセス権を確認する

# An operation in the area “Repository”.
# origin: ai
matrix-publish-a-new-repository = 新しいリポジトリを公開する

# An operation in the area “Repository”.
# origin: ai
matrix-read-issue-and-pull-request-templates = issueとプルリクエストのテンプレートを読む

# An operation in the area “Explore”.
# origin: ai
matrix-list-and-open-pull-requests-or-merge-requests = プルリクエストまたはマージリクエストを一覧表示して開く

# An operation in the area “Explore”.
# origin: ai
matrix-list-and-open-issues = issueを一覧表示して開く

# An operation in the area “Explore”.
# origin: ai
matrix-search-pull-requests-and-supported-issue-lists = プルリクエストと、対応しているissue一覧を検索する

# An operation in the area “Issues”.
# origin: ai
matrix-create-an-issue = issueを作成する

# An operation in the area “Issues”.
# origin: ai
matrix-edit-the-title-or-body-of-an-issue = issueのタイトルまたは本文を編集する

# An operation in the area “Issues”.
# origin: ai
matrix-close-or-reopen-an-issue = issueを閉じる、または再開する

# An operation in the area “Issues and labels”.
# origin: ai
matrix-list-repository-labels = リポジトリのラベルを一覧表示する

# An operation in the area “Issues and labels”.
# origin: ai
matrix-set-labels-on-an-issue-or-pull-request = issueまたはプルリクエストにラベルを設定する

# An operation in the area “Issues and labels”.
# origin: ai
matrix-list-eligible-issue-assignees = issueに割り当て可能な担当者を一覧表示する

# An operation in the area “Issues and labels”.
# origin: ai
matrix-set-issue-assignees = issueの担当者を設定する

# An operation in the area “Pull requests”.
# origin: ai
matrix-create-a-pull-request = プルリクエストを作成する

# An operation in the area “Pull requests”.
# origin: ai
matrix-edit-a-pull-request = プルリクエストを編集する

# An operation in the area “Pull requests”.
# origin: ai
matrix-close-or-decline-a-pull-request = プルリクエストを閉じる、または却下する

# An operation in the area “Pull requests”.
# origin: ai
matrix-reopen-a-closed-or-declined-pull-request = 閉じた、または却下したプルリクエストを再開する

# An operation in the area “Pull requests”.
# origin: ai
matrix-convert-a-pull-request-to-draft = プルリクエストを下書きに変更する

# An operation in the area “Pull requests”.
# origin: ai
matrix-mark-a-draft-pull-request-ready-for-review = 下書きのプルリクエストをレビュー可能にする

# An operation in the area “Pull requests”. Head: the newest commit of the pull request. Worktree: a second working folder of a Git repository.
# origin: ai
matrix-check-out-the-reviewed-head-into-a-worktree = レビューした先頭のcommitをworktreeにcheckoutする

# An operation in the area “Pull requests”. Either side: the old and the new version of a file.
# origin: ai
matrix-list-changed-files-and-read-either-side-of-a-change = 変更されたファイルを一覧表示し、変更のどちらの側も読む

# An operation in the area “Pull requests”.
# origin: ai
matrix-list-commits-in-a-pull-request = プルリクエストのcommitを一覧表示する

# An operation in the area “Pull requests”.
# origin: ai
matrix-read-a-single-commit-diff-from-the-forge = ホスティングサービスから1つのcommitの差分を読む

# An operation in the area “Pull requests”.
# origin: ai
matrix-read-commit-checks-or-policy-status-for-a-pull-request = プルリクエストのcommitチェックまたはポリシーの状態を読む

# An operation in the area “Pull requests”. Check: the result of an automatic test on a commit.
# origin: ai
matrix-read-check-summaries-for-several-pull-requests = 複数のプルリクエストのチェック概要を読む

# An operation in the area “Pull requests”. Annotation: a note that an automatic check leaves on a line of code.
# origin: ai
matrix-read-individual-check-annotations = 個々のチェックの注釈を読む

# An operation in the area “Pull requests”. Job log: the output of an automatic test.
# origin: ai
matrix-open-a-verified-check-s-matching-job-log = 検証済みのチェックに対応するジョブのログを開く

# An operation in the area “Conversation”.
# origin: ai
matrix-read-the-pull-request-conversation = プルリクエストの会話を読む

# An operation in the area “Conversation”.
# origin: ai
matrix-post-a-comment = コメントを投稿する

# An operation in the area “Conversation”.
# origin: ai
matrix-edit-a-posted-comment = 投稿したコメントを編集する

# An operation in the area “Conversation”.
# origin: ai
matrix-delete-a-posted-comment = 投稿したコメントを削除する

# An operation in the area “Conversation”.
# origin: ai
matrix-add-or-remove-a-reaction = リアクションを追加または削除する

# An operation in the area “Conversation”.
# origin: ai
matrix-read-pull-request-activity = プルリクエストのアクティビティを読む

# An operation in the area “Conversation”. Subscription: whether the person gets notifications about it.
# origin: ai
matrix-read-or-change-a-pull-request-subscription = プルリクエストの通知登録を確認または変更する

# An operation in the area “Review”.
# origin: ai
matrix-read-review-threads-and-their-comments = レビュースレッドとそのコメントを読む

# An operation in the area “Review”.
# origin: ai
matrix-post-an-inline-review-comment = 行へのレビューコメントを投稿する

# An operation in the area “Review”.
# origin: ai
matrix-reply-to-an-existing-review-thread = 既存のレビュースレッドに返信する

# An operation in the area “Review”.
# origin: ai
matrix-resolve-or-reopen-a-review-thread = レビュースレッドを解決または再開する

# An operation in the area “Review”. Pending review: comments that only their author sees until the review is submitted.
# origin: ai
matrix-keep-a-pending-review-until-submission = 送信するまでレビューを保留しておく

# An operation in the area “Review”.
# origin: ai
matrix-submit-an-existing-pending-review-on-the-forge = ホスティングサービス上の保留中のレビューを送信する

# An operation in the area “Review”.
# origin: ai
matrix-discard-an-existing-pending-review-on-the-forge = ホスティングサービス上の保留中のレビューを破棄する

# An operation in the area “Review”.
# origin: ai
matrix-append-a-comment-to-an-existing-pending-review-on-the-forge = ホスティングサービス上の保留中のレビューにコメントを追加する

# An operation in the area “Review”.
# origin: ai
matrix-read-or-submit-a-review = レビューを読む、または送信する

# An operation in the area “Review”.
# origin: ai
matrix-dismiss-a-submitted-review = 送信済みのレビューを却下する

# An operation in the area “Review”.
# origin: ai
matrix-mark-or-unmark-a-file-as-viewed = ファイルを確認済みにする、または取り消す

# An operation in the area “Review”.
# origin: ai
matrix-list-candidate-reviewers = レビュアーの候補を一覧表示する

# An operation in the area “Review”.
# origin: ai
matrix-request-or-remove-individual-reviewers = 個人のレビュアーを依頼または削除する

# An operation in the area “Review”.
# origin: ai
matrix-look-up-teams-and-request-or-remove-team-reviewers = チームを検索し、チームのレビュアーを依頼または削除する

# An operation in the area “Review verdict”.
# origin: ai
matrix-comment-without-a-verdict = 判定なしでコメントする

# An operation in the area “Review verdict”. The verdict: the changes are good.
# origin: ai
matrix-approve = 承認する

# An operation in the area “Review verdict”. The verdict: something has to change first.
# origin: ai
matrix-request-changes = 変更を依頼する

# An operation in the area “Review verdict”.
# origin: ai
matrix-withdraw-approval = 承認を取り消す

# An operation in the area “Review verdict”.
# origin: ai
matrix-withdraw-a-request-for-changes = 変更の依頼を取り下げる

# An operation in the area “Review verdict”. A verdict of Azure DevOps. Shown there as “Approve with suggestions”.
# origin: ai
matrix-approve-with-suggestions = 提案付きで承認する

# An operation in the area “Review verdict”. A verdict of Azure DevOps: the reviewer waits for the author. Shown there as “Wait for author”.
# origin: ai
matrix-vote-waiting-for-author = 作成者待ちに投票する

# An operation in the area “Review verdict”. A verdict of Azure DevOps: the changes are refused.
# origin: ai
matrix-reject = 却下する

# An operation in the area “Review verdict”. Take a verdict back, on Azure DevOps.
# origin: ai
matrix-clear-the-review-vote = レビューの投票を取り消す

# An operation in the area “Review tools”.
# origin: ai
matrix-list-structured-review-tasks = 構造化されたレビュータスクを一覧表示する

# An operation in the area “Review tools”.
# origin: ai
matrix-create-or-edit-a-review-task = レビュータスクを作成または編集する

# An operation in the area “Review tools”.
# origin: ai
matrix-resolve-or-reopen-a-review-task = レビュータスクを解決または再開する

# An operation in the area “Review tools”.
# origin: ai
matrix-delete-a-review-task = レビュータスクを削除する

# An operation in the area “Review tools”.
# origin: ai
matrix-read-suggested-changes = 提案された変更を読む

# An operation in the area “Review tools”.
# origin: ai
matrix-apply-a-suggested-change-to-the-pull-request = 提案された変更をプルリクエストに適用する

# An operation in the area “Review tools”.
# origin: ai
matrix-list-pull-request-attachments = プルリクエストの添付ファイルを一覧表示する

# An operation in the area “Review tools”.
# origin: ai
matrix-upload-a-file-for-a-pull-request = プルリクエスト用のファイルをアップロードする

# An operation in the area “Review tools”.
# origin: ai
matrix-delete-a-pull-request-attachment = プルリクエストの添付ファイルを削除する

# An operation in the area “Merge and history”.
# origin: ai
matrix-merge-a-pull-request-with-a-merge-commit = merge commitを作ってプルリクエストをmergeする

# An operation in the area “Merge and history”. Squash: combine all commits into one.
# origin: ai
matrix-squash-and-merge-a-pull-request = プルリクエストをsquashしてmergeする

# An operation in the area “Merge and history”.
# origin: ai
matrix-rebase-and-merge-a-pull-request = プルリクエストをrebaseしてmergeする

# An operation in the area “Merge and history”.
# origin: ai
matrix-update-the-pr-branch-by-merging-the-base = baseをmergeしてPRのbranchを更新する

# An operation in the area “Merge and history”.
# origin: ai
matrix-update-the-pr-branch-by-rebasing = rebaseでPRのbranchを更新する

# An operation in the area “Merge and history”.
# origin: ai
matrix-enable-or-disable-auto-merge-or-auto-complete = 自動mergeまたは自動完了を有効または無効にする

# An operation in the area “Merge and history”.
# origin: ai
matrix-join-a-github-merge-queue = GitHubのmerge queueに参加する

# An operation in the area “Merge and history”.
# origin: ai
matrix-leave-a-github-merge-queue = GitHubのmerge queueから抜ける

# An operation in the area “Merge and history”. Merge train: GitLab's queue of merge requests. MR means merge request.
# origin: ai
matrix-read-a-gitlab-merge-train-or-add-or-remove-an-mr = GitLabのmerge trainを読む、またはMRを追加・削除する

# An operation in the area “Merge and history”.
# origin: ai
matrix-create-a-draft-revert-pull-request = revertのプルリクエストを下書きで作成する

# An operation in the area “Merge and history”.
# origin: ai
matrix-delete-a-merged-pull-request-s-branch = merge済みのプルリクエストのbranchを削除する

# An operation in the area “PR stacks”.
# origin: ai
matrix-discover-a-stack-of-prs-linked-by-their-branches = branchでつながったPRのスタックを検出する

# An operation in the area “PR stacks”.
# origin: ai
matrix-read-native-github-stack-metadata = GitHubネイティブのスタックのメタデータを読む

# An operation in the area “PR stacks”. Give a pull request in the stack another base branch.
# origin: ai
matrix-retarget-a-layer-in-a-stack = スタックの中の層の対象branchを変える

# An operation in the area “PR stacks”.
# origin: ai
matrix-merge-the-bottom-pull-request-in-a-stack = スタックの一番下のプルリクエストをmergeする

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-workflows-or-pipeline-definitions = ワークフローまたはパイプラインの定義を一覧表示する

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-and-open-repository-runs-or-builds = リポジトリの実行またはビルドを一覧表示して開く

# An operation in the area “CI workflows”.
# origin: ai
matrix-list-runs-for-one-specific-workflow = 特定のワークフローの実行を一覧表示する

# An operation in the area “CI workflows”.
# origin: ai
matrix-read-inputs-at-the-selected-ref-and-start-a-workflow = 選択したrefの入力を読み、ワークフローを開始する

# An operation in the area “CI workflows”. workflow_dispatch is a name in GitHub's workflow files. Keep it as it is.
# origin: ai
matrix-maximum-github-workflow-dispatch-inputs = GitHubのworkflow_dispatchの入力の最大数

# An operation in the area “CI workflows”.
# origin: ai
matrix-find-the-new-github-run-after-manual-dispatch = 手動で起動した後にGitHubの新しい実行を見つける

# An operation in the area “CI workflows”. spec:inputs is a name in GitLab's pipeline files. Keep it as it is.
# origin: ai
matrix-start-a-gitlab-pipeline-that-declares-spec-inputs = spec:inputsを宣言しているGitLabパイプラインを開始する

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-list-the-jobs-or-steps-of-a-run = 実行のジョブまたはステップを一覧表示する

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-read-a-completed-job-log = 完了したジョブのログを読む

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-read-the-log-while-a-job-is-running = 実行中のジョブのログを読む

# An operation in the area “CI jobs and logs”.
# origin: ai
matrix-list-and-download-run-artifacts = 実行の成果物を一覧表示してダウンロードする

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-the-whole-existing-run = 既存の実行全体を再実行する

# An operation in the area “CI run actions”. Run again is a button in GitComet Pro.
# origin: ai
matrix-start-a-new-pipeline-at-the-same-commit-using-run-again = Run againで同じcommitの新しいパイプラインを開始する

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-the-failed-jobs-of-a-run = 実行の中で失敗したジョブを再実行する

# An operation in the area “CI run actions”.
# origin: ai
matrix-rerun-one-selected-job = 選択した1つのジョブを再実行する

# An operation in the area “CI run actions”.
# origin: ai
matrix-cancel-a-run = 実行をキャンセルする

# An operation in the area “CI run actions”. Held: the run waits until a person allows it.
# origin: ai
matrix-approve-a-held-workflow-run-from-a-fork = forkからの保留中のワークフロー実行を承認する

# In a cell: GitComet offers the action.
# origin: ai
matrix-yes = はい

# In a cell: GitComet tries the action, and the server decides whether it works.
# origin: ai
matrix-best-effort = ベストエフォート

# In a cell: the server has to offer version 7.1 of its programming interface, which is called REST.
# origin: ai
matrix-needs-rest-7-1 = REST 7.1が必要

# In a cell: signing in needs GitComet to be registered with the forge.
# origin: ai
matrix-registered-app = 登録済みアプリ

# In a cell: GitComet does not offer the action here.
# origin: ai
matrix-no = いいえ

# In a cell: works on the forge's own website, such as Gitea.com, and not on servers that people run themselves.
# origin: ai
matrix-hosted-only = ホスト版のみ

# In a cell: the forge's server searches.
# origin: ai
matrix-server-search = サーバー側の検索

# In a cell: only what GitComet has already loaded is searched.
# origin: ai
matrix-loaded-rows = 読み込み済みの行

# In a cell: one request for several pull requests. GraphQL is a name.
# origin: ai
matrix-batched-graphql = GraphQLの一括取得

# In a cell: one request for each pull request (PR). REST is a name.
# origin: ai
matrix-per-pr-rest = PRごとのREST

# In a cell: the action does not work at the moment. The word leads to an explanation.
# origin: ai
matrix-known-issue = 既知の問題

# In a cell: the forge itself keeps the review until it is submitted.
# origin: ai
matrix-native-review = ネイティブのレビュー

# In a cell: GitLab keeps each comment as a draft until it is published.
# origin: ai
matrix-draft-notes = 下書きのメモ

# In a cell: kept only on this device.
# origin: ai
matrix-local = ローカル

# In a cell: kept in step with the forge.
# origin: ai
matrix-synced = 同期あり

# In a cell: needs a paid plan of GitLab.
# origin: ai
matrix-licensed-feature = ライセンス機能

# In a cell: the file becomes an upload of the GitLab project.
# origin: ai
matrix-project-upload = プロジェクトへのアップロード

# In a cell: a part of GitComet can do it, but the action is not offered. An adapter is the part that talks to one forge.
# origin: ai
matrix-adapter-only = アダプターのみ

# In a cell: works when the project has turned it on.
# origin: ai
matrix-if-enabled = 有効な場合

# In a cell: works for pipelines that are written in YAML files.
# origin: ai
matrix-yaml-only = YAMLのみ

# In a cell: a number that GitComet assumes, because the server does not say.
# origin: ai
matrix-25-assumed = 25（想定値）

# In a cell: not applicable: the row is about another product.
# origin: ai
matrix-n-a = 対象外

# In a cell: the server answers with the number (ID) of the new run.
# origin: ai
matrix-run-id = 実行ID

# In a cell: it depends on the server.
# origin: ai
matrix-server-dependent = サーバーによる

# In a cell: GitComet searches for the new run.
# origin: ai
matrix-run-lookup = 実行の検索

# In a cell: works for pipelines that ask for no input values.
# origin: ai
matrix-no-inputs = 入力なし

# In a cell: GitComet opens the forge's website for this action.
# origin: ai
matrix-browser = ブラウザー

# In a cell: the action is available.
# origin: ai
matrix-enabled = 有効

# In a cell: Explore, a view of GitComet Pro, does not open.
# origin: ai
matrix-explore-unavailable = Exploreは利用不可
