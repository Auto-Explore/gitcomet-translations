---
title: "はじめに"
navTitle: "はじめに"
description: "GitCometをインストールし、リポジトリの閲覧、細かい単位でのstage、履歴の操作、差分・mergeツール、ショートカット、テーマ、トラブルシューティングについて学びます。"
section: Introduction
sectionTitle: "はじめに"
sectionOrder: 1
order: 1
origin: ai
---

GitCometは、Linux、macOS、Windows向けのオープンソースのデスクトップGitクライアントです。リポジトリの履歴の閲覧、変更の確認とstage、commitの作成、branchの管理、conflictの解決に使えます。

デスクトップでの作業はローカルで行われ、GitCometのアカウントは必要ありません。fetch、pull、pushは、設定したGitのリモートに接続します。オープンソース版は個人利用でも商用利用でも無料です。

## ここから始める

- [**インストール**](/installation/)：パッケージまたはソースからのセットアップ
- [**最初の一歩**](/getting-started/)：リポジトリを開く、最初のcommit、Gitの基本、認証
- [**変更の確認**](/getting-started/reviewing-changes/)：行単位・hunk単位のstage、比較、ファイルエディター、blame
- [**差分・mergeツール**](/diff-and-merge-tools/)：GitCometを`git difftool`や`git mergetool`として使う
- [**キーボードショートカット**](/keyboard-shortcuts/)：アプリ、テキスト入力、差分の移動のショートカット
- [**テーマ**](/themes/)：組み込みテーマ、テーマの切り替え、カスタムテーマのJSONバンドル
- [**トラブルシューティング**](/troubleshooting/)：問題の診断

GitCometが初めてなら、まず[インストール](/installation/)を読み、続けて[最初の一歩](/getting-started/)に進んでください。

## 日々のワークフロー

- 差分をインラインまたは左右に並べて確認できます。行単位でも、[Difftastic](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic)による構文を考慮した表示でも、1ファイルずつでも、[すべてのファイルを1つの表示](/getting-started/reviewing-changes/#scroll-through-all-files)でも確認できます。
- ファイル全体、hunk、または行単位でstageします。
- commit、branch、tagを互いに、または作業ツリーと比較します。
- [対話的なrebase](/getting-started/git-concepts/rebase/#interactive-rebase-in-gitcomet)、squash、cherry-pickでローカルの履歴を整理します。
- [リンクされたworktree](/getting-started/git-concepts/worktree/#linked-worktrees)、[submodule](/getting-started/git-concepts/submodules/)、[stash](/getting-started/git-concepts/stash/)を使います。選んだファイル、hunk、行だけのstashもできます。
- checkoutせずに[branchを更新・push](/getting-started/git-concepts/branch/#update-or-push-a-branch-without-checking-it-out)し、[Git Flow](/getting-started/git-concepts/branch/#git-flow)のコマンドを実行します。
- [対話的なmergeツール](/diff-and-merge-tools/#interactive-conflict-resolution)でconflictを解決するか、GitCometをコマンドラインのdifftoolとmergetoolとして登録します。
- macOSでは`Cmd+P`、WindowsとLinuxでは`Ctrl+P`でコマンドパレットを開き、操作を探せます。

## エディションとリリース

このガイドは、オープンソース版デスクトップアプリ**GitComet 0.4.0**を対象としています。ワークスペース、worktreeのタブグループ、ファイル管理、Difftasticの差分、Git Flow、Git LFS、git-annex、画像とMermaidのプレビューを含みます。有料版のGitComet Proでは、ホスティングサービスとの接続、プルリクエストのレビュー、AIによる支援、シングルサインオンが加わります。設定と使い方は[GitComet Proのガイド](/pro/)をご覧ください。プランと価格は[GitComet Proのページ](https://gitcomet.dev/pro/)、エディションの比較は[エディションのページ](https://gitcomet.dev/#editions)にあります。

GitCometは素早く開発が進んでいます。ここで説明している操作が見当たらない場合は、アプリのバージョンを[変更履歴](https://gitcomet.dev/changelog/)や[公開済みのリリース](https://github.com/Auto-Explore/GitComet/releases)と照らし合わせてください。

## その他の情報

- [機能の要望やバグを報告する](https://github.com/Auto-Explore/GitComet/issues)
- [Discordに参加する](https://discord.gg/2ufDGP8RnA)
- [GitCometでできること](https://gitcomet.dev/features/)：すべての機能の一覧。
- [変更履歴](https://gitcomet.dev/changelog/)：すべてのリリース（新しい順）。
