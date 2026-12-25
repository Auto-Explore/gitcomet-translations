---
title: "cherry-pick"
description: "git cherry-pickを使って、特定のcommitを別のbranchにコピーする場面を説明します。"
section: Getting Started
sectionTitle: "最初の一歩"
sectionOrder: 3
order: 18
origin: ai
---

cherry-pick（チェリーピック）は、既存の[commit](../commit/)の変更を、新しいcommitとして別のbranchに適用します。

変更があった元の[branch](../branch/)全体をmergeせずに、特定の変更だけをコピーする方法です。

## cherry-pickが役立つ場面

cherry-pickは、ある1つのcommitだけが必要で、その背後にある開発の流れ全体は必要ないときに役立ちます。

たとえば、次のような場合に使います。

- あるbranchの不具合の修正を、別のbranchにも適用する必要がある。
- 小さく独立した変更をリリース用のbranchにコピーしたい。
- チームメイトのcommitの1つが必要だが、そのbranchの残りはまだmergeできる状態ではない。

## cherry-pickとmergeの違い

[merge](../merge/)は、branch全体の履歴を結合します。

cherry-pickの範囲はもっと狭く、特定のcommitが加えた変更を取り出し、現在のbranchにもう一度適用します。

つまり、

- mergeはbranchを単位とします。
- cherry-pickはcommitを単位とします。

必要なcommitが1つか2つだけなら、branch全体をmergeするよりcherry-pickの方が簡単なことがあります。

## cherry-pickは新しいcommitを作成します

cherry-pickは既存のcommitをもとにしますが、現在のbranchにできるのは、独自のIDを持つ新しいcommitです。

これは重要な点です。元のcommitとcherry-pickでできたcommitは、履歴の上では同じ項目ではありません。論理的には同じ変更を表していても、Gitの履歴では別々のcommitです。

## conflictの可能性

元のcommitを作成したときの状況から対象のbranchが大きく変わっていると、cherry-pickでconflictが起きることがあります。

たとえば、次のような場合、Gitはうまく適用できないことがあります。

- 同じ行がすでに別の形で編集されている。
- 周囲のコードがもう一致しない。
- そのcommitが前提とする以前の変更が、対象のbranchに含まれていない。

その場合は、mergeやrebaseのときとほぼ同じ方法でconflictを解決します。

## 使うときの注意

cherry-pickは強力ですが、不用意に使うと、履歴が重複したり重なったりすることがあります。

同じ変更が後で元のbranchからもmergeされると、似た作業を表す別々のcommitがリポジトリに2つ残ることがあります。必ずしも間違いではありませんが、cherry-pickとmergeのどちらを使うか決めるときに覚えておいてください。
