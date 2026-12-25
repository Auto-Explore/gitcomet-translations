---
title: "キーボードショートカット"
reviewedVersion: "0.4.0"
description: "GitCometで使えるキーボードショートカットの一覧です。移動、stage、commit、差分、conflictの解決に使うmacOS、Windows、Linuxのキーを確認できます。"
section: Keyboard Shortcuts
sectionTitle: "キーボードショートカット"
sectionOrder: 5
order: 1
origin: ai
---

`Cmd`と`Option`はmacOSの修飾キーです。WindowsとLinuxでは`Ctrl`と`Alt`を使います。ショートカットはフォーカスの場所によって変わります。テキスト入力欄、ターミナル、ファイルエディター、conflictの出力では、それぞれの編集キーが優先されます。右クリックメニューとコマンドパレットには、使用できる操作のショートカットが表示されます。

macOSでは`Cmd+/`、WindowsとLinuxでは`Ctrl+/`を押すと、検索できるキーボードショートカットの早見表が開きます。ステータスバーにもこの早見表を開くボタンがあります。

## アプリ

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 新しいウィンドウ | `Cmd+N`, `Cmd+Shift+N` | `Ctrl+N`, `Ctrl+Shift+N` |
| 全体設定 | `Cmd+,` | `Ctrl+,` |
| コマンドパレット | `Cmd+P`, `Cmd+Shift+P` | `Ctrl+P`, `Ctrl+Shift+P` |
| キーボードショートカットの早見表 | `Cmd+/` | `Ctrl+/` |
| 現在の表示内を検索 | `Cmd+F` | `Ctrl+F` |
| リポジトリを開く | `Cmd+O` | `Ctrl+O` |
| 戻る / 進む | `Option+Left`, `Option+Right` | `Alt+Left`, `Alt+Right` |
| ワークスペースを開く | `Cmd+Shift+R` | `Ctrl+Shift+R` |
| commit、branch、tag、リビジョンに移動 | `Cmd+G` | `Ctrl+G` |
| リポジトリのリモートをブラウザーで開く | `Cmd+K` | `Ctrl+K` |
| 開いているリポジトリと最近閉じたリポジトリ | `Cmd+Shift+O`, `Option+Cmd+O`, `Cmd+Shift+A` | `Ctrl+Shift+O`, `Ctrl+Shift+A` |
| アクティブなリポジトリを外部コードエディターで開く | `Cmd+Shift+E` | `Ctrl+Shift+E` |
| 開いているファイルをGitCometのFilesサイドバーに表示 | `Cmd+Shift+L` | `Ctrl+Shift+L` |
| 差分のファイルのファイル履歴タブを開く | `Ctrl+H` | `Ctrl+H` |
| アクティブなリポジトリタブを閉じる。閉じられるリポジトリタブがない場合はウィンドウを閉じる | `Cmd+W` | `Ctrl+W` |
| アクティブなウィンドウを閉じる | `Cmd+Shift+W` | `Ctrl+Shift+W` |
| 前のリポジトリタブ | `Cmd+PageUp`, `Cmd+{`, `Option+Cmd+Left` | `Ctrl+PageUp`, `Ctrl+Shift+Tab` |
| 次のリポジトリタブ | `Cmd+PageDown`, `Cmd+}`, `Option+Cmd+Right` | `Ctrl+PageDown`, `Ctrl+Tab` |
| UIを拡大 | `Cmd++`, `Cmd+=` | `Ctrl++`, `Ctrl+=` |
| UIを縮小 / 倍率をリセット | `Cmd+-`, `Cmd+0` | `Ctrl+-`, `Ctrl+0` |
| 全画面表示の切り替え | `Ctrl+Cmd+F` | `F11` |
| ウィンドウを最小化 | `Cmd+M` | `-` |
| GitCometを隠す | `Cmd+H` | `-` |
| ほかのアプリを隠す | `Option+Cmd+H` | `-` |
| 終了 | `Cmd+Q` | `Ctrl+Q` |

