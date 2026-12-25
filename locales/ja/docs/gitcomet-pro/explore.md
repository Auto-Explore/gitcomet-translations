---
title: "Explore"
description: "GitComet ProのExploreワークスペースで、リポジトリの承認済みリモートのプルリクエストの閲覧、絞り込み、作成、merge、issueの作業、ワークフローの実行の開始、追跡、再実行を行います。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 5
reviewedVersion: "1.1.0"
origin: ai
---

Exploreには、開いているリポジトリについて、ホスティングサービス上のプルリクエスト、issue、ワークフローの実行が表示されます。HistoryとReviewの隣にある**Explore**タブで開きます。

Exploreを使うには、リポジトリがあるサービスについて[ホスティングサービスとの接続](../forge-connections/)が必要で、リポジトリがこのデバイスで承認されている必要があります。それまでは、解決用のボタンとともに**Repository approval required**と表示されます。

表示される操作は、デスクトップアプリのビルドとホスティングサービスのバージョンによって異なります。古いGitHub Enterprise Serverとサービスごとの機能については、[ホスティングサービスの対応表](../forge-support-matrix/)をご覧ください。

## 概要

Exploreを開くと**Overview**が表示され、このリポジトリの承認済みのすべてのリモートから、開いているプルリクエスト、issue、実行が集まります。サイドバーには、**Overview**に続いて**Pull requests**、**Issues**、**Actions**が件数とともに並びます。GitLabでは**Merge requests**、**Pipelines**と表示されます。

- サイドバーの**Remotes**で、すべての一覧を**All remotes**から1つのリモートに絞り込めます。
- **Saved groups**には、**Opened by me**や**Review requested**など、よく使うフィルターを保存できます。グループは、このリポジトリとアカウント用にこのデバイスに保存されます。
- 見出しの**New**から、プルリクエストやissueを作成できます。

行を選ぶと、**Details**パネルにプレビューが表示されます。**Open**を選ぶか`Enter`を押すと、全体のページが開きます。「戻る」と「進む」では、Explore、Review、Historyを通して、開いた一覧、検索、ページの間を移動します。

### 一覧の検索と絞り込み

**Search**または`/`で、一覧に読み込まれた行を絞り込みます。コマンドパレットの**Search forge**でも同じフィールドに移動します。保存したグループには検索文字列を含めることができ、対応しているサービスでは、サービス側で検索されます。

プルリクエストの一覧の見出しには表示メニューがあり、**Open**、**Yours**、**Review requested**、**Drafts**、**Merged**、**Closed**を選べます。**Filters**ボタンでは、読み込まれた行を**Author**、**Label**、**Milestone**、**Reviews**、**Assignee**で絞り込めます。**Clear filters**で解除します。フィルターは、サービスの一覧にその情報が含まれる場合にだけ表示されます。

列の見出しをクリックすると、読み込まれた行を並べ替えられます。列の端をドラッグすると幅を変えられ、端をダブルクリックすると元に戻ります。**Status**列は、合格したチェックの数と総数で始まります。末尾の`+`は、まだ結果が届いている途中であることを示します。

## プルリクエスト

プルリクエストのページには、**Overview**、**Commits**、**Checks**のタブがあります。変更されたファイルを読むには**Review**を選びます。プルリクエストが[Review](../review/)で開きます。

使える操作は、ホスティングサービス、権限、プルリクエストの状態によって異なります。

- コメント、承認、変更の依頼。
- ホスティングサービス上でのmerge。必須のチェックとbranchのルールは、サービス側で引き続き適用されます。
- **Mark pull request ready**または**Convert pull request to draft**、**Close pull request**または**Reopen pull request**、タイトルと説明の**Edit**。
- 検索できる一覧からの、ラベルの割り当て、担当者の編集、レビューの依頼。
- 現在のリビジョンのプルリクエストの**Check out**。先にローカルの変更をcommitまたはstashしてください。
- **Open on GitHub**（またはお使いのサービスの名前）でブラウザーに表示。

GitHubでは、チームにレビューを依頼できます。トークンでチームを読み取れる場合は、**Load teams**でチームの一覧が表示されます。読み取れない場合は、レビュー担当者のフィールドに`@organization/team`と入力します。

### プルリクエストの作成

