---
title: "GitComet Proの最初の一歩"
navTitle: "最初の一歩"
description: "GitComet Proのプランを選び、無料版と並べてインストールし、コンピューターをアカウントに接続して、GitComet Proを最新の状態に保つ方法を説明します。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 2
origin: ai
---

GitComet Proを使うには、アカウントとライセンス、そして使うコンピューターごとに一度だけ行う接続が必要です。アカウント、ライセンス、デバイス、ダウンロードは、[pro.gitcomet.dev/app](https://pro.gitcomet.dev/app)のアカウントアプリで管理します。

## プラン

| プラン | 対象 | 支払い方法 |
| --- | --- | --- |
| **個人ライセンス** | 個人の作業にも仕事にも使える、自分の作業用。 | 月払いまたは年払いのサブスクリプション。 |
| **組織ライセンス** | チーム。請求書は1通で、シートは自分で管理します。 | シート単位の月払いまたは年払いのサブスクリプション。1回の購入につき2〜500シート。 |
| **早期アクセスライセンス（Early Access License）** | 早期アクセスの招待コードを持っている方。提供期間中のみ。 | 1回限りの支払い。 |

現在の価格は[価格ページ](https://pro.gitcomet.dev/)に掲載しています。どのプランでも、GitComet Proのすべての機能を使えます。1つのアカウントに接続できるコンピューターは5台までです。[このコンピューターの接続](#connect-this-computer)をご覧ください。

月払いのサブスクリプションは、年払いに切り替えられます。**Licence & billing**で**Switch to yearly**を選びます。組織ライセンスの場合は**Organisation → Seats & billing**で選びます。年払いの価格は次回の更新から適用され、切り替え時には請求されません。それまでは切り替えを取り消せます。

組織ライセンスでは、組織の管理者がアカウントアプリの**Organisation → Invitations**からメンバーを招待します。招待を受け入れたメンバーは、それぞれ1シートを使い、自分のアカウントでサインインします。シートと請求は**Organisation → Seats & billing**にあります。

## アカウントの作成とライセンスの購入

1. [pro.gitcomet.dev](https://pro.gitcomet.dev/)を開き、アカウントを作成します。
2. メールアドレスを確認します。確認が済むまで、ライセンスの購入もコンピューターの接続もできません。
3. プランを選び、支払いを完了します。ライセンスが**Licence & billing**に表示されます。

アカウントのセキュリティ設定で、認証アプリまたはパスキーによる2要素目の認証を追加することをおすすめします。ライセンスと請求情報を保護できます。

## ダウンロードとインストール

アカウントアプリで**Download**を開き、お使いのコンピューター用のものを選びます。ダウンロードリンクは10分で期限切れになります。ダウンロードしたファイルを検証できるように、ページにはファイルごとのSHA-256チェックサムが表示されます。

| プラットフォーム | パッケージ |
| --- | --- |
| Linux x86-64とARM64 | `.deb`、`.rpm`、または`.tar.gz` |
| macOS（AppleシリコンとIntel） | `.dmg` |
| Windows x86-64とARM64 | `.msi` |

GitComet Proは無料版と並べてインストールされます。2つのアプリ、設定、クラッシュログは別々に保存されます。無料版が`gitcomet`を使う場所で、GitComet Proは`gitcomet-pro`を使います。Linuxのパッケージ名は`gitcomet-pro`で、`gitcomet`と競合しません。

### システム要件

- macOS 13以降。
- 無料版と同じく、`git` 2.53以降。[インストール](/installation/#requirements)をご覧ください。
- コンピューターの接続と、ときどき行われるライセンスの更新のためのインターネット接続。

## GitCometの設定の引き継ぎ

GitComet Proを初めて起動したときに無料版の設定が見つかると、**Import your GitComet settings?**と尋ねられます。**Import settings**を選ぶと、リポジトリの一覧、ウィンドウのレイアウト、テーマがコピーされます。最初から始める場合は**Skip**を選びます。

インポートはコピーするだけで、何も移動しません。無料版のGitCometは元のままで、GitComet Proがそのファイルに書き込むことはありません。ライセンス、デバイスの識別情報、認証情報はインポートされません。尋ねられるのは一度だけです。

## このコンピューターの接続

ライセンスのあるアカウントにコンピューターを接続するまで、GitComet Proにはリポジトリの代わりに**Sign in to GitComet Pro**が表示されます。

1. **Connect this machine**を選びます。GitComet Proがブラウザーで[pro.gitcomet.dev/app/device](https://pro.gitcomet.dev/app/device)を開き、8文字のコードを表示します。
2. 求められた場合は、ブラウザーでアカウントにサインインします。GitComet Proに表示されたコードを入力するか、すでに入力されていることを確認して、**Connect device**を選びます。コードの有効期間は10分です。
3. GitComet Proに戻ります。ライセンスが確認され、リポジトリが開きます。

GitComet Proがパスワードを尋ねることはありません。接続はGlobal Settings（macOSでは`Cmd+,`、WindowsとLinuxでは`Ctrl+,`）→ **Account**に表示され、**Sign out**もそこにあります。

1つのアカウントに接続できるコンピューターは5台までです。6台目を接続すると、最も長く使っていないコンピューターの接続が解除されます。自分で接続を解除するには、アカウントアプリで**Devices**を開き、**Revoke**を選びます。

## ライセンスの確認とオフラインでの作業

GitComet Proは、バックグラウンドでライセンスを確認し、自動的に更新します。Global Settings → **Account**に、ライセンスの種類と前回更新した日時が表示されます。更新に失敗し続けると、パネルに残り時間とともに**Renewing**と表示されます。

ライセンスは、期限が切れるまでオフラインでも使えます。

- サブスクリプションは、最後の確認から最長3日間
- 早期アクセスライセンスは、最後の確認から最長90日間

サブスクリプションの支払いに失敗した場合も、支払いを再試行している間、ライセンスはさらに3日間使えます。

GitComet Proがライセンスを使えない場合は、理由が表示されます。

| メッセージ | 対処方法 |
| --- | --- |
| **No licence on this account** | ライセンスを購入するか、空きシートのある組織への招待を受け入れてから、**Open account**を選ぶか、もう一度確認します。 |
| **Licence expired** | ライセンスの期限が切れ、更新できませんでした。インターネットに接続して**Retry now**を選びます。 |
| **Licence refused** | このコンピューターでライセンスを検証できませんでした。もう一度サインインして、新しいライセンスを取得してください。 |
| **Offline** | GitComet Proに接続できず、保存済みのライセンスもありません。インターネットに接続して**Retry now**を選びます。 |

## 更新

GitComet Proは、コンピューターがサインインしている間、1日に1回新しいバージョンを確認します。新しいバージョンがあると下部のバーに表示され、Global Settings → **Account** → **Updates**に新しいバージョンと**Download**ボタンが表示されます。**Check now**ですぐに確認できます。

**Download**の進行状況はカードに表示され、**Cancel**で中止できます。GitComet ProはパッケージのSHA-256チェックサムを確認してから**Open package**を表示します。インストーラーを実行すると更新が完了します。

Linuxの`.tar.gz`でインストールした場合は、その場で更新されます。**Replace binaries**に、置き換えるフォルダーとファイルが表示されます。内容を確認してから**Replace binaries**を選びます。**Restart now**を選ぶと、新しいバージョンが起動します。以前の実行ファイルは、同じ場所に`gitcomet-pro.previous`として残ります。**Later**を選ぶと、下部のバーに**Restart to finish updating**と表示されます。

## アンインストール

先に、Global Settings → **Account**でサインアウトするか、アカウントアプリの**Devices**でコンピューターの接続を取り消します。これで、5台のコンピューターに数えられなくなります。その後、アプリを削除します。

- **Linux：**`sudo apt remove gitcomet-pro`または`sudo dnf remove gitcomet-pro`を実行します。`.tar.gz`でインストールした場合は、展開したフォルダーを削除します。
- **macOS：**GitComet Proを「アプリケーション」からゴミ箱に移動します。
- **Windows：** **Settings → Apps → Installed apps**からGitComet Proをアンインストールします。

GitComet Proを削除しても、無料版とその設定には影響しません。ホスティングサービスの認証情報は、それぞれの接続を削除するまでOSのキーチェーンに残ります。[ホスティングサービスとの接続](../forge-connections/#reconnect-disable-or-remove-a-connection)をご覧ください。
