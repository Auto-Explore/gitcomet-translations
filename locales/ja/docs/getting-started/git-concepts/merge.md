---
title: "merge"
description: "Gitのmergeがbranchをどう結合するか、いつfast-forwardになるか、conflictがどのように起こるかを説明します。"
section: Getting Started
sectionTitle: "最初の一歩"
sectionOrder: 3
order: 15
origin: ai
---

merge（マージ）は、ある開発の流れの変更を別の流れに結合します。通常は、ある[branch](../branch/)のcommitを現在のbranchに取り込みます。

mergeすると、Gitは既存のcommitと履歴を残したまま、2つの作業の流れがそこで合流したことを記録します。これが、commitを別の場所で再適用して書き換える[rebase](../rebase/)との大きな違いの1つです。

## mergeの働き

`main`と`feature/login`が、それぞれ別に進んだとします。

`feature/login`を`main`にmergeすると、Gitはこの2つの作業の流れを結合し、`main`に両方の変更が含まれるようにします。

簡単に言うと、次のとおりです。

- 更新したいbranchにいる状態で行います。
- もう一方のbranchをmergeします。
- Gitは一方の履歴をもう一方で置き換えるのではなく、両方を結合します。

```text
A --- B --- C  main
       \
        D --- E  feature/login
```

`feature/login`を`main`にmergeした後の履歴は、次のようになります。

```text
A --- B --- C ------- F  main
       \             /
        D --------- E  feature/login
```

ここでは`F`がmerge commitです。2つの[履歴](../history-and-head/)の流れをつなげています。

## fast-forwardとmerge commit

すべてのmergeがmerge commitを作成するわけではありません。

もう一方のbranchが分かれてから現在のbranchが動いていなければ、Gitはfast-forwardのmergeを行えることがあります。この場合、Gitはbranch名を新しい[commit](../commit/)まで進めるだけで済みます。

両方のbranchに新しいcommitがある場合、Gitは通常、代わりにmerge commitを作成します。このcommitには2つの親があり、履歴が合流した地点を示します。

## mergeが役立つ理由

mergeは、よく次の目的で使います。

- 完成した機能のbranchを`main`に取り込む。
- 不具合修正のbranchをリリース用のbranchに戻す。
- 既存のcommitを書き換えずに、別のbranchの作業を統合する。

共有の作業でmergeが無難な選択になりやすい理由の1つです。元のbranchの構造がそのまま見えるからです。

## mergeでconflictが起きることがあります

2つの流れが同じコードを両立しない形で変更していると、Gitは止まり、[mergeのconflict](../merge-conflicts/)の解決を求めることがあります。

mergeのconflictは、リポジトリが壊れたという意味ではありません。最終的なファイルの内容を決めるのに、Gitが助けを必要としているという意味です。

## mergeの中止と取り消し

mergeの途中では、GitCometはリポジトリの操作バーの**MERGING**の横に、赤い**Abort merge**ボタンを表示します。確認すると、mergeをキャンセルし、conflictの解決作業を破棄します。

fast-forwardを含め、mergeが完了した後は、履歴のresetの操作で現在のbranchを以前のcommitに戻すか、そのcommitから新しいbranchを作成して元のbranchを残します。手順、resetのモード、push済みのmergeの扱いについては、[mergeの中止と取り消し](/getting-started/undoing-a-merge/)をご覧ください。

## mergeとrebase

mergeも[rebase](../rebase/)も別々のbranchの作業を結合しますが、方法が異なります。

- mergeは既存のbranchの構造を保ち、merge commitを作成することがあります。
- rebaseはcommitを新しいベースの上に書き換え、そのIDを変えます。

どちらかが常に優れているわけではありません。チームはワークフローに合わせて選びますが、すでに複数の人が既存の履歴に依存している場合は、mergeの方が分かりやすいことがよくあります。