**New** → **Create a pull request**でフォームが開きます。GitLabでは**Create a merge request**と表示されます。

1. **From**と**Into**でbranchを選びます。変更されたファイルがフォームの下に表示され、ファイルを選ぶと**Details**に差分が表示されます。
2. branchまたは最新のcommitがまだサービス上にない場合は、フォームで**Push branch**または**Push commits**を選びます。
3. タイトルと説明を入力します。説明には、**Write**タブと**Preview**タブ、書式ボタン、リポジトリの**Templates**があります。
4. **Open draft pull request**または**Open pull request**を選びます。ボタンの横のメニューで、**Draft**と**Ready for review**を切り替えます。サービスが下書きに対応している場合は、下書きが既定です。

AIをオンにしている場合は、1回のリクエストでタイトルと説明の下書きが作成されます。入力されるのは、空のフィールドだけです。作成途中のプルリクエストは、開くか破棄するまで、サイドバーの**Draft**に残ります。

### mergeの後

mergeした後、サービスがmergeを確認するまでダイアログは開いたままになります。mergeが待機中の場合は、**Check again**で、もう一度mergeすることなく結果を確認できます。

続いて**Clean up leftovers?**に、プルリクエストが残したものがチェックボックス付きで表示されます。

- ローカルbranch。そのbranchがcheckoutされている場合は、先にベースbranchへ切り替えるオプションがあります。
- リモートbranch。
- リンクされたworktree。worktreeを削除すると、無視されているファイルも含めてフォルダーが削除されます。

**Delete leftovers**を選ぶか、すべて残す場合は**Done**を選びます。削除した数、または削除できなかったものが通知されます。

GitHubでは、merge済みのプルリクエストに**Delete branch**も表示されます。確認の後、サービス上のプルリクエストのbranchが削除され、ローカルbranchは残ります。トークンには**Contents: Read and write**が必要です。

## issue

GitHub、GitLab、Gitea、Forgejoでは、**Issues**セクションにリポジトリのissueが表示されます。issueを開くと、コメントの閲覧と追加、編集、ラベルと担当者の変更、クローズと再オープンができます。**Create issue**で新しいissueを作成します。

## 操作

**Actions**には実行の一覧が、**Workflows**にはお使いのサービスで使えるワークフローが表示されます。表示メニューでは、**All runs**、**In progress**、**Failed**、**Passed**、**Workflows**を選べます。実行を開くと、接続が対応しているジョブ、ログ、成果物が表示されます。実行が続いている間、Exploreは完了するまで追跡し、表示を更新します。

完了したジョブは、最初に失敗またはキャンセルされたステップで開き、ほかのステップは選んだときに読み込まれます。**Full log**には、ジョブ全体のログが表示されます。3.23より前のGitHub Enterprise Serverでは、代わりにジョブ全体のログが読み込まれます。

ホスティングサービスによっては、実行に対して**Re-run**、**Re-run failed jobs**、**Re-run job**、**Cancel run**を使え、承認待ちの実行には**Approve workflow**を使えます。

### ワークフローの実行の開始

1. **Workflows**でワークフローを選び、**Run workflow**を選びます。
2. 実行するbranchまたはtagを選び、ワークフローの入力値を設定します。フォームは、サービス上のそのrefにあるワークフローファイルから入力項目を読み取ります。サービスが実行するのはそのファイルだからです。
3. 確認します。実行は取り消せないため、GitComet Proは実行のたびに確認を求め、自動で再試行することはありません。

新しい実行をGitCometが特定できる場合、Exploreはその実行を選択して追跡します。実行フォームは、GitHub、GitLab、Gitea 1.25以降、Forgejo 15以降、Bitbucket Cloud、およびAzure DevOpsのYAMLパイプラインで使えます。Bitbucket Data Centerでは、外部のCIサービスでビルドを開始してください。

ワークフローファイルがほかの場所から取り込む設定は読み取られず、その旨がフォームに表示されます。

## Exploreでできることはトークンによって決まる

Exploreが、ホスティングサービスのアカウントと認証情報で許可された範囲を超える操作を行うことはありません。操作が失敗する、または表示されない場合は、[ホスティングサービスとの接続](../forge-connections/#forge-setup)に記載されている、お使いのサービスの権限を確認してください。
