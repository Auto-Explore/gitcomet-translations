---
title: "Windows"
description: "Microsoft Store、署名済みのMSIインストーラー、またはx86-64・ARM64用のポータブル版ZIPで、WindowsにGitCometをインストールします。Gitの要件と設定を確認します。"
section: Installation
sectionTitle: "インストール"
sectionOrder: 2
order: 3
origin: ai
---

お使いのPCに合わせて、x86-64版またはARM64版を選んでください。Git 2.53以降もインストールしてください。GitCometは、リポジトリの操作にローカルのGit実行ファイルを使います。

## Microsoft Store

{% include "store-badge.njk" %}

## MSIインストーラー

署名済みのMSIインストーラーは、WindowsにGitCometをインストールする標準の方法です。

1. [GitCometのリリース](https://github.com/Auto-Explore/GitComet/releases)から、プロセッサーに合った`.msi`インストーラーをダウンロードします。
2. インストーラーを実行します。
3. セットアップウィザードの手順に従います。
4. スタートメニューまたはデスクトップのショートカットからGitCometを起動します。

## ポータブル版ZIP

インストーラーを使いたくない場合は、ポータブル版の`.zip`も使えます。

1. [GitCometのリリース](https://github.com/Auto-Explore/GitComet/releases)から、ポータブル版の`.zip`ファイルをダウンロードします。
2. 好きなフォルダーにアーカイブを展開します。
3. 展開したフォルダーを開きます。
4. そのフォルダーにある実行ファイルからGitCometを起動します。

## グラフィックスレンダラー

GitCometのレンダラー設定**Automatic**は、対応していればDirectX 12を試します。検出や初期化に失敗するとDirectX 11で起動し、その互換設定を次回以降の起動のために保存します。GitCometの実行中にDirectX 12で障害が起きた場合は、再起動せずにウィンドウがDirectX 11に切り替わり、GitCometは同じ設定を保存します。

グラフィックスドライバーを更新したら、Global Settings → **General** → **Graphics** → **Graphics renderer**を開き、**Automatic**を選ぶとDirectX 12をもう一度試せます。レンダラーの変更には再起動が必要で、アプリに**Restart now**または**Later**が表示されます。ドライバーやアプリを更新しただけでは、保存されたDirectX 11の設定はリセットされません。

## 確認

インストール後、GitCometが正しく起動し、ローカルのリポジトリを開けることを確認してください。

`Ctrl+,`でGlobal Settingsを開き、**Executables**を選んで、検出されたGitのバージョンとパスを確認します。**System PATH**でGitが見つからない場合は、**Custom executable**を使ってください。

コマンドラインの差分・mergeと連携するには、インストール先または展開先のアプリのディレクトリで`gitcomet.exe setup`を実行するか、実行ファイルのフルパスを使います。[差分・mergeツール](/diff-and-merge-tools/)をご覧ください。
