---
title: "rebase"
description: "git rebaseがcommitを新しいベースの上に書き換える仕組みと、注意して使う場面を説明します。"
section: Getting Started
sectionTitle: "最初の一歩"
sectionOrder: 3
order: 17
origin: ai
---

rebase（リベース）は、branchのcommitを別のベースcommitの上に再適用して、branchを書き換えます。

つまりGitは、ある作業の流れのcommitを取り出し、履歴の別の場所に新しいcommitとして適用し直します。

## rebaseで何が変わるか

機能のbranchが古いcommitから始まり、その後`main`が新しい作業で進んだとします。

機能のbranchを新しい`main`にrebaseすると、Gitは機能のcommitをその新しいベースの上に再適用します。多くの場合branchは一直線に近くなり、機能の作業が最初から新しい地点で始まったように見えます。

履歴は読みやすくなりますが、rebaseしたcommitは新しいcommitであり、以前とまったく同じものではありません。

## mergeとrebase

[merge](../merge/)もrebaseも開発の流れを結合する方法ですが、やり方が異なります。

**[merge](../merge/)**は既存のbranchの履歴を残し、多くの場合merge commitで合流させます。

**rebase**は一方のbranchを書き換え、そのcommitを別のベースの上に再適用します。

実際には次のようになります。

- mergeは元のbranchの構造を保ちます。
- rebaseは、よりすっきりした直線的な履歴を作ります。
- rebaseは置き換えのcommitを作成するため、commitのIDが変わります。

どちらかがどの場面でも正しいわけではありません。チームはワークフローと好みに合わせて選びます。

## rebaseが履歴を書き換える理由

rebaseについて最も大切な注意点です。

Gitはcommitを新しいcommitとして再適用するため、rebaseしたbranchのcommit履歴は以前とまったく同じではなくなります。ファイルの内容が最終的に同じでも、commitハッシュは変わります。

そのため、rebaseは履歴を書き換えると言われます。

## rebaseをよく使う場面

rebaseは、よく次の目的で使います。

- 機能のbranchを最新の`main`の上に移す。
- 共有する前にローカルの履歴を整える。
- branchの履歴に不要なmerge commitを残さない。

自分のリポジトリにしかないローカルのcommitをrebaseするのは、通常は簡単です。他の人がすでに使っているcommitをrebaseするには、より注意が必要です。

## 共有の履歴には注意してください

目安として、公開していないローカルの作業をrebaseする方が、すでにpushされて共同作業者が使っているcommitをrebaseするよりずっと安全です。

共有の履歴を書き換えると、他の人が使っているbranchの履歴が、突然自分のものと合わなくなることがあります。

push済みの作業を絶対にrebaseできないわけではありませんが、その前に影響を理解しておいてください。

## GitCometでの対話的なrebase

1. 編集したいbranchをcheckoutし、未完成の作業をcommitまたはstashします。
2. 履歴で、書き換えたいcommitの**1つ前**のcommitを右クリックし、**Rebase**を開いて**Interactive rebase …**を選びます。選んだベース自体は含まれません。最新のcommitだけを編集するには、その親から始めます。
3. commitをドラッグして並べ替え、項目ごとに操作を選びます。
4. 結果の順序とメッセージを確認し、**Start Rebase**を選びます。

| 操作 | 結果 |
| --- | --- |
| Pick | commitを再適用します。 |
| Reword | commitメッセージを編集して再適用します。 |
| Squash | 前のcommitとまとめ、メッセージもまとめます。 |
| Fixup | 前のcommitとまとめ、このcommitのメッセージは破棄します。 |
| Drop | 書き換えた履歴に含めません。 |

**Auto Squash**はcommitを件名でまとめます。対応するcommitを探すときは、`fixup!`、`squash!`、`amend!`の接頭辞を認識します。rebaseを始める前に、まとめた結果を確認してください。GitCometでは、履歴で連続して選択した対象のcommitに**Squash … commits**も使え、結果のメッセージをプレビューできます。

rebaseがconflictで止まった場合は、[影響を受けたファイルを解決してstage](/diff-and-merge-tools/#interactive-conflict-resolution)してから、rebaseを続けます。操作の前の状態に戻すには、rebaseの中止の操作を使います。

commitの一覧を編集せずにbranchを別のベースに移すには、コマンドパレットの**Rebase Onto**か、対象のbranchまたはcommitのrebaseの操作を使います。
