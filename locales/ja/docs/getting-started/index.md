---
title: "最初の一歩"
description: "GitCometでリポジトリを開く・cloneする、変更を確認する、最初のcommitのためにstageする、remoteと同期する方法を説明します。Git、ユーザー情報、ワークスペースを設定します。"
section: Getting Started
sectionTitle: "最初の一歩"
sectionOrder: 3
order: 1
origin: ai
---

[GitCometをインストール](/installation/)したら、リポジトリを開いて、確認、stage、commitの流れを一通り試してみましょう。

## Gitとユーザー情報を確認する

GitCometにはGit 2.53以降が必要です。macOSでは`Cmd+,`、WindowsとLinuxでは`Ctrl+,`でGlobal Settingsを開き、**Executables**を選ぶと、検出されたバージョンとパスを確認できます。使いたいGitがアプリの`PATH`にない場合は、カスタムの実行ファイルを選んでください。

Gitは、設定された名前とメールアドレスをcommitに使います。まだ設定していない場合は、リポジトリ内で次のコマンドを実行し、そのリポジトリ用に設定してください。

```bash
git config user.name "Your Name"
git config user.email "you@example.com"
```

すべてのリポジトリで同じユーザー情報を既定にしたい場合は、代わりに`git config --global`を使います。

## リポジトリを開く・cloneする

- **既存のリポジトリを開く:** `Cmd+O`または`Ctrl+O`を押して、フォルダーを選びます。リポジトリのフォルダーをGitCometにドラッグすることもできます。
- **リモートのリポジトリをcloneする:** **Clone repository**を選び、remoteのURLと保存先を入力します。cloneのダイアログには進行状況が表示され、途中でキャンセルできます。
- **新しいリポジトリを始める:** **Initialize repository**を選ぶか、[init](/getting-started/git-concepts/init/)の手順に従ってからGitCometでフォルダーを開きます。

**Open repository**、**Clone repository**、**Initialize repository**は、アプリメニューと、リポジトリのタブの後ろにある**+**メニューにあります。コマンドパレット（`Cmd+P`または`Ctrl+P`）からも使えます。

ターミナルで`gitcomet`コマンドが使える場合は、リポジトリを直接開けます。

```bash
gitcomet /path/to/repo
```

LinuxとmacOSでは、GitCometのウィンドウが開くとコマンドが終了し、ターミナルを閉じてもアプリは動き続けます。ログ出力を見たい場合や、ウィンドウが閉じるまでスクリプトを待たせたい場合など、GitCometをターミナルにつないだままにするには、`--foreground`を付けるか、`GITCOMET_FOREGROUND=1`を設定します。

```bash
gitcomet --foreground /path/to/repo
```

`git difftool`と`git mergetool`のセッションは、常にツールのウィンドウが閉じるまで待ちます。

GitCometは、リポジトリをタブで開きます。`Cmd+Shift+O`または`Ctrl+Shift+O`で、開いているリポジトリと最近閉じたリポジトリを探せます。一覧には直近の150件が残ります。

## ワークスペースとウィンドウ

ワークスペースは、ウィンドウ内のリポジトリをまとめたものです。`Cmd+N`または`Ctrl+N`で新しいウィンドウを開き、そこでリポジトリを開きます。Global Settings → **Workspaces**では、保存したワークスペースと、その名前、色、テーマの上書きを管理できます。

ワークスペースは、その中でリポジトリを開くと保存されます。名前、タイトルバーの色、テーマのいずれかを設定すると、最後のリポジトリを閉じた後も残ります。

`Cmd+Shift+R`または`Ctrl+Shift+R`で、保存したワークスペースを開きます。空のウィンドウではその場で開き、それ以外ではGitCometがワークスペース専用のウィンドウに切り替えるか、新しく開きます。タブを整理するには、リポジトリのタブを右クリックして**Move**を開き、**Move to new window**または名前の付いたワークスペースを選びます。

