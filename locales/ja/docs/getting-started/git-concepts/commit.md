---
title: "commit"
description: "Gitのcommitに何が含まれるか、staging areaとどう関係するか、いつ共有されるかを説明します。"
section: Getting Started
sectionTitle: "最初の一歩"
sectionOrder: 3
order: 10
origin: ai
---

commit（コミット）は、リポジトリでstageした変更の保存済みスナップショットで、その変更を説明するメッセージが付きます。

commitはGitの[履歴](../history-and-head/)の基本となる要素です。それぞれのcommitが、プロジェクトの履歴に新しい地点を記録します。

## commitに含まれるもの

commitには通常、次のものが含まれます。

- Gitがその時点でリポジトリのために保存するスナップショット。
- 作成者が書いたcommitメッセージ。
- 作成者、日時、親commitなどのメタデータ。
- commitハッシュと呼ばれる一意の識別子。

commitは「変更された行」と考えられがちですが、Gitはstageした内容から作った、プロジェクトの保存済みの状態としても扱います。

## commitはstaging areaから作られます

Gitは、[worktree](../worktree/)のすべての変更からではなく、[staging area](../staging-area/)に現在ある内容からcommitを作成します。

つまり、

- stageした変更はcommitに入ります。
- stageしていない変更は入りません。
- 準備のできた部分だけをcommitし、他の編集は手元のworktreeに残しておけます。

だからこそ、commitする前にstageした状態を確認することが大切です。

## commitメッセージが大切な理由

良いcommitメッセージは、変更の理由を他の人や将来の自分が理解する助けになります。

長く書く必要はありませんが、履歴を読む人が何があったかを追えるように、commitの目的をはっきり書いてください。

良いcommitメッセージがあると、次のことが簡単になります。

- 後でプロジェクトの履歴を振り返る。
- 動作がいつ、なぜ変わったかを理解する。
- 何かを追加または修正したcommitを見つける。

## ローカルのcommitとpush済みのcommit

Gitの大切な考え方の1つは、commitの作成と共有は同じではないということです。

commitを作成すると、まず自分の**ローカルリポジトリ**にだけ保存されます。

共有のリモートリポジトリに[push](../fetch-pull-and-push/)して初めて、共同作業者に見えるようになります。

分かれていることで、次のことができます。

- 作業を仕上げながら、ローカルでcommitする。
- 共有する前に、ローカルの履歴を確認したり整理したりする。
- ネットワークに接続せずに作業し、後でpushする。

## commitの履歴

それぞれのcommitは、それより前の1つ以上のcommitを指しています。Gitはこうしてプロジェクトの履歴を組み立てます。

commitを追加すると、現在のbranchは最新のcommitまで進みます。commit、[履歴](../history-and-head/)、[branch](../branch/)が密接に結び付いているのはこのためです。
