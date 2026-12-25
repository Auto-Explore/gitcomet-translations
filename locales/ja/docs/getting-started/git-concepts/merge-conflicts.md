---
title: "mergeのconflict"
description: "Gitでmergeのconflictが起きる理由と、安全に解決する方法を説明します。"
section: Getting Started
sectionTitle: "最初の一歩"
sectionOrder: 3
order: 16
origin: ai
---

Gitが2組の変更を自動的に結合できないとき、mergeのconflict（コンフリクト、競合）が起きます。

mergeツールの設定と連携の詳細は、[差分・mergeツール](/diff-and-merge-tools/)をご覧ください。

## conflictが起きる理由

Gitは多くの変更を自動的にmergeできますが、すべてではありません。

conflictは通常、2つの流れがファイルの同じ部分を両立しない形で変更し、どちらの結果が正しいかをGitが安全に判断できないときに起きます。

たとえば、次のような場合によく起きます。

- 2つのbranchが同じ行を別々に編集した。
- 一方のbranchが、もう一方で変更されたファイルを削除した。
- [rebase](../rebase/)が、大きく変わったコードの上にcommitを再適用しようとした。
- [cherry-pick](../cherry-pick/)が、前後の内容がもう合わないcommitを適用した。

## conflictは普通のことです

conflictは、[リポジトリ](../repository/)が壊れたことや、誰かが間違えたことを意味しません。

通常は、2つの変更をどう合わせるかを人が決めてほしいと、Gitが求めているだけです。共同作業ではごく普通のことです。

大切なのは、慌てたり当て推量したりせず、conflictを丁寧に解決することです。

## conflictを解決するとは

conflictの解決とは、最終的なファイルをどうするかを決めることです。

次のような方法があります。

- 一方を残し、もう一方を破棄する。
- 両方の変更を組み合わせる。
- 該当する部分を書き直して、新しい最終版にする。

ファイルの内容を解決したら、その結果をstageします。これで、conflictが処理されたことがGitに伝わります。

## conflictマーカー

Gitがファイルを自動的にmergeできないとき、ファイルの中にconflictマーカーを直接書き込むことがあります。

マーカーは競合する両方のバージョンを示すので、内容を調べて最終的な形を決められます。conflictを解決してstageするまで、Gitはそのファイルを未解決として扱います。

## GitCometでのconflictの解決

GitCometは、conflictのあるファイルに対話的な解決画面を開きます。base、local、remoteの入力を並べて行をそろえ、確実性の高い自動解決を開いたときに適用し、残りの判断を編集できる結果に残します。

一般的な流れは次のとおりです。

1. conflictのあるファイルを選択し、自動で解決された部分と未解決の部分を確認します。
2. `Shift+F2`と`Shift+F3`で未解決のconflictの間を移動します。
3. すべてのconflictが解決するまで、入力を選ぶか、両方を残すか、結果を編集します。
4. **Save & stage**を選んで結果を書き込み、Gitでファイルを解決済みにします。
5. 中断していた[merge](../merge/)、[rebase](../rebase/)、[cherry-pick](../cherry-pick/)を続けます。

2-wayと3-wayの選択キー、行の手動での位置合わせ、保存とstageの違いについては、[対話的なconflictの解決](/diff-and-merge-tools/#interactive-conflict-resolution)をご覧ください。同じガイドで、コマンドラインからGitCometを`git mergetool`として使う方法も説明しています。

途中のmergeをやめるには、リポジトリの操作バーの**MERGING**の横にある**Abort merge**を選んで確認します。conflictの解決作業は失われます。詳細と、完了したmergeを元に戻す方法は、[mergeの中止と取り消し](/getting-started/undoing-a-merge/)をご覧ください。
