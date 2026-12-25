---
title: "テーマ"
description: "GitCometのテーマの選び方と、テーマファイルの保存場所を説明します。"
section: Themes
sectionTitle: "テーマ"
sectionOrder: 6
order: 1
origin: ai
---

GitCometは、組み込みテーマと、ユーザーが用意するカスタムテーマに対応しています。

組み込みテーマはGitCometのバイナリに含まれています。カスタムテーマは、ユーザーごとのテーマディレクトリに置くJSONバンドルファイルです。

## テーマの選択

1. macOSでは`Cmd+,`、WindowsとLinuxでは`Ctrl+,`でGlobal Settingsウィンドウを開きます。
2. **Appearance**を開き、テーマを選びます。
3. `Automatic`を選ぶと、ウィンドウの現在の外観(ライトまたはダーク)に合わせて切り替わります。名前を指定してテーマを選ぶと、外観に関係なくそのテーマが使われます。

変更は、テーマを選ぶとすぐに適用されます。

ワークスペースごとにテーマを設定するには、Global Settings → **Workspaces**を開き、ワークスペースを選択して、専用のテーマを選びます。ほかのワークスペースは、それぞれの選択または全体のテーマを引き続き使います。

## 現在の組み込みテーマ

| 系統 | ダーク | ライト |
| --- | --- | --- |
| GitComet | GitComet Dark、Amber Dark | GitComet Light、Sunset Veil |
| Grove | Grove Dark | Grove Light |
| Ocean | Ocean Dark | Ocean Light |
| Ember | Ember Dark | Ember Light |
| Iris | Iris Dark | Iris Light |
| Rose | Rose Dark | Rose Light |
| Tokyo Night | Tokyo Night、Tokyo Night Storm | Tokyo Night Light |
| GitHub | GitHub Dark | GitHub Light |
| One Dark Pro | One Dark Pro | — |
| Solarized | Solarized Dark | Solarized Light |
| Gruvbox | Gruvbox Dark | Gruvbox Light |
| Nord | Nord | — |
| Monokai | Monokai | — |
| Catppuccin | Catppuccin Frappé、Catppuccin Mocha | Catppuccin Latte |
| Night Owl | Night Owl | Night Owl Light |
| Eldritch | Eldritch Cthulhu、Eldritch Abyss | Eldritch Dusk |

**Automatic**は、システムの外観に合わせてGitComet LightとGitComet Darkを切り替えます。

これらのテーマはアプリの[テーマアセット](https://github.com/Auto-Explore/GitComet/tree/main/crates/gitcomet-ui-kit/assets/themes)で定義され、バイナリにコンパイルされています。

## Gitログのグラフのグラデーション

Global Settings → **Git log** → **Show graph gradient**は、commitグラフの横に表示される、レーンの色のグラデーションを制御します。既定ではオンです。オフにしても、グラフの線、レーンの色、commitの色付きの枠線は残ります。グラデーションは各ウィンドウのテーマに従います。テーマの作者は[`graph_fade_opacity`](/themes/custom-themes/#graph-gradient)で調整または無効化できます。

## フォント、密度、拡大・縮小

Global Settings → **Appearance**では、**Compact**、**Comfortable**、**Spacious**の密度を選び、UIのテキスト、エディターのテキスト、描画されたMarkdownの文字サイズを個別に設定できます。密度は間隔を変えるもので、文字サイズは変わりません。

macOSでは`Cmd++`、`Cmd+-`、`Cmd+0`、Windows/Linuxでは`Ctrl++`、`Ctrl+-`、`Ctrl+0`で拡大・縮小します。倍率は現在のウィンドウに適用されます。Global Settings → **Appearance** → **Interface** → **Default UI scale**では、新しいウィンドウの最初の倍率と、Reset Zoomで使われる値を設定します。

## テーマファイルの保存場所

カスタムテーマの`.json`ファイルは、ユーザーごとのテーマディレクトリに置きます。Global Settings → **Appearance**の**Open custom theme folder**で直接開けます。

| プラットフォーム | テーマディレクトリ |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet/themes`または`~/.local/share/gitcomet/themes` |
| macOS | `~/Library/Application Support/gitcomet/themes` |
| Windows | `%LOCALAPPDATA%\gitcomet\themes`または`%APPDATA%\gitcomet\themes` |

組み込みテーマはバイナリの中にあり、ここには書き込まれません。そのため、このディレクトリには追加したテーマだけが入ります。`gitcomet.json`、`github.json`、`nord.json`、`catppuccin.json`、`eldritch.json`など、付属のテーマと同じ名前のファイルをGitCometは無視します。カスタムテーマのキーも、組み込みのキーと異なる必要があります。Global Settings → **Appearance**には、スキップされたファイルとテーマが理由とともに表示されます。

対応しているJSON形式とフィールドの一覧については、[カスタムテーマ](/themes/custom-themes/)をご覧ください。テーマファイルでは`"schema_version": 2`を宣言する必要があります。宣言のないファイルはスキップされます。
