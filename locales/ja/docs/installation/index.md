---
title: "インストール"
description: "お使いのプラットフォームでサポートされている配布方法で、macOS、Windows、LinuxにGitCometをインストールします。"
section: Installation
sectionTitle: "インストール"
sectionOrder: 2
order: 1
origin: ai
---

パッケージマネージャーでGitCometをインストールするか、OSとプロセッサーに合ったリリースをダウンロードしてください。デスクトップ版は、Linux、macOS、Windowsのx86-64とARM64で利用できます。

## 要件

- `git` 2.53以降がシステムにインストールされている必要があります。
- デスクトップアプリにはグラフィカルセッションが必要です。LinuxではWayland、X11、WSLgに対応しています。

ターミナルでGitのバージョンを確認します。

```bash
git --version
```

Global Settings → **Executables**には、GitCometが検出したバージョンと実行ファイルが表示されます。**System PATH**を選ぶか、**Custom executable**を選んで使いたいGitの実行ファイルを指定してください。デスクトップアプリとターミナルで別のGitが見つかる場合に便利です。

古いGitでは、GitCometは更新のお知らせを表示し、リポジトリのメンテナンスなど、新しいGitが必要な機能を無効にします。大きなファイル用のコマンドを使う場合は、`git-lfs`や`git-annex`を別途インストールしてください。**Executables**には、これらのツールが使えるかどうかも表示されます。macOSでFinderやDockから起動したGitCometは、HomebrewとMacPortsのディレクトリでもこれらのツールを探します。[macOSのトラブルシューティング](/installation/macos/#macos-troubleshooting)をご覧ください。

## 対応プラットフォーム

| プラットフォーム | インストール方法 |
| --- | --- |
| [macOS](/installation/macos/) | Homebrewまたはディスクイメージ。macOS 13 Ventura以降。 |
| [Windows](/installation/windows/) | Microsoft Store、署名済みのMSIインストーラー、またはポータブル版ZIP。 |
| [Linux](/installation/linux/) | apt、Fedora RPM、AUR、GURU、Nix、Homebrew、AppImage、`.deb`、またはリリースのtarball。 |

## GitHub Releases

GitHub Releasesから、最新のビルド済みバイナリやインストーラーをダウンロードすることもできます。

- [GitCometのリリース](https://github.com/Auto-Explore/GitComet/releases)

## ソースからのビルド

最新の開発版を使いたい場合、ローカルでビルドしたい場合、または上記のパッケージがお使いのプラットフォームに対応していない場合は、どの環境でもソースからビルドできます。

[Rust](https://rust-lang.org/)を、取得したソースの`Cargo.toml`が求めるバージョンでインストールし、プラットフォームのネイティブなビルドツールも用意します。

- **Linux:** Clang、mold 3.0.0、C/C++のツールチェーン、`pkg-config`、XCBとXKBの開発ライブラリ。Debian/Ubuntuでは`build-essential clang pkg-config libxcb1-dev libxkbcommon-dev libxkbcommon-x11-dev`をインストールします。ビルドの前に、[コントリビューター向けのセットアップ](https://github.com/Auto-Explore/GitComet/blob/main/CONTRIBUTING.md#getting-started)に従って、指定バージョンのmoldリンカーをインストールしてください。
- **macOS:** Xcodeと、UIレンダラーに必要なMetalの開発ツール。
- **Windows:** **Desktop development with C++**を含むVisual Studio 2022またはBuild Tools、MSVC、Windows 10/11 SDK。ランタイムの再頒布可能パッケージだけではアプリをコンパイルできません。

```bash
git clone https://github.com/Auto-Explore/GitComet.git
cd GitComet
cargo build --release -p gitcomet --features ui-gpui,gix
cargo run --release -p gitcomet --features ui-gpui,gix -- /path/to/repo
```

デスクトップ版のビルドには、上に示したUIとGitバックエンドの両方の機能が必要です。最新のセットアップは[CONTRIBUTING.md](https://github.com/Auto-Explore/GitComet/blob/main/CONTRIBUTING.md)をご覧ください。

## インストールされるファイルの場所

### GitCometの設定ディレクトリの既定のパス

GitCometは、セッション、設定、ユーザーのテーマを、最初の起動時に作成されるユーザーごとのアプリケーションデータのディレクトリに保存します。

| プラットフォーム | パス |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet`（なければ`~/.local/share/gitcomet`） |
| macOS | `~/Library/Application Support/gitcomet` |
| Windows | `%LOCALAPPDATA%\gitcomet`（なければ`%APPDATA%\gitcomet`） |

カスタムテーマは、そのディレクトリ内の`themes`フォルダーから読み込まれます。[カスタムテーマ](/themes/custom-themes/)をご覧ください。

クラッシュログは別の場所に保存されます。[クラッシュレポート](/troubleshooting/crash-reports/)をご覧ください。
