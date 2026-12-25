---
title: "レビューの受信箱"
navTitle: "レビュー"
description: "GitComet ProでReviewを開き、あなたを待っているプルリクエスト、始めたレビュー、レビューできるローカルのbranchとworktreeを確認します。"
section: pro-review
sectionTitle: "レビュー"
sectionOrder: 104
order: 1
reviewedVersion: "1.1.0"
origin: ai
---

Reviewは、リポジトリの操作バーでHistoryの隣にある表示です。開くとレビューの受信箱が表示され、このリポジトリでレビューできるものがすべて並びます。

## 受信箱に表示されるもの

サイドバーの**Inbox**グループで一覧を絞り込みます。

- **Your turn**：あなたのレビューが求められているプルリクエスト、新しいcommitが加わった自分のレビュー、チェックの失敗や変更の依頼などで対応が必要な自分のプルリクエスト。
- **In progress**：始めたレビュー、自分の下書きのプルリクエスト、ローカルの作業。ローカルの作業とは、ベースbranchより進んでいる各branch、作業ツリー、リンクされた各worktreeのことです。
- **Waiting on others**：それ以外の、開いているすべてのプルリクエスト。
- **Everything**：上記のすべて。

プルリクエストは、このリポジトリの承認済みのすべてのリモートから集まります。そのため、受信箱に表示するには[ホスティングサービスとの接続](/pro/forge-connections/)と[承認済みのリポジトリ](/pro/forge-connections/approve-repositories/)が必要です。1つのリモートだけを表示するには、**All remotes**の代わりにそのリモートを選びます。

各行には、**Status**、**Checks**、**Last activity**が表示されます。読んだ後にプルリクエストやbranchが進んだレビューには、**New commits**と表示されます。`/`を押すと一覧を検索できます。

レビューするものがないとき、受信箱には**Nothing new to review**と表示されます。

## レビューを開く

行を選ぶと、詳細パネルにプレビューが表示されます。**Start review**を選ぶか、始めたレビューでは**Resume review**を選びます。`Enter`でも開けます。

## 一覧にないもののレビュー

サイドバーの**Start a review**では、次のものを選べます。

- **Working tree**：`HEAD`に対する、stage済み、未stage、未追跡の変更をレビューします。
- **A branch or range**：選んだbaseとheadを比較します。プルリクエストと同じく、headがbaseから分かれた時点からの比較になります。
- **PR by number**または`Cmd+K` / `Ctrl+K`：一覧に読み込まれていないプルリクエストを開きます。

## ホスティングサービスを使わないレビュー

branch、worktree、範囲も、プルリクエストと同じようにレビューできます。ファイルに印を付け、メモを書き、最後に判断を下します。ホスティングサービスがない場合、コメントはメモとしてデバイスに保存され、**Record decision**が、読んだ内容とともに判断を保存します。どこにも送信されません。

## 次に読むページ

- [プルリクエストのレビュー](/pro/review/review-a-pull-request/)
- [コメント、下書き、スレッド](/pro/review/comments/)
- [承認または変更の依頼](/pro/review/verdicts/)
- [チェックとmerge](/pro/review/checks-and-merging/)
