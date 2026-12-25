---
title: "staging area"
description: "Gitのstaging areaとは何か、何のためにあるか、次のcommitに入る内容をどう決めるかを説明します。"
section: Getting Started
sectionTitle: "最初の一歩"
sectionOrder: 3
order: 8
origin: ai
---

staging area（ステージングエリア）には、次のcommitのために選んだ変更が入ります。

**index**と呼ばれることもあります。

## Gitにstaging areaがある理由

Gitは、[worktree](../worktree/)でのすべての変更を次の[commit](../commit/)に入れるよう強制しません。

代わりに、編集とcommitの間に一段階を設けています。それがstaging areaです。

これが役立つのは、次のことができるからです。

- 次のcommitに何を入れるかを確認する。
- 現在の作業の一部だけをcommitする。
- 関係のない変更を別々のcommitに分ける。
- より整理された、分かりやすい履歴を作る。

staging areaがなければ、どのcommitにも、worktreeの現在の変更をすべて一度に含めることになります。

## worktreeとstaging area

worktreeには、ディスク上の現在のローカルの編集があります。

staging areaには、Gitが次のcommitを作るときに使う変更がそのまま入ります。

つまり、ファイルは次のどの状態にもなれます。

- worktreeで変更されたが、まだstageされていない
- commitのためにstageされている
- 一部だけがstageされている

この分離は、Gitの仕組みの中心です。

## すべての変更のstageと選んだ変更のstage

変更をすべてstageしたいこともあれば、一部だけにしたいこともあります。

例えば、

- 1つの作業が終わり、すべてがひとまとまりなら、全ファイルをstageします。
- ほかのファイルが無関係なら、1つのファイルだけをstageします。
- 同じファイルで2つの別々の変更をし、commitを分けたい場合は、ファイルの一部だけをstageします。

1つのcommitに明確な変更が1つだけ入っていると、理解しやすくなります。staging areaは、そのようなcommitを作るのに役立ちます。

## commitすると何が起きるか

commitを作るとき、Gitはworktree全体ではなく、stage済みの内容を使います。

つまり、

- stage済みの変更は、新しいcommitに入ります。
- stageしていない変更は、worktreeに残ります。
- stageしていない編集を失うことなく、commitの後も作業を続けられます。

## GitCometでのstage

GitCometには、変更をstaging areaに入れたり出したりする操作があります。

次のことができます。

- ファイル全体をstageする。
- 差分の余白から、hunkや行を直接stageする。
- 次のcommitに入れたくなくなったファイルをunstageする。
- 選んだhunkや行を、worktreeの編集を残したままunstageする。
- commitの前に、stage済みの差分を確認する。

何がcommitされるか分からないときは、stage済みの状態を確認するのが最も確実です。Gitがcommitを作るときに使うのは、その内容だからです。

作業ツリーの生の差分では、`Space`で現在のファイルをstageまたはunstageし、隣のファイルに進みます。全体の流れは[変更の確認](/getting-started/reviewing-changes/#stage-only-what-belongs-in-the-commit)をご覧ください。
