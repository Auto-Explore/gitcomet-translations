---
title: "差分・mergeツール"
description: "GitCometを単独のGit difftoolまたはmergetoolとして、画面なしでもGUIでも使えます。Gitとの連携を設定し、ファイルを比較し、conflictを対話的に解決する方法を説明します。"
section: Diff and Merge Tools
sectionTitle: "差分・mergeツール"
sectionOrder: 4
order: 1
origin: ai
---

## Gitのdifftool / mergetoolとしての使用

GitCometは、`git difftool`や`git mergetool`から呼び出される単独の差分・mergeツールとして使えます。

コマンドラインのワークフロー向けの**画面なし**モードと、対話的なウィンドウを開く**GUI**モードの両方に対応しています。リポジトリブラウザーの中で直接conflictを解決することもできます。

## 対話的なconflictの解決

1. リポジトリでconflictのあるファイルを選択するか、下記の設定を済ませてから`git mergetool --gui`を実行します。
2. 行をそろえた入力と、編集できる出力を確認します。3-wayの表示では、**Base**は共通の祖先、**Ours**は手元側の入力、**Theirs**は取り込む側の入力です。rebase中はペインのラベルをよく確認してください。Gitのours/theirsの役割は、rebaseの操作に従います。
3. GitCometは、ファイルを開いたときに、同一の編集やその他の確実性の高いケースを自動的に解決します。状態の概要には、ブロックの総数、自動解決された数、未解決の数が表示されます。
4. `Shift+F2`と`Shift+F3`で未解決のconflictを順に表示します。どちらかの入力を選ぶか、両方を残すか、結果を編集します。**Both**はoursの後にtheirsを続けるので、結果の順序を確認してください。
5. リポジトリブラウザーでは、**Save & stage**を選ぶと、解決したファイルを書き込み、Gitで解決済みにします。**Save**はstageせずに結果を書き込みます。単独のmergetoolでは、**Save & close**でmergeの結果を書き込んで終了します。
6. conflictのあるファイルをすべて解決したら、中断していたmerge、rebase、cherry-pickを続行します。

出力に未解決のconflictが残っている間、保存の操作は無効のままです。キーボードでの選択は表示によって異なります。

| 表示 | 選択キー | 数字による選択 |
| --- | --- | --- |
| 3-way | `A` Base、`B` Ours、`C` Theirs、`D` Both | `Cmd+1` / `Ctrl+1` Base、`Cmd+2` / `Ctrl+2` Ours、`Cmd+3` / `Ctrl+3` Theirs |
| 2-way | `A` Local、`B` Remote、`C` Both | `Cmd+1` / `Ctrl+1` Local、`Cmd+2` / `Ctrl+2` Remote、`Cmd+3` / `Ctrl+3` Both |

数字による選択はKDiff3と同じで、結果を編集している間も使えます。`Cmd+Shift+2` / `Ctrl+Shift+2`のように`Shift`を加えると、その入力がファイル内のすべてのconflictに適用されます。`U`はアクティブなconflictを未解決に戻します。大きな移動で手動の位置合わせが必要な場合は、対応する元の行を選択して`Cmd+Y` / `Ctrl+Y`を押します。手動の位置合わせは`Cmd+Shift+Y` / `Ctrl+Shift+Y`で解除します。移動とフォーカスの規則については、[キーボードショートカット](/keyboard-shortcuts/)をご覧ください。

解決画面の横にある細い列はマーカーマップです。ファイル全体のどこにconflictと変更があるかを示し、クリックするとその位置に移動します。

