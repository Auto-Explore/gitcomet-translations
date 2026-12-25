---
title: "差分"
description: "Gitの差分に何が表示されるかを説明します。stageしていない変更、stage済みの変更から、commitやbranchの比較まで扱います。"
section: Getting Started
sectionTitle: "最初の一歩"
sectionOrder: 3
order: 9
origin: ai
---

差分（diff）は、ファイルやリポジトリの状態の2つのバージョンの間で何が変わったかを示す比較です。

ファイル全体を最初から表示するのではなく、追加、削除、変更された部分に絞って表示します。

## 差分が大切な理由

差分は、Gitで作業をレビューする主な方法の1つです。

次のような疑問に答えてくれます。

- このファイルで正確には何が変わったか。
- 変更したが、まだstageしていないものは何か。
- 次のcommitのためにすでにstageしたものは何か。
- 2つのcommitやbranchの間で何が変わったか。

差分がなければ、Gitの履歴を調べたりレビューしたりするのはずっと難しくなります。

## stageしていない差分

**stageしていない差分**は、現在の[worktree](../worktree/)とstage済みの状態を比較します。

ローカルで行い、まだ[staging area](../staging-area/)に入れていない変更が表示されます。

stageするかどうかを決める前に、現在の編集を確認したいときに使います。

## stage済みの差分

**stage済みの差分**は、stage済みの状態と、現在のbranchの最後のcommitを比較します。

今commitした場合に、次の[commit](../commit/)に入る内容が表示されます。

次のcommitの内容が意図したとおりかを確かめたいときに使います。

## commitとbranchの差分

差分は、commitしていない作業のためだけのものではありません。

Gitは次のものの違いも表示できます。

- 2つのcommitの間。
- 2つのbranchの間。
- ローカルbranchとリモートbranchの間。

そのため差分は、コードレビュー、問題の調査、時間とともに何が変わったかの把握に役立ちます。

## 差分の読み方

基本は次のとおりです。

- 追加された行は、新しい内容として表示されます。
- 削除された行は、削除された内容として表示されます。
- 近くの変更されていない行も、前後関係が分かるように表示されることがよくあります。

細かい色や書式はツールによって異なりますが、考え方は同じです。差分は、2つの状態の間で変わったところを強調します。

## GitCometで差分を使う

GitCometは差分を使って、commitや同期の前に変更を安全に確認できるようにします。

たとえば、差分で次のことができます。

- ローカルの編集をファイルごとに確認する。
- 何がstage済みかを確かめる。
- commitの内容を調べる。
- Gitがファイルを変更ありと報告する理由を理解する。

`Option+I` / `Alt+I`と`Option+S` / `Alt+S`で、インライン表示と左右に並べる表示を切り替えます。構文を理解した比較をするには、差分エンジンを[Difftastic](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic)に切り替えます。`Cmd+F` / `Ctrl+F`で検索でき、大文字と小文字の区別、単語単位、正規表現、複数行の一致にも対応しています。

差分ツールバーの**∞**ボタンは、変更されたすべてのファイルを1つのスクロール表示にまとめます。歯車メニューの**Panel position**では、差分をHistoryの横または別ウィンドウに配置できます。[差分の読み方と検索](/getting-started/reviewing-changes/#read-and-search-a-diff)をご覧ください。

リビジョンを比較するには、commit、branch、tagのいずれかを右クリックし、**Compare**を開いて比較用に印を付けます。次に、2つ目の項目の**Compare**メニューで**Compare with …**を選びます。**Compare with working tree**は、そのリビジョンを現在のファイルと比較し、ファイルが変わると更新します。

stage、ファイルの編集、Markdownと画像のプレビュー、blameについては、[変更の確認](/getting-started/reviewing-changes/)をご覧ください。