同じリポジトリの開いているworktreeは、ウィンドウごとに1つの[タブグループ](/getting-started/git-concepts/worktree/#worktree-tab-groups)にまとまります。

ワークスペースは、GitCometでプロジェクトをまとめるためのものです。[リンクされたworktree](/getting-started/git-concepts/worktree/#linked-worktrees)は、別にcheckoutされたGitの作業場所です。worktreeも、ほかのリポジトリと同じようにワークスペースのタブで開けます。

## リポジトリに名前を付ける

GitCometは、リポジトリをフォルダー名で表示します。別の名前で表示するには、アプリメニューで**Repository Settings**を選ぶか、リポジトリのタブを右クリックして**Repository Settings**を選びます。**Repository name**を入力し、**Save**を選びます。欄を空にして保存すると、フォルダー名に戻ります。

この名前は、Home、リポジトリの選択画面、タブグループの見出しに表示され、同じcloneのすべてのワークスペースとリンクされたworktreeで共有されます。GitCometは名前をお使いのコンピューターに保存します。フォルダー、Gitの設定、remoteは変わりません。[リポジトリ設定のガイド](https://github.com/Auto-Explore/GitComet/blob/main/docs/repository-settings.md)をご覧ください。

## 画面の見方

| 場所 | 用途 |
| --- | --- |
| リポジトリのタブ | 別のアプリを開かずに、プロジェクトを切り替えます。 |
| サイドバー | branch、remote、tag、worktree、submodule、stash、ファイルを閲覧したり、1つのファイルの履歴を追ったりします。 |
| History | commitを選んで、メッセージと変更されたファイルを確認します。 |
| 作業中のファイルとstage済みのファイル | 現在の編集を確認し、次のcommitに入れるものを選びます。 |
| 差分パネル | 変更を読む、選んだ部分をstageする、ファイルを編集する、conflictを解決する。 |
| ターミナル | グラフィカルな操作と並行して、リポジトリでシェルコマンドを実行します。 |
| ドキュメント | 最近使ったファイルや単独のファイルを開きます。リポジトリの外のファイルも開けます。 |

サイドバーの**Tags**でtagを選ぶと、そのcommitがHistoryに表示されます。tagを右クリックして**Focus**を選ぶと、[そのtagからたどれる履歴だけを表示](/getting-started/git-concepts/history-and-head/#filter-and-inspect-history)できます。

サイドバーの行をクリックすると、その下に詳細と操作が開きます。カーソルを重ねると現れる**⋮**ボタンからメニューを開くこともできます。各セクションの見出しのメニューには、**Add worktree**、**Add branch**、**Add remote**、**Stash changes**など、項目を追加する操作があります。Global Settings → **Sidebar**では、各セクションの表示・非表示と順序を設定できます。**Reset order**で既定の順序に戻ります。

**Back**と**Forward**は、リポジトリのタブ、表示、開いたcommitをまたいで、ウィンドウごとに1つの時系列をたどります。どちらかのボタンを長押しまたは右クリックすると、戻れる場所の一覧が表示されます。

コマンドパレットからは、**Create Branch**、**Fetch All**、**Reload Repository**、**Open Global Settings**などの操作も実行できます。ファイル、commit、branchのコンテキストメニューには、選んだ項目に対する操作が表示されます。

## 最初のcommitを作る

1. 普段のエディターでファイルを編集するか、GitCometで作業ツリーのファイルを開き、macOSでは`Option+E`、WindowsとLinuxでは`Alt+E`を押して内蔵エディターに入ります。エディターを開いている間は、`Cmd+S`または`Ctrl+S`で保存します。
2. 変更されたファイルを作業中の一覧から選び、差分を確認します。
3. ファイルをstageするか、差分の余白を使って、まとまりのあるhunkや行だけをstageします。作業ツリーの差分では、`Space`で現在のファイルをstageまたはunstageし、隣のファイルに進みます。
4. stage済みの差分を確認します。これがGitのcommitに入る内容です。その後のstageしていない編集は、commitには入りません。
5. **Summary**を入力し、必要なら**Description**も入力します。**Commit**を選ぶか、すぐに公開する場合は**Commit & Push**を選びます。メッセージの入力欄にフォーカスがあるとき、ボタンが有効なら、`Cmd+Enter`または`Ctrl+Enter`で**Commit**、`Cmd+Shift+Enter`または`Ctrl+Shift+Enter`で**Commit & Push**を実行できます。pre-commitフックに拒否されたなどの理由でcommitに失敗しても、GitCometはメッセージを残すので、問題を直してもう一度commitできます。

### commitメッセージを書く

commitの入力欄は、**Summary**と**Description**の2つです。Summaryで`Tab`または`Enter`を押すとDescriptionに移り、Descriptionで`Shift+Tab`を押すと戻ります。複数行をSummaryに貼り付けると、1行目がSummaryに、残りがDescriptionの先頭に入ります。

入力欄の下には、**Ln 1, Col 12**のようにカーソルの位置が表示されます。Summaryは警告の列（既定は50）を超えると色が付き、Descriptionは1行の上限（既定は72）を超えると色が付きます。Descriptionに入力した文字は上限で折り返され、貼り付けた文字はそのまま残ります。Global Settings → **Change tracking**で、両方の列数と**Wrap commit descriptions as you type**を設定できます。

メッセージの下の**Author**には、Gitがcommitに記録する名前とメールアドレスが表示されます。**Set user.name and user.email to commit**と表示された場合は、commitに使うユーザー情報がGitにありません。[Gitとユーザー情報を確認する](#check-git-and-your-identity)をご覧ください。

### amendとフックのスキップ

commitメッセージの下にある2つのチェックボックスで、ボタンの動作が変わります。

- **Amend previous commit**は、直前のcommitを、stage済みの変更と新しいメッセージで置き換えます。両方の欄に直前のcommitのメッセージが入り、amendをオフにすると、それまでに入力していた内容が戻ります。ボタンは**Amend**と**Amend & Push**に変わります。すでにremoteにあるcommitをamendした場合は、リース付きの強制pushを明示的に行う必要があります。
- **Skip hooks**は、`git commit --no-verify`と同じく、リポジトリの`pre-commit`フックと`commit-msg`フックを実行せずにcommitします。`prepare-commit-msg`や`post-commit`など、ほかのフックは実行されます。このとき**Commit & Push**は`pre-push`フックもスキップします。ボタンには、**Commit without Hooks**や**Amend & Push without Hooks**のように選択が表示されます。

**Skip hooks**は、オフにするまで、同じウィンドウでのその後のcommitにも有効です。保存されることはないため、新しいウィンドウでは常にフックが実行されます。ツールバーの**Push**は、常にフックを実行します。

Git LFSは、`pre-push`フックでファイルの内容をアップロードします。**Commit & Push**がこのフックをスキップし、公開するcommitにLFSのファイルが含まれる場合、GitCometはpushの前に自分で`git lfs push`を実行します。LFSの内容が足りない場合は、remoteが提供できないファイルを含むcommitを公開せずに、pushを中止します。

部分的なstage、比較、プレビュー、blameについては、[変更の確認](/getting-started/reviewing-changes/)をご覧ください。

## remoteと同期する

**Fetch**は、リモートの履歴をダウンロードし、取り込む前の変更を確認できるようにします。**Pull**は、リモートの変更を現在のbranchに取り込みます。GitCometでは、merge、rebase、fast-forwardの方針を選べます。**Push**は、ローカルのcommitを設定済みのremoteに公開します。

GitCometは、お使いのGitの認証設定を使います。認証情報、SSHのパスフレーズ、ホストの検証は、アプリ内で入力・確認できます。SSHのremoteについては[SSH鍵](/getting-started/ssh-keys/)、これらの操作の違いについては[fetch、pull、push](/getting-started/git-concepts/fetch-pull-and-push/)をご覧ください。

## このセクションの内容

- [変更の確認](/getting-started/reviewing-changes/)
- [Gitの基本](/getting-started/git-concepts/)
- [SSH鍵](/getting-started/ssh-keys/)
- [Gitホスティングサービス用のSSH鍵](/getting-started/ssh-keys-for-git-hosts/)
- [mergeの中止と取り消し](/getting-started/undoing-a-merge/)
