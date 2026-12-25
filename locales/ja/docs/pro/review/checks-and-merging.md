---
title: "チェックとmerge"
navTitle: "チェックとmerge"
description: "Reviewでプルリクエストのチェックとアノテーションを確認し、GitComet ProのExploreからmerge、更新、自動merge、merge queueを使う方法です。"
section: pro-review
sectionTitle: "レビュー"
sectionOrder: 104
order: 5
reviewedVersion: "1.1.0"
origin: ai
---

Reviewには、プルリクエストのチェックに合格したかどうかが表示されます。mergeは、プルリクエストの操作がまとまっているExploreで行います。

## Reviewでのチェック

**Evidence**タブを開くか、`E`を押します。**Checks**には、各チェックが**Passed**、**Failed**、**Running**、**Waiting**のどれかで表示されます。**Annotations**には、チェックのアノテーションがファイルと行ごとにまとまっています。チェックを選ぶと、そのアノテーションだけが表示されます。

チェックは特定のリビジョンに属します。古いリビジョンを読んでいる場合、Evidenceには、チェックがサービス上の新しいリビジョンのものであることが表示されます。プルリクエストのないbranchとworktreeには、チェックがありません。

## Exploreからのmerge

操作バーからExploreを開き、**Pull requests**を選んでプルリクエストを開きます。レビューの完了後は、Reviewの**Discussion**タブにある**Open pull request page**からも移動できます。使える操作は、ホスティングサービス、リポジトリの設定、あなたの権限によって異なります。使えない操作は、ツールチップで理由を確認できます。

バージョンごとの対応状況は、[ホスティングサービスの対応表](/gitcomet-pro/forge-support-matrix/)をご覧ください。

| サービス | mergeの方法 | そのほか |
| --- | --- | --- |
| GitHub | merge、squash、rebase | 自動merge、github.comのmerge queue、mergeまたはrebaseによる更新 |
| GitLab | merge、squash | 自動merge、GitLab 17.11以降のmerge train、rebaseによる更新 |
| Azure DevOps | merge、squash、rebase | 自動完了 |
| Bitbucket Cloud | merge、squash | |
| Bitbucket Data Center | merge、squash、rebase | |
| GiteaとForgejo | merge、squash、rebase | mergeまたはrebaseによる更新 |

GitHubのリポジトリがmerge queueを使っている場合は、**Join merge queue**と**Leave merge queue**が表示されます。**Enable auto-merge**（Azure DevOpsでは**Enable auto-complete**）を選ぶと、要件が満たされた時点でプルリクエストがmergeされます。

## merge後の後片付け

mergeの後、**Clean up leftovers?**に、そのプルリクエストが残したローカルbranch、リモートbranch、リンクされたworktreeが表示されます。削除するものを選んでください。[mergeの後](/gitcomet-pro/explore/#after-a-merge)をご覧ください。

## Actionsと実行

Explore → **Actions**には、リポジトリのCIの実行が表示されます。ホスティングサービスが対応していれば、ジョブのログを読み、**Re-run**、**Re-run failed jobs**、**Cancel run**を使えます。終了したジョブは、最初に失敗したステップが開いた状態で表示され、ほかのステップは選んだときに読み込まれます。

## conflict

conflictのあるプルリクエストでは、Reviewの見出しに**Conflicts**と表示されます。**Resolve merge**は、プルリクエストのbranchを持つローカルのworktreeを選ぶか追加し、そこにbaseをmergeします。conflictは、そこでGitCometのmergeツールを使って解決できます。自分でpushするまで、何もpushされません。mergeツールは[差分・mergeツール](/diff-and-merge-tools/)で、**Resolve using AI**は[送信される内容とAIの無効化](/pro/ai/)で説明しています。
