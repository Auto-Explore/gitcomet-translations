---
title: "worktree"
reviewedVersion: "0.4.0"
description: "Gitのworktreeとは何か、リポジトリの履歴やstaging areaとどう違うか、GitCometでリンクされたworktreeを別々のタブで開く方法を説明します。"
section: Getting Started
sectionTitle: "最初の一歩"
sectionOrder: 3
order: 6
origin: ai
---

worktree（ワークツリー）は、checkout（チェックアウト）した[リポジトリ](../repository/)の、現在ディスク上にあるファイル一式です。

簡単に言えば、今エディターで見て編集できるプロジェクトのバージョンです。

## worktreeに含まれるもの

worktreeには次のものが含まれます。

- すでにリポジトリに属しているファイル。
- 作成したが、まだcommitしていない新しいファイル。
- ローカルで変更または削除したファイル。

リポジトリのフォルダーを開くと、そのworktreeが見えます。ファイルへの入力、保存、名前の変更、削除といった変更は、まずworktreeで起こります。

## worktreeとリポジトリの履歴

ディスク上のファイルと、Gitに保存された履歴を分けて考えると分かりやすくなります。

リポジトリには、commit履歴とGitのデータが含まれます。worktreeは、そのリポジトリから現在checkoutしているファイルに、最後のcommit以降のローカルの編集を加えたものです。

つまり、

- worktreeには、未完成の変更を含めることができます。
- リポジトリの履歴には、保存されたcommitが含まれます。
- ファイルを変更しても、Gitの履歴がすぐに変わるわけではありません。

編集をstageしてcommitするまでは、ローカルのworktreeの変更にすぎません。

## worktreeとstaging areaの関係

worktreeと[staging area](../staging-area/)は密接に関係していますが、同じものではありません。

worktreeには、ディスク上で変更したものがすべてあります。staging areaには、次のcommitのために選んだ変更だけが入ります。

例えば、

```text
Worktree
  file-a.txt   modified
  file-b.txt   modified
  file-c.txt   modified
       |
       | stage file-b.txt
       v
Staging area
  file-b.txt   staged

Still only in worktree
  file-a.txt   unstaged
  file-c.txt   unstaged
```

この区別があるからこそ、Gitは現在の作業の一部だけでcommitを作成できます。

## worktreeがきれいであることの意味

**きれいなworktree**とは、commitしていないローカルの変更がない状態です。

これが大切なのは、worktreeがきれいな方が安全または簡単になるGitの操作があるためです。たとえば、ローカルの編集が上書きされたり別の作業に混ざったりする心配がGitになければ、branchの切り替え、rebase、変更のpullが簡単になります。

## GitCometでのworktree

GitCometでは、ファイルが変わったときに最初に目に入るのが、たいていworktreeです。

GitCometでは次のことが分かります。

- worktreeでどのファイルが変更されたか。
- どの変更がまだstageされていないか。
- どの変更がcommitのためにすでにstageされているか。
- worktreeと、stage済みの状態またはcommit済みの状態との差分。

## リンクされたworktree

Gitは、リンクされた追加のworktreeにも対応しています。同じリポジトリの履歴を共有する、別々のcheckout用ディレクトリです。それぞれに、checkoutしたbranch、ファイル、staging areaがあります。機能のbranchを開いたまま、別のフォルダーで他のbranchをレビューしたり修正したりできます。

GitCometは、サイドバーの**Worktrees**セクションにworktreeを一覧表示し、GitCometの外で追加や削除が行われると一覧を更新します。worktreeの右クリックメニューから、**Open in new tab**、ファイルマネージャーでの**Open folder location**、**Open in code editor**、**Copy worktree path**、**Remove worktree**を使えます。追加するには、**Worktrees**の見出しのメニューを開き、**Add worktree**を選びます。

**Worktrees**の見出しにある**Sort**アイコンで、一覧を既定の**Git order**、または**Last activity**、**Branch**、**Folder**の順に並べ替えられます。この設定は、すべてのリポジトリとウィンドウに適用されます。

ローカルbranchまたはリモートbranchを右クリックして**Open in new worktree**を選ぶと、そのbranchが選択された状態で作成ダイアログが開きます。すでに別の場所でcheckoutされているbranchには、代わりに**Open worktree**が表示されます。新しいworktreeは、作成後にタブで開きます。GitCometは、現在のcheckoutの隣に、その名前とbranch名を付けたフォルダーを提案します。

作成ダイアログでは、**Create new branch**が既定で有効です。既存のbranchをcheckoutするには、これをオフにします。GitCometはbranch名を確認し、分離したHEADで始まる選択には警告を表示します。リモートbranchの右クリックメニューからローカルbranchを作成すると、追跡が設定されます。開始リビジョンから新しい機能のbranchを作成しても、そのリビジョンが自動的にupstreamになることはありません。

worktreeを削除しても、ローカルbranchは既定で残ります。branchも削除したい場合だけ、削除ダイアログで**Also delete local branch**を選択してください。checkoutを削除する前に、commitしていない作業を確認してください。

commitしていない変更があるなどの理由でGitがworktreeの削除を拒否すると、**Delete worktree anyway?**という通知に強制実行のコマンドが表示され、**Delete anyway**か**Cancel**を選べます。削除の途中でウィンドウを閉じたり終了したりすると、GitCometは実行中の操作を一覧表示し、止める前に確認します。

GitCometは、リンクされたworktreeやウィンドウの間で、リポジトリの設定を共有します。履歴のモード、サイドバーのピン留めと折りたたんだセクション、非表示・無視ファイルの表示、変更されたファイルの並べ替えです。あるworktreeで設定を変えると、同じリポジトリの他の開いている表示も更新されます。branch、ファイル、staging areaは、worktreeごとに別のままです。

### worktreeのタブグループ

各ウィンドウは、1つのリポジトリの開いているworktreeを、[リポジトリ名](/getting-started/#name-a-repository)を示す見出しの下にまとめます。グループ内の各タブには、そのbranchが表示されます。開いているcheckoutが1つだけのリポジトリは、通常のタブのままです。

- 見出しをクリックするとグループを折りたたんだり展開したりでき、ドラッグするとグループ全体を移動できます。
- 見出しを右クリックするか、見出しにフォーカスがある状態で`Shift+F10`を押すと、**Rename group**と**Close group**を選べます。グループ名は、そのワークスペースだけに適用されます。
- submoduleのタブには六角形のバッジが付き、親のworktreeの隣に並びます。

グループ化しないタブの列を表示するには、Global Settings → **Appearance** → **Group worktree tabs**をオフにします。
