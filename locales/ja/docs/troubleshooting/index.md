---
title: "トラブルシューティング"
reviewedVersion: "0.3.3"
description: "GitCometの問題を調べ、役立つ情報を集めて報告する方法です。Gitの設定、起動の問題、グラフィックス、認証、mergeのconflictについてのヘルプがあります。"
section: Troubleshooting
sectionTitle: "トラブルシューティング"
sectionOrder: 7
order: 1
origin: ai
---

GitCometが期待どおりに動かないときは、このセクションをご覧ください。

このセクションの内容：

- [クラッシュレポート](/troubleshooting/crash-reports/)

不要なmergeをしてしまった場合は、[mergeの中止と取り消し](/getting-started/undoing-a-merge/)をご覧ください。

## はじめに確認すること

新しいバージョンですでに修正されていないかを確認してください。[変更履歴](https://gitcomet.dev/changelog/)にはすべてのリリースが、[ダウンロード](https://gitcomet.dev/download/)には各プラットフォームのインストール手順があります。

## Gitがない、または古すぎる

GitCometにはGit 2.53以降が必要です。Global Settings → **Executables**で、アプリが表示するバージョンとパスを確認してください。デスクトップアプリの環境は、ターミナルの環境と異なることがあります。古いバージョンのGitでは更新のお知らせが表示され、リポジトリのメンテナンスなど、新しいGitが必要な機能は無効になります。

自動で検出するには**System PATH**を、Gitを明示的に指定するには**Custom executable**を選びます。実行ファイルを参照するか、パスを入力して**Use Path**を選びます。Gitを利用できないことを示す画面が開いた場合は、GitCometのその画面にある**Open Global Settings**からパスを修正してください。

## Linuxでウィンドウが開かない

GitCometは、アクティブなWaylandまたはX11のデスクトップセッションから起動してください。WSLではWSLgを使います。Waylandだけのセッションには`WAYLAND_DISPLAY`と`XDG_RUNTIME_DIR`の両方が、X11には`DISPLAY`が必要です。

メインウィンドウを開けない場合、GitCometのエラーメッセージに根本的な原因がすべて表示されます。報告には全文を含めてください。

DebianやUbuntuで、手動でインストールしたバイナリがFontconfig、XCB、XKB、Vulkan、EGL、Waylandのライブラリの不足を報告する場合は、[Linuxのインストールガイド](/installation/linux/)に記載されたランタイムライブラリをインストールしてください。ガイドには、コマンドと、AppImageを実行できないシステム向けの別の方法も載っています。

## `gitcomet`を実行してもターミナルに何も表示されない

LinuxとmacOSでは、ターミナルから起動した`gitcomet`はウィンドウが開くとターミナルから切り離されます。そのため、それ以降のログはターミナルに表示されず、コマンドはすぐに終了します。問題を再現する間、GitCometをターミナルにつないだままにするには、`gitcomet --foreground`を実行するか、`GITCOMET_FOREGROUND=1`を設定してください。コマンドがコード2で終了した場合は、ウィンドウが開く前にGitCometが失敗しています。エラーはターミナルに表示されます。

## Windowsのグラフィックスの問題

起動時や実行中にDirectX 12が失敗すると、GitCometは自動でDirectX 11に切り替わり、それ以降も使い続けます。自分で選ぶには、Global Settings → **General** → **Graphics** → **Graphics renderer**を開き、**DirectX 11 — compatibility**を選んで再起動します。ドライバーの更新後にDirectX 12をもう一度試すには、**Automatic**を選んで再起動します。保存されたDirectX 11への切り替えは、自動ではリセットされません。[Windowsのグラフィックスレンダラー](/installation/windows/#graphics-renderer)をご覧ください。

Global Settingsを開く前に起動が失敗する場合は、PowerShellから一時的にレンダラーを指定してGitCometを起動します。

```powershell
$env:GPUI_WINDOWS_RENDERER = "dx11"
gitcomet.exe
```

実行ファイルが`PATH`にない場合は、フルパスを使ってください。この指定はそのシェルのセッションの間だけ有効で、保存済みのレンダラーの設定は変わりません。

## リポジトリのメンテナンスのおすすめ

Global Settings → **Maintenance**では、**Recommend repository maintenance**を設定できます。GitCometは、Gitがメンテナンスを推奨しているかを1日に1回確認し、実行するかどうかを尋ねます。自動でメンテナンスを始めることはありません。おすすめを止めるにはこの設定をオフにします。特定のリポジトリだけを対象外にするには、そのリポジトリのGitの設定で`maintenance.auto`を`false`にします。この機能にはGit 2.53以降が必要です。

## fetch、pull、push、cloneが失敗する

リモートのURLと認証のプロンプトを確認してください。SSHのリモートの場合は、対応する公開鍵がGitホスティングサービスに登録されていること、秘密鍵をSSHの環境から使えることを確認します。[SSH鍵](/getting-started/ssh-keys/)をご覧ください。

Global Settings → **Security / Privacy**では、許可するGitの転送プロトコルを設定できます。GitCometは、submoduleの操作を実行する前に、リポジトリを信頼するかどうかを尋ねることもあります。操作がブロックされたときは、プロンプトと対象のリポジトリを確認してください。

Pullが無効になっている場合は、ツールチップを確認し、現在のbranchに、名前の付いたリモート上のfetch済みのupstreamがあるかを調べてください。同じ名前のリモートbranchがあるだけでは足りません。[pull](/getting-started/git-concepts/fetch-pull-and-push/#pull)をご覧ください。

自動fetchが失敗したときは、**Pull**のドロップダウンを開くと理由を確認できます。自動fetchでは認証のプロンプトは表示されません。**Fetch all**を使ってサインインを済ませ、一時停止したリモートを再開してください。[自動fetch](/getting-started/git-concepts/fetch-pull-and-push/#automatic-fetch)をご覧ください。

Gitのコマンドは、出力も進行もないまま300秒が過ぎるとタイムアウトします。転送が続いている間は、それより長く実行できます。この制限を変えるには、GitCometの起動に使う環境で`GITCOMET_GIT_COMMAND_TIMEOUT_SECS`を設定します。**Git activity**を開くと、コマンド、最後の進行状況、記録された出力を確認できます。**Stop**は操作をキャンセルしますが、すでに終わった作業は元に戻しません。

## WSLのリポジトリの変更が表示されない

`\\wsl.localhost\`や`\\wsl$\`などのWSLの共有を通して開いたリポジトリについては、Windowsはファイルの変更を通知できません。GitCometは、ウィンドウがフォーカスを取り戻したときに、これらのリポジトリの変更を確認します。変更されたファイルの一覧には、斜線の入った目のアイコンと、すぐに確認するための**Refresh**ボタンが表示されます。

## 背後のタブを選ぶと再読み込みされる

メモリと開いているファイルの数を抑えるため、各ウィンドウは、アクティブなリポジトリと、最近使った2つの非アクティブなタブをすぐに使える状態に保ちます。それ以外のタブは読み込んだデータを解放し、もう一度選んだときに読み込み直します。選択、表示位置、開いているドキュメントはそのまま残ります。pull、push、commitなどの操作が実行中のタブは、終わるまで読み込まれたままです。

システムのファイル記述子が足りなくなると（"Too many open files"）、GitCometは非アクティブなタブを30秒間解放し、アクティブなタブを開き直します。GitCometは起動時に、システムのハードリミットの範囲内で、開けるファイル数の上限を8192に向けて引き上げます。大きなリポジトリをたくさん開いていてエラーが続く場合は、タブをいくつか閉じるか、セッションのハードリミットを引き上げてください。

## 間違ったbranchをmergeした後にAbort mergeが見つからない

**Abort merge**は、mergeの進行中に**MERGING**の横に表示されます。fast-forwardを含め、conflictなしで完了したmergeには、中止するものが残っていません。merge前に現在のbranchが指していたcommitを右クリックしてresetのモードを選ぶか、そのcommitから新しいbranchを作成してください。ローカルの編集がある場合や、mergeをすでにpushした場合は特に、resetの前に[mergeの中止と取り消し](/getting-started/undoing-a-merge/)をご覧ください。

## mergeの結果を保存できない

結果に未解決のconflictが残っている間、merge画面では保存できません。`Shift+F2` / `Shift+F3`で残りのconflictを探し、使う側を選ぶか出力を編集してから保存します。リポジトリ内では、**Save & stage**を使うと、Gitでもそのファイルが解決済みになります。[対話的なconflictの解決](/diff-and-merge-tools/#interactive-conflict-resolution)をご覧ください。

## commit署名のバッジが表示されない

Global Settings → **Git log** → **Verify commit signatures**をオンにしてください。検証がオフの間、**Executables**では**GPG**と**ssh-keygen**が**Not checked**と表示されます。署名の形式に合った検証プログラムがインストールされ、署名者の公開鍵を使えることを確認してください。検証プログラムの設定、バッジの意味、キャッシュされた結果の更新方法は、[commit署名のバッジ](/getting-started/git-concepts/history-and-head/#commit-signature-badges)をご覧ください。

## Difftasticで行単位の差分が表示される

Difftasticがファイルを比較できないとき、ビューアーは行単位のエンジンに切り替わり、理由を表示します。原因には、未対応の言語、構文解析エラー、1 MBを超えるソース、5秒を超える比較などがあります。ほかのファイルでは、Difftasticの設定がそのまま使われます。[Difftasticによる構文を考慮した差分](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic)をご覧ください。

## カスタムテーマが表示されない

`.json`のバンドルを[ユーザーテーマのディレクトリ](/themes/custom-themes/#theme-file-location)に置き、`"schema_version": 2`を宣言し、組み込みのテーマと重ならないファイル名とテーマキーを付けてください。Global Settings → **Appearance**には、読み込まれなかったファイルとテーマが、パスと理由とともに表示されます。組み込みテーマが増えたため、`github.json`、`nord.json`、`catppuccin.json`、`eldritch.json`などのファイル名は予約されています。重なるカスタムファイルは名前を変え、テーマに固有のキーを付けてください。[テーマの検証](/themes/custom-themes/#overrides-and-validation-behavior)をご覧ください。

## 再現できる問題の報告

[GitHubのissue](https://github.com/Auto-Explore/GitComet/issues)に、GitCometのバージョン、オペレーティングシステム、Gitのバージョン、インストール方法、正確なエラー、再現手順を書いてください。予期せず終了した場合は、[クラッシュレポートとログファイル](/troubleshooting/crash-reports/)を使います。
