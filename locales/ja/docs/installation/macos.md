---
title: "macOS"
description: "macOS 13以降に、HomebrewまたはApple Silicon・Intel用のディスクイメージでGitCometをインストールします。Gitの設定を確認し、起動時によくある問題を解決します。"
section: Installation
sectionTitle: "インストール"
sectionOrder: 2
order: 2
origin: ai
---

## Homebrew

GitCometは、Apple SiliconとIntelのMacで、macOS 13 Ventura以降に対応しています。

[Homebrew cask](https://formulae.brew.sh/cask/gitcomet)で、デスクトップアプリと`gitcomet`コマンドをインストールします。

```bash
brew install --cask gitcomet
```

このcaskには、`gitcomet setup`、`difftool`、`mergetool`で使うコマンドが含まれています。別のCLIパッケージは必要ありません。

## ディスクイメージ（.dmg）

Homebrewを使わない場合は、macOSのディスクイメージからGitCometを手動でインストールすることもできます。

1. [GitCometのリリース](https://github.com/Auto-Explore/GitComet/releases)から、`arm64`（Apple Silicon）または`x86_64`（Intel）用の`.dmg`ファイルをダウンロードします。
2. ディスクイメージを開きます。
3. GitCometを「アプリケーション」フォルダーにドラッグします。
4. 「アプリケーション」からGitCometを起動します。

アプリを「アプリケーション」にドラッグしても、シェルコマンドはインストールされません。アプリに含まれる実行ファイルを直接呼び出せます。

```bash
/Applications/GitComet.app/Contents/MacOS/gitcomet --help
```

同じパスで`setup`を実行すると、アプリを[Gitの差分・mergeツール](/diff-and-merge-tools/)として登録できます。

## macOSのトラブルシューティング

現在公開しているmacOS版は、公証済みのディスクイメージとして配布しています。アプリが壊れている、または開けないとmacOSに表示された場合は、プロセッサーに合った最新のリリースをダウンロードし直し、古いアプリと置き換えてください。問題が続く場合は、リリースのファイル名とmacOSの正確なメッセージを添えて報告してください。

GitCometがGitを見つけられない場合は、Global Settings → **Executables**を開き、検出されたバージョンとパスを確認してください。Git 2.53以降の実行ファイルを選びます。既存の開発ツールに付属するGitは古い場合があります。

Finder、Dock、または`open`からGitCometを起動すると、macOSは最小限の`PATH`しか渡しません。そこでGitCometは、ターミナルなら通常含まれるディレクトリを追加します。Homebrew（`/opt/homebrew/bin`、`/usr/local/bin`）、MacPorts（`/opt/local/bin`）、`/etc/paths`と`/etc/paths.d`の項目です。これにより、Gitは`git-lfs`、認証情報マネージャー、`gpg`などの補助ツールを見つけられます。`~/.cargo/bin`やバージョン管理ツールのディレクトリなど、シェルのプロファイルだけが追加するディレクトリのツールは、それでも見つかりません。そうした補助ツールはGitの設定で絶対パスを指定するか、ターミナルから`gitcomet`でGitCometを起動してください。

## 確認

```bash
git --version
gitcomet --help
```

ディスクイメージでインストールした場合は、上記のアプリ内の実行ファイルのパスを使います。「アプリケーション」からGitCometを起動し、リポジトリを開けば確認は完了です。