WindowsとLinuxでは、`Ctrl` + スクロールでもメインウィンドウのUIの倍率が変わります。macOSではキーを使ってください。`Cmd`を押しながらスクロールしても、内容がスクロールするだけです。

## リポジトリとレイアウト

これらはコマンドパレットと同じコマンドを実行します。ターミナル、右クリックメニュー、ダイアログにフォーカスがある間は使えません。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| リポジトリを再読み込み | `Cmd+R`, `F5` | `Ctrl+R`, `F5` |
| すべてfetch | `Cmd+Shift+F` | `Ctrl+Shift+F` |
| pull | `Cmd+Option+Down` | `-` |
| push | `Cmd+Option+Up` | `-` |
| 変更をcommit | `Cmd+Option+Enter` | `Ctrl+Alt+Enter` |
| すべての変更をstage | `Cmd+Option+S` | `Ctrl+Alt+S` |
| すべての変更のstageを取り消す | `Cmd+Option+U` | `Ctrl+Alt+U` |
| branchを作成 | `Cmd+Option+N` | `Ctrl+Alt+N` |
| branchをcheckout | `Cmd+Option+C` | `Ctrl+Alt+C` |
| Git Flow: 次の操作 | `Cmd+Option+F` | `Shift+Alt+F` |
| 変更をstash | `Cmd+Shift+S` | `Ctrl+Shift+S` |
| サイドバーの切り替え | `Cmd+B` | `Ctrl+B` |
| 詳細パネルの切り替え | `Cmd+Option+B`, `Cmd+Shift+B` | `Ctrl+Alt+B`, `Ctrl+Shift+B` |
| ターミナルの切り替え | `Cmd+J` | `Ctrl+J`, `Ctrl+Shift+J` |
| 外部ターミナルで開く | `Cmd+Option+T` | `-` |

Windowsでは、`AltGr`は`Ctrl+Alt`としてアプリケーションに渡されます。ポーランド語配列の`AltGr+S`のように、キーボード配列で文字を入力するキーの組み合わせは、ショートカットを実行せずにその文字を入力します。

## 確認中の移動

