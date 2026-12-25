---
title: "GitComet Proのインストール"
navTitle: "GitComet Proのインストール"
description: "Linux、macOS、Windows用のGitComet Proをアカウントからダウンロードし、無料版と並べてインストールし、最新の状態に保つ方法です。"
section: pro-get-started
sectionTitle: "最初の一歩"
sectionOrder: 102
order: 2
reviewedVersion: "1.0.0"
origin: ai
---

GitComet Proは、公開のダウンロードページではなく、アカウントからダウンロードします。

## ダウンロード

1. [pro.gitcomet.dev](https://pro.gitcomet.dev/)にサインインし、**Downloads**を開きます。
2. お使いのコンピューターに合うものを選び、**Download**を選びます。
3. それぞれにSHA-256チェックサムが表示されています。検証する場合は、ダウンロードしたファイルと比べてください。

| プラットフォーム | パッケージ |
| --- | --- |
| Linux x86-64とARM64 | `.deb`、`.rpm`、`.tar.gz` |
| macOS、AppleシリコンとIntel | `.dmg`、署名済み・公証済み |
| Windows x86-64とARM64 | `.msi`、署名済み |

GitComet Proには、無料版と同じくGit 2.53以降が必要です。Gitのバージョンの確認方法と、GitCometが使うGitの実行ファイルの選び方は、[インストール](/installation/)で説明しています。

## 無料版と並べてインストール

GitComet Proは独立したアプリ`gitcomet-pro`としてインストールされ、どのプラットフォームでも専用の`gitcomet-pro`フォルダーにファイルを保存します。初回の起動時に、無料版のセッション、テーマ、リポジトリの一覧をコピーするかどうかを尋ねます。コピーするだけで移動はしないため、無料版はそのまま残り、Proをアンインストールしても影響を受けません。

## 更新

デバイスがサインインしている間、Proは1日に1回、新しいバージョンを確認します。Global Settings → **Account**には、インストール済みのバージョンと最後に確認した日時が表示されます。すぐに確認するには**Check now**を選びます。

新しいバージョンがあるときは、**Download**を選びます。パッケージは、公開されているSHA-256と照合されます。パッケージの種類ごとの更新の仕上げ方は、[更新](/gitcomet-pro/getting-started/#updates)をご覧ください。

## 次の手順

[このデバイスでの有効化](/pro/get-started/activate/)。