別のmergeツールでファイルを解決するには、conflictのあるファイルを右クリックし、**Open in external merge tool**を選びます。GitCometがツールを選ぶ方法については、[別のツールで差分を開く](/getting-started/reviewing-changes/#open-a-diff-in-another-tool)をご覧ください。

リポジトリブラウザーでmergeを中止するには、リポジトリの操作バーで**MERGING**の横にある**Abort merge**を選び、確認します。そのmergeのconflict解決の作業は破棄されます。進行中のmergeの中止や、完了したmergeの取り消しについては、[mergeの中止と取り消し](/getting-started/undoing-a-merge/)をご覧ください。

## 設定 / 解除

GitCometをGitと連携させるには、ツールの項目をGitCometに設定させる方法をお勧めします。

インストール済みの`gitcomet`コマンドを使います。AppImage、ポータブル版のアーカイブ、macOSのディスクイメージを手動でインストールした場合は、実行ファイルのフルパスを使います。

```bash
# Configure Git globally to use GitComet for both difftool and mergetool
gitcomet setup

# Remove GitComet integration safely
gitcomet uninstall
```

`--local`を使うと、Gitのグローバル設定ではなく、現在のリポジトリだけが対象になります。

`--dry-run`を使うと、変更を適用する前にコマンドを表示します。

`setup`は、画面なしとGUIの両方を`guiDefault=auto`で登録します。そのためGitは、ディスプレイが使えるときはGUIを選び、それ以外のときは画面なしに切り替えます。

`setup`と`uninstall`は、何度実行しても結果が変わらないように作られています。

`uninstall`が取り除くのはGitとの連携であり、アプリケーションではありません。設定時には、必要に応じて共有のGit設定をバックアップします。解除時には、設定時に書き込んだ値のままの場合にのみ元に戻し、後から変更した設定は保持します。

設定が終わったら、リポジトリの中で次のコマンドを実行します。

```bash
# Review unstaged changes in a window
git difftool --gui

# Review staged changes in a window
git difftool --gui --cached

# Resolve files left conflicted by a merge, rebase, or cherry-pick
git mergetool --gui
```

## difftoolモード

GitCometでファイルの2つのバージョンを比較するときは、difftoolモードを使います。

```bash
gitcomet difftool --local <path> --remote <path> [--path <display_name>] [--label-left <label>] [--label-right <label>]
```

GitがGitCometをdifftoolとして呼び出すとき、GitCometは代わりの値として環境変数の`LOCAL`と`REMOTE`も読み取れます。

`--gui`を付けずにdifftoolを直接呼び出すと、差分が標準出力に表示されます。任意のファイルをウィンドウで比較するには、次のようにします。

```bash
gitcomet difftool --gui --local before.txt --remote after.txt
```

このウィンドウは両方の差分エンジンに対応しています。[Difftastic](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic)に切り替えるには、差分のツールバーにある歯車メニューを使います。ディレクトリ、バイナリやUTF-8以外のファイル、シンボリックリンク、大きすぎるファイルでは、パッチ表示のままになります。

## mergetoolモード

GitCometでmergeのconflictを解決し、mergeの結果を出力ファイルに書き込むときは、mergetoolモードを使います。

```bash
gitcomet mergetool --local <path> --remote <path> --merged <path> [--base <path>] [--label-local <label>] [--label-remote <label>] [--label-base <label>]
```

Gitから呼び出されたとき、GitCometは環境変数の`LOCAL`、`REMOTE`、`MERGED`、`BASE`も読み取ります。

両側で同じファイルが追加されたconflict(add/add)では、`--base`は省略できます。

`--gui`を付けると、コマンドラインで解決する代わりに対話的なmergeウィンドウが開きます。mergeしたファイルを書き込めない場合、ウィンドウは開いたままになり、**Retry**と**Save As…**を選べます。シンボリックリンクを出力ファイルに指定することはできません。

### mergeのオプション

| オプション | 効果 |
| --- | --- |
| `--conflict-style <STYLE>` | `merge`(既定)、`diff3`、`zdiff3` |
| `--diff-algorithm <ALGORITHM>` | `myers`(既定)または`histogram` |
| `--marker-size <N>` | conflictマーカーの幅。0より大きい値が必要です。既定値は`7`です |

明示的に指定したフラグが優先されます。指定がない場合、GitCometはGitの設定から`merge.conflictstyle`と`diff.algorithm`を読み取り、それもなければ上記の既定値を使います。

## 自動解決

`gitcomet mergetool --auto`は、ウィンドウを開かずにすべてのconflictの解決を試みます。最初の3-way mergeの後、一連のヒューリスティックな処理を実行します。

- **両側が同じ変更の検出**: 両側が同じ変更をしているので、どちらを選んでも正しい
- **片側だけの変更の検出**: 片側はbaseと一致したままで、もう片側だけが変わっている
- **空白だけの違いの正規化**: 両側の違いが空白だけである
- **小さなブロックへの分割**: 大きなconflictブロックを行単位の小さなブロックに分割する。それぞれは問題なくmergeできることが多い

すべてのconflictが解決されると、GitCometはconflictのない出力を書き込み、**0で終了**します。conflictが残った場合は、conflictマーカーを書き込み、**1で終了**します。これは`git mergetool`がもともと想定している規約です。そのため、終了ステータスだけで結果を判断するスクリプトやCIでも、このフラグを使えます。

`--conflict-style diff3`または`zdiff3`と組み合わせてください。ヒューリスティックな処理は両側を共通の祖先と比較するため、ファイルにbaseの内容がないと、手がかりがずっと少なくなります。

`--auto-merge`は、Meld互換の別名として使えます。

対話的なウィンドウは、ファイルを開いたときに確実性の高いルールを適用し、空白だけの違いの判断はユーザーに任せます。コマンドラインの`--auto`モードでは空白の正規化も有効になり、意味のあるインデントの変更が隠れることがあります。commitする前に、特にインデントに意味がある言語では、出力を確認してください。

### 終了ステータス

| コード | 意味 |
| --- | --- |
| `0` | 操作が正常に完了しました。mergeの場合は、解決した出力が書き込まれました。 |
| `1` | mergeのconflictが残っているか、結果が完成しないまま対話的なmergeがキャンセルされました。 |
| `2` | 引数、入出力、または内部のエラーのために完了できませんでした。 |

## 互換性

GitCometは、次のようなKDiff3形式とMeld形式の呼び出しに対応しています。

- `--L1`、`--L2`、`--L3`
- `-o`、`--output`、`--out`
- `--base`
- 位置引数

そのため、GitCometは既存のdifftoolやmergetoolの設定でそのまま置き換えて使えます。

## 関連項目

- [GitCometのmergeツール](https://gitcomet.dev/merge-tool/): conflict解決の支援の仕組みと、3-way表示でできること。
- [GitCometとKDiff3の比較](https://gitcomet.dev/compare/kdiff3/): 引数の互換性と、そのまま引き継げるもの。