履歴、変更されたファイルの一覧、差分の間でフォーカスを移動します。[ファイルと変更の間の移動](/getting-started/reviewing-changes/#move-through-files-and-changes)をご覧ください。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 次 / 前のペイン | `F6`, `Shift+F6` | `F6`, `Shift+F6` |
| 履歴一覧からcommitのファイルにフォーカスを移動 | `Enter` | `Enter` |
| ファイル一覧から差分にフォーカスを移動 | `Enter` | `Enter` |
| 差分からファイル一覧に戻る | `Escape` | `Escape` |
| ファイル一覧から履歴に戻る | `Escape` | `Escape` |
| ファイル一覧のフォルダーやグループを展開 / 折りたたむ | `Right`、`Left`、`Enter` | `Right`、`Left`、`Enter` |
| フォーカスのあるファイル一覧を絞り込む | `Cmd+F` | `Ctrl+F` |
| 前 / 次のcommit | `Option+Shift+Up`, `Option+Shift+Down` | `Alt+Shift+Up`, `Alt+Shift+Down` |
| 選択したcommitまたはファイルのメニューを開く | `Shift+F10` | `Shift+F10` |

前または次のcommitに移動しても、開いているcommitの差分は同じファイルを表示し続けます。差分を[外部ウィンドウ](/getting-started/reviewing-changes/#place-the-diff-panel)に表示しているときは、変更されたファイルで`Enter`を押すとキーボードの操作先がそのウィンドウに移り、`Escape`でメインウィンドウに戻ります。

## 入力欄とコントロールの間の移動

`Tab`を押すと、テキスト欄、ボタン、その他のコントロールを順に進みます。`Shift+Tab`を押すと戻ります。フォーカスは、ウィンドウ、ダイアログ、ポップオーバーの中で循環します。`Tab`はタブ文字を入力せずに欄の間を移動します。[commitボックス](#commit-composer)では、SummaryとDescriptionを通ってから外に出ます。

組み込みターミナルでは、シェルが`Tab`を補完に使います。差分のファイルエディター、Documentsのエディター、conflictの出力エディターでは、テキストを編集できる場合、`Tab`でタブ文字が入力されます。`Shift+Tab`は前のコントロールに移動します。これらのエディターのテキストが読み取り専用の場合、`Tab`は次のコントロールに移動します。

## テキスト入力欄

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 標準の編集ショートカット | `Cmd+A`, `Cmd+C`, `Cmd+V`, `Cmd+X`, `Cmd+Z`, `Cmd+Shift+Z` | `Ctrl+A`, `Ctrl+C`, `Ctrl+V`, `Ctrl+X`, `Ctrl+Z`, `Ctrl+Shift+Z` |
| 文字パレット | `Ctrl+Cmd+Space` | `-` |
| 移動または選択 | `Arrows`, `Shift+Arrows` | `Arrows`, `Shift+Arrows` |
| 行の先頭/末尾に移動 | `Cmd+Left`, `Cmd+Right`, `Home`, `End` | `Home`, `End` |
| 行の先頭/末尾まで選択 | `Cmd+Shift+Left`, `Cmd+Shift+Right`, `Shift+Home`, `Shift+End` | `Shift+Home`, `Shift+End` |
| 文書の先頭/末尾に移動 | `Cmd+Home`, `Cmd+End` | `Ctrl+Home`, `Ctrl+End` |
| ページ単位の移動 | `PageUp`, `PageDown`, `Shift+PageUp`, `Shift+PageDown` | `PageUp`, `PageDown`, `Shift+PageUp`, `Shift+PageDown` |
| 単語単位で移動 | `Option+Left`, `Option+Right` | `Ctrl+Left`, `Ctrl+Right` |
| 単語単位で選択 | `Option+Shift+Left`, `Option+Shift+Right` | `Ctrl+Shift+Left`, `Ctrl+Shift+Right` |
| 左/右の単語を削除 | `Option+Backspace`, `Option+Delete` | `Ctrl+Backspace`, `Ctrl+Delete` |
| 行の先頭/末尾まで削除 | `Cmd+Backspace`, `Cmd+Delete` | `Ctrl+Shift+Backspace`, `Ctrl+Shift+Delete` |
| 互換用の別名 | テキスト入力欄では`Ctrl+A`、`Ctrl+C`、`Ctrl+V`、`Ctrl+X`も使えます。もう一方の修飾キーを使う単語単位のショートカットも一部使えます | `-` |

## commitの入力欄

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| stage済みの変更をcommit | `Cmd+Enter` | `Ctrl+Enter` |
| commitしてpush | `Cmd+Shift+Enter` | `Ctrl+Shift+Enter` |
| SummaryからDescriptionへ | `Tab`、`Enter`、最後の行で`Down` | `Tab`、`Enter`、最後の行で`Down` |
| DescriptionからSummaryへ | `Shift+Tab`、先頭で`Backspace`、最初の行で`Up` | `Shift+Tab`、先頭で`Backspace`、最初の行で`Up` |

commitのキーは、commitメッセージの入力欄にフォーカスがあり、ボタンが有効なときにだけ使えます。**Amend previous commit**または**Skip hooks**がオンのときは、ボタンの表示どおり、同じキーでamendやフックのスキップが行われます。

## commitメッセージのエディター

**Commit details**で既存のcommitのメッセージを編集しているときに使えます。SummaryとDescriptionの間の移動は、commitボックスと同じです。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| commitを更新 | `Cmd+Enter` | `Ctrl+Enter` |
| 編集をキャンセル | `Escape` | `Escape` |

更新は、**Update commit**が有効なときにだけ実行されます。すでにupstreamにあるcommitでは、最初に押したときに確認を求められます。[commitメッセージの編集](/getting-started/reviewing-changes/#edit-a-commit-message)をご覧ください。

## 組み込みターミナル

組み込みターミナルにフォーカスがあるときに使えます。`Ctrl+C`、`Ctrl+V`、`Ctrl+A`を単独で押した場合は、GitCometでは処理されず、シェルに渡されます。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| ターミナルの選択範囲をコピー | `Cmd+C` | `Ctrl+Shift+C` |
| クリップボードのテキストを貼り付け | `Cmd+V` | `Ctrl+Shift+V` |
| ターミナルのバッファー全体を選択 | `Cmd+A` | `Ctrl+Shift+A` |
| ターミナルの履歴をスクロール | `Shift+PageUp`, `Shift+PageDown`, `Shift+Home`, `Shift+End` | `Shift+PageUp`, `Shift+PageDown`, `Shift+Home`, `Shift+End` |
| ターミナルを隠す | `Cmd+J` | `Ctrl+Shift+J` |
| キーボードショートカットの早見表 | `Cmd+/` | `Ctrl+Shift+/` |

WindowsとLinuxでは、ターミナルにフォーカスがある間、`Ctrl+J`と`Ctrl+/`はシェルに渡されます。

## History

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 前 / 次のcommit | `Up`, `Down` | `Up`, `Down` |
| 前 / 次のページ | `PageUp`, `PageDown` | `PageUp`, `PageDown` |
| 最初 / 最後のcommit | `Home`, `End` | `Home`, `End` |
| commitを検索 | `Cmd+F` | `Ctrl+F` |
| 次の一致 | `Enter`, `F3` | `Enter`, `F3` |
| 前の一致 | `Shift+Enter`, `F2` | `Shift+Enter`, `F2` |
| 検索バーを閉じる | `Escape` | `Escape` |

行の移動は、履歴一覧にフォーカスがあるときに使え、選択したcommitの詳細を表示します。何も選択していないときは、`PageUp` / `PageDown`で最初のcommitが選択されます。

履歴の検索は、履歴全体の要約、作成者、および16進数4文字以上のプレーンテキストで入力したSHAの先頭と照合します。Match Case、Whole Word、Regexに対応しています。`Enter`と`Shift+Enter`は、検索バーにフォーカスがあるときに使えます。[commitの検索](/getting-started/reviewing-changes/#find-a-commit)をご覧ください。

## サイドバー

サイドバーのBranches一覧にフォーカスがあるときに使えます。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 前 / 次の見出し、フォルダー、項目 | `Up`, `Down` | `Up`, `Down` |
| 最初 / 最後の行 | `Home`, `End` | `Home`, `End` |
| セクションやフォルダーを折りたたむ、または項目の詳細を表示 | `Space` | `Space` |
| フォーカスのある行を展開 / 折りたたむ | `Right`, `Left` | `Right`, `Left` |
| 項目のcommitを履歴に表示 | `Enter` | `Enter` |

## 選択画面

選択画面の検索欄にフォーカスがあるときに使えます。独立した選択画面、コマンドパレット、Homeの検索では、`Shift+Tab`と`Tab`でも結果の間を移動できます。**Create branch**や**Add worktree**などのダイアログでは、これらのキーで入力欄の間を移動します。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 前 / 次の結果 | `Up`, `Down` | `Up`, `Down` |
| 最初 / 最後の結果 | `Cmd+Home`, `Cmd+End` | `Ctrl+Home`, `Ctrl+End` |
| 前 / 次のページ | `PageUp`, `PageDown` | `PageUp`, `PageDown` |
| 選択した結果を開く | `Enter` | `Enter` |
| 右クリックメニュー、選択画面の順に閉じる | `Escape` | `Escape` |

## ファイル履歴タブ

サイドバーのファイル履歴タブの絞り込み欄にフォーカスがあるときに使えます。commitを選択すると、すぐにメインの差分に表示されます。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 前 / 次のcommit | `Up`, `Down` | `Up`, `Down` |
| 前 / 次のページ | `PageUp`, `PageDown` | `PageUp`, `PageDown` |
| 最初 / 最後のcommit | `Cmd+Home`, `Cmd+End` | `Ctrl+Home`, `Ctrl+End` |
| 絞り込みを解除 | `Escape` | `Escape` |

このタブは、差分で`Ctrl+H`を押すと開きます。macOSでも同じです。`Cmd+H`はアプリケーションを隠します。このショートカットは、テキスト入力欄の編集キーを置き換えません。[ファイル履歴](/getting-started/reviewing-changes/#file-history)をご覧ください。

## ファイルエクスプローラー

Filesサイドバーにフォーカスがあるときに使えます。テキストエディターとターミナルでは、それぞれの編集キーが優先されます。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| コピー / 切り取り / 貼り付け | `Cmd+C`, `Cmd+X`, `Cmd+V` | `Ctrl+C`, `Ctrl+X`, `Ctrl+V` |
| 前にコピーしたファイルをここに移動 | `Option+Cmd+V` | 切り取ってから貼り付け |
| 複製 | `Cmd+D` | `Ctrl+D` |
| 表示中のすべての項目を選択 | `Cmd+A` | `Ctrl+A` |
| 選択を移動 | `Up`, `Down`, `Home`, `End` | `Up`, `Down`, `Home`, `End` |
| 選択範囲を広げる | `Shift` + 移動キー | `Shift` + 移動キー |
| 選択を変えずにフォーカスを移動 | `Cmd` + 移動キー | `Ctrl` + 移動キー |
| フォルダーを展開 / 折りたたむ、または親に移動 | `Right`, `Left` | `Right`, `Left` |
| 名前を変更 | `F2` | `F2` |
| フォルダーを展開または折りたたむ | `Enter`, `Space` | `Enter`, `Space` |
| フォーカスのあるファイルを開く | `Enter` | `Enter` |
| ファイル操作を取り消す / やり直す | `Cmd+Z`, `Cmd+Shift+Z` | `Ctrl+Z`、`Ctrl+Shift+Z`、`Ctrl+Y` |
| ごみ箱に移動 / 完全に削除 | `Delete`, `Shift+Delete` | `Delete`, `Shift+Delete` |
| インライン入力、保留中の切り取り、転送をキャンセル | `Escape` | `Escape` |

完全な削除は取り消せません。[ファイルとドキュメントの管理](/getting-started/reviewing-changes/#manage-files-and-documents)をご覧ください。

## 差分 / conflict

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 差分を検索 | `Cmd+F` | `Ctrl+F` |
| 差分の検索に改行を挿入 | `Shift+Enter` | `Shift+Enter` |
| 前 / 次の検索の一致 | `F2`, `F3` | `F2`, `F3` |
| 検索を閉じる、ファイル一覧に戻る、または現在の差分を閉じる | `Escape` | `Escape` |
| 作業中のファイルの前 / 次のファイル | `F1`, `F4` | `F1`, `F4` |
| 差分の元になった一覧の前 / 次のファイル | `Option+Up`, `Option+Down` | `Alt+Up`, `Alt+Down` |
| 前 / 次の変更ブロック | `Up`, `Down` | `Up`, `Down` |
| 差分を1ページ分スクロール | `PageUp`, `PageDown` | `PageUp`, `PageDown` |
| ファイル内の最初 / 最後の変更ブロック | `Home`, `End` | `Home`, `End` |
| 前の変更 | `F2`, `Shift+F7` | `F2`, `Shift+F7` |
| 次の変更 | `F3`, `F7` | `F3`, `F7` |
| インラインの差分 | `Option+I` | `Alt+I` |
| 左右に分割した差分 | `Option+S` | `Alt+S` |
| 空白文字の表示の切り替え | `Option+W` | `Alt+W` |
| ファイルエディターを開始または終了 | `Option+E` | `Alt+E` |
| ファイルエディターを開いている間に保存 | `Cmd+S` | `Ctrl+S` |
| 現在のファイルをstage(stageしていない差分) | `Cmd+S` | `Ctrl+S` |
| 現在のファイルのstageを取り消す(stage済みの差分) | `Cmd+U` | `Ctrl+U` |
| 確認の後に現在のファイルを破棄(stageしていない差分) | `Cmd+U` | `Ctrl+U` |
| 選択したファイルのstageを取り消す(stage済みの一覧)、または確認の後に破棄(stageしていない一覧) | `Delete`, `Backspace` | `Delete` |
| 現在の作業ツリーのファイルをstageするか、stageを取り消して次へ進む | `Space` | `Space` |
| 選択した行または枠で囲んだ変更ブロックをstage | `S` | `S` |
| 選択した行または枠で囲んだ変更ブロックのstageを取り消す(stage済みの差分)、または破棄(stageしていない差分) | `U` | `U` |
| ファイルの相対パスをコピー(作業ツリーの差分) | `Cmd+Shift+C` | `Ctrl+Shift+C` |
| ファイルを外部コードエディターで開く | `Cmd+E` | `Ctrl+E` |
| blameの切り替え | `Option+B` | `Alt+B` |
| 差分のテキストをすべて選択 / 選択部分をコピー | `Cmd+A`, `Cmd+C` | `Ctrl+A`, `Ctrl+C` |
| 3-wayのconflictの選択 | `A` base、`B` ours、`C` theirs、`D` 両方 | `A` base、`B` ours、`C` theirs、`D` 両方 |
| 2-wayのconflictの選択 | `A` local、`B` remote、`C` 両方 | `A` local、`B` remote、`C` 両方 |
| アクティブなconflictで1番目、2番目、3番目の入力を選ぶ | `Cmd+1`, `Cmd+2`, `Cmd+3` | `Ctrl+1`, `Ctrl+2`, `Ctrl+3` |
| すべてのconflictで1番目、2番目、3番目の入力を選ぶ | `Cmd+Shift+1`, `Cmd+Shift+2`, `Cmd+Shift+3` | `Ctrl+Shift+1`, `Ctrl+Shift+2`, `Ctrl+Shift+3` |
| アクティブなconflictを未解決に戻す | `U` | `U` |
| 前 / 次の未解決のconflict | `Shift+F2`, `Shift+F3` | `Shift+F2`, `Shift+F3` |
| 最初 / 最後の相違点(conflict解決画面) | `Cmd+Home`, `Cmd+End` | `Ctrl+Home`, `Ctrl+End` |
| 選択した行を手動で揃える(conflict解決画面) | `Cmd+Y` | `Ctrl+Y` |
| 手動で揃えた設定をすべて解除 | `Cmd+Shift+Y` | `Ctrl+Shift+Y` |

検索はMatch Case、Whole Word、Regexに対応しています。検索を開いている間、`F2` / `F3`は変更ではなく一致した項目の間を移動します。描画されたMarkdownのプレビューでは、描画されたテキストが検索の対象になり、現在の一致を含む折りたたまれたセクションが開きます。

フォーカスのある差分では、`Up` / `Down`で変更ブロックを1つずつ枠で囲み、最初または最後のブロックを越えると前または次のファイルに続きます。`Option+Up` / `Alt+Up`と`Option+Down` / `Alt+Down`は、隣のファイルに直接移動します。commit、比較、worktree、状態の一覧では、`Up` / `Down`、`PageUp` / `PageDown`、`Home` / `End`でファイルを選択し、最初または最後のファイルで止まります。

`S`と`U`は選択した行に対して動作し、何も選択していないときは枠で囲んだ変更ブロックに対して動作します。stageしていない差分で`U`を押すと、それらの行は確認なしで作業ツリーから破棄されます。外部エディターのショートカットは、Global Settingsでエディターを設定すると使えます。

数字による選択は、解決画面の列の順に対応します。3-wayのmergeではbase、ours、theirs、2-wayのmergeではlocal、remote、両方です。解決結果のエディターにフォーカスがある間も使えます。

ファイルエディターを開いている間は、フォーカスがどこにあっても`Cmd+S` / `Ctrl+S`で保存します。エディターの外では、このショートカットで現在のファイルをstageします。エディターや検索欄に入力している間は、conflictの選択用の文字を単独で押しても入力は選ばれません。解決結果のエディターにフォーカスがある間も、`Shift+F2` / `Shift+F3`で未解決のconflictの間を移動できます。最初/最後の相違点のショートカットは、このエディターではカーソル移動のキーのままです。

インライン/分割の切り替えと`Space`によるstageは、元のファイルの差分で使えます。元の差分の操作を使うには、描画されたプレビューからソース表示に戻します。

フォーカスのあるstage済みまたはstageしていないファイルの一覧では、`Space`は選択中の1つのファイルに対しても動作し、次のファイルに進みます。フォーカスは一覧に残るので、もう一度`Space`を押すと次のファイルに対して動作します。`Up` / `Down`、`PageUp` / `PageDown`、`Home` / `End`は一覧のファイルを順に選び、1つずつ差分に開きます。これらの一覧では、`Cmd+A` / `Ctrl+A`ですべてのファイルを選択し、`Cmd+S` / `Ctrl+S`で選択したファイルをstageします。`Cmd+U` / `Ctrl+U`は、stage済みの一覧ではstageを取り消し、stageしていない一覧では確認の後に破棄します。

## 画像と図のプレビュー

画像の差分や画像のconflictのプレビューも含め、画像にフォーカスがあるときに使えます。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 拡大 / 縮小 | `+`, `-` | `+`, `-` |
| ウィンドウに合わせる | `0`またはダブルクリック | `0`またはダブルクリック |
| 実際の大きさ(100%) | `1` | `1` |
| ポインターを中心に拡大・縮小 | `Cmd` + スクロール | `Ctrl` + スクロール |
| 表示位置の移動 | ドラッグまたはスクロール | ドラッグまたはスクロール |
| Swipeの境界線またはTransparencyのスライダーにフォーカスを移動 | `Tab` | `Tab` |
| 境界線またはスライダーを動かす | `Left`, `Right` | `Left`, `Right` |
| 境界線またはスライダーを端に移動 | `Home`, `End` | `Home`, `End` |

Mermaidの図の上では、`Cmd` + スクロール / `Ctrl` + スクロールで図を拡大・縮小し、ダブルクリックで100%に戻ります。それ以外の場所では、WindowsとLinuxの`Ctrl` + スクロールはUIの倍率を変えますが、macOSの`Cmd` + スクロールは変えません。[画像とMarkdownのプレビュー](/getting-started/reviewing-changes/#preview-images-and-markdown)をご覧ください。

## 右クリックメニュー

| 操作 | すべてのプラットフォーム |
| --- | --- |
| 選択を移動 | `Up`, `Down`, `Tab`, `Shift+Tab` |
| 最初 / 最後の有効な項目 | `Home`, `End` |
| サブメニューを開く | `Right`, `Enter`, `Space` |
| 親メニューに戻る | `Left`, `Escape` |
| 選択した項目または最初の有効な項目を実行 | `Enter`, `Space` |
| メニューを閉じる | `Escape` |
| ラベル付きの項目を実行 | 項目の横に表示される1文字のショートカット |

履歴のメニューでは、`Right`でbranchやtagのグループの展開、`Left`で折りたたみもできます。commitのメニューでは、サブメニューを開かずに、`B`と`I`で通常のrebaseと対話的なrebase、`M`と`N`で既定のmergeとfast-forwardしないmergeを実行できます。

## 差分専用のウィンドウ

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 閉じる | `Cmd+W`, `Ctrl+W`, `Escape`, `Q` | `Ctrl+W`, `Escape`, `Q` |
| 前の変更 | `F2`, `Shift+F7` | `F2`, `Shift+F7` |
| 次の変更 | `F3`, `F7` | `F3`, `F7` |
