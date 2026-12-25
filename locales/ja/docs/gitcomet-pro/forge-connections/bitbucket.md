---
title: "Bitbucket"
description: "スコープ付きのAtlassian APIトークンでGitComet ProをBitbucket Cloudに、またはHTTPアクセストークンでBitbucket Data Centerに接続する方法です。機能ごとに必要なスコープと、トークンの作成場所も紹介します。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 4
origin: ai
---

GitComet Proは、**Bitbucket Cloud**（`bitbucket.org`）と**Bitbucket Data Center**に対応しています。どちらでも、プルリクエストのレビュー、承認、変更の依頼、mergeができます。CloudとData Center 8.0以降では、Exploreにレビューのタスクが表示されます。Cloudでは、Bitbucket Pipelinesの状況の確認、開始、停止ができます。Data Centerでは、commitのビルドステータスを読み取り、ジョブとログについては外部のCIサービスを開けます。[ホスティングサービスの対応表](../../forge-support-matrix/)

Bitbucketにはトークンでのみ接続できます。ブラウザーでのサインインはありません。アプリパスワードには対応していません。

| お使いのサーバー | トークン |
| --- | --- |
| Bitbucket Cloud (bitbucket.org) | [スコープ付きのAtlassian APIトークン](#create-an-api-token-with-scopes) |
| Bitbucket Data Center | [HTTPアクセストークン](#bitbucket-data-center) |

## スコープ付きのAPIトークンの作成

Bitbucket Cloudのトークンは、BitbucketではなくAtlassianアカウントで作成します。そこには**Create API token**と**Create API token with scopes**の2つのボタンがあります。必ず**Create API token with scopes**を選んでください。BitbucketのAPIとGitが受け付けるのはスコープ付きのトークンだけなので、スコープのないトークンでは接続に失敗します。

1. [id.atlassian.com/manage-profile/security/api-tokens](https://id.atlassian.com/manage-profile/security/api-tokens)を開きます。Bitbucketからは、アバターを選び、**Account settings**、**Security**タブ、**Create and manage API tokens**の順に進みます。

   GitComet Proでは、**Create token in browser**でこのページが開きます。
2. **Create API token with scopes**を選びます。
3. `GitComet Pro`などの名前と有効期限を入力し、**Next**を選びます。トークンの有効期限が切れたら、新しいトークンを作成して接続し直します。
4. アプリとして**Bitbucket**を選び、**Next**を選びます。
5. 次のセクションにあるスコープを選択し、**Next**を選びます。
6. トークンの内容を確認し、**Create token**を選びます。すぐにコピーしてください。Atlassianに表示されるのは1回だけです。

Atlassianは、同じ手順を[APIトークンの作成](https://support.atlassian.com/bitbucket-cloud/docs/create-an-api-token/)で説明しています。

### トークンのスコープ

Bitbucketのスコープは、互いを含みません。`write`スコープに`read`は含まれず、プルリクエストのスコープではリポジトリのコードにアクセスできないため、表のスコープをすべて選択してください。

| 範囲 | GitComet Proでの用途 |
| --- | --- |
| `read:user:bitbucket` | 接続時にトークンがどのアカウントのものかを特定し、自分のコメントとレビューに印を付けます。 |
| `read:repository:bitbucket` | ワークスペースのリポジトリの一覧表示、リポジトリでの自分の権限の確認と、branch、ファイル、差分、mergeの基点、commitのステータスの読み取り。 |
| `read:pullrequest:bitbucket` | プルリクエストと、そのcommit、変更されたファイル、コメント、タスクの読み取り。コメントの追加、スレッドの解決、タスクの管理にも使います。 |
| `write:pullrequest:bitbucket` | プルリクエストの作成と編集、レビュー担当の追加、承認または変更の依頼、mergeまたは却下。 |
| `read:pipeline:bitbucket` | パイプラインの実行、ステップ、ログの読み取り。 |
| `write:pipeline:bitbucket` | パイプラインの開始と停止。**Run again**は、前回の実行に入力がなかったことがGitCometにわかっている場合に、同じcommitで新しいパイプラインを開始します。 |

次のスコープは、必要な場合だけ追加してください。

- `admin:repository:bitbucket`：ローカルのリポジトリを、Bitbucket Cloudの新しいリポジトリとして公開します。ほかの機能には必要ありません。

使う機能が少なければ、権限をさらに絞れます。

- **閲覧のみ：** ユーザー、リポジトリ、プルリクエストの3つの`read:`スコープ。パイプラインも見る場合は`read:pipeline:bitbucket`を追加します。プルリクエストの閲覧とコメント、パイプラインの表示はできますが、承認、merge、パイプラインの実行はBitbucketの権限エラーで失敗します。
- **パイプラインなし：** パイプラインの2つのスコープを選択しません。プルリクエストの機能は引き続き動作し、パイプラインの画面にはBitbucketの権限エラーが表示されます。

GitComet Proには、ワークスペース、プロジェクト、issue、Webhook、スニペット、ランナー、SSH鍵、GPG鍵のスコープも、`delete:`スコープも必要ありません。各スコープの詳細は、Atlassianの[APIトークンの権限](https://support.atlassian.com/bitbucket-cloud/docs/api-token-permissions/)をご覧ください。

トークンの権限が、Bitbucketでの自分の権限を超えることはありません。ブラウザーでmergeできないプルリクエストは、`write:pullrequest:bitbucket`を持つトークンでもmergeできません。

### 同じトークンをHTTPS経由のGitに使う

GitComet Proは、このトークンをGitには使いません。fetch、pull、pushは、自分のGitの設定で動作します。APIトークンを使ってHTTPS経由でpushしたい場合、Bitbucketではそのトークンに`read:repository:bitbucket`と`write:repository:bitbucket`が必要です。別のトークンを使うことも、代わりにSSHを使うこともできます。[Gitホスティングサービス用のSSH鍵](/getting-started/ssh-keys-for-git-hosts/#bitbucket)をご覧ください。

## トークンでの接続

1. Global Settings（macOSでは`Cmd+,`、WindowsとLinuxでは`Ctrl+,`）を開き、**Forge connections**を選びます。
2. **Create connection**、**Bitbucket**、**Use a token**の順に選びます。
3. フォームに入力します。
   - **Instance URL (HTTPS)：** bitbucket.orgの場合は空欄のままにします。
   - **Organisation or workspace：** ワークスペースID。`https://bitbucket.org/<workspace>/<repository>`のパスの最初の部分です。
   - **Email or server username (optional)：** Atlassianアカウントのメールアドレス。スコープ付きのAPIトークンは、作成したアカウントのメールアドレスと組み合わせて使うため、メールアドレスがないと機能しません。このフィールドが空欄の場合、GitComet Proはトークンだけをベアラートークンとして送信します。
   - **Personal / API / access token：** トークンを貼り付けます。
   - **Repository URL (optional)：** 空欄のままにします。
4. **Connect with token**を選びます。

GitComet Proは、トークンが誰のものかをBitbucketに問い合わせて確認し、オペレーティングシステムのキーチェーンに保存します。トークンがデバイスの外に出るのは、Bitbucketに送られるときだけです。

接続が保存されると、**Repository access**の一覧に、ワークスペースのリポジトリのうち自分がメンバーになっているものが表示されます。GitComet Proで使いたいリポジトリをそれぞれ選ぶと、このデバイスで承認されます。

## Bitbucket Data Center

Bitbucket Data Centerでは、自分のサーバーで作成した**HTTPアクセストークン**を使います。

1. Bitbucket Data Centerでアバターを選び、**Manage account → HTTP access tokens**に進んで**Create token**を選びます。アドレスは`https://<server>/plugins/servlet/access-tokens/manage`で、GitComet Proの**Create token in browser**で開けます。
2. 名前を入力し、権限を設定します。
   - **Project permissions：** **Read**。
   - **Repository permissions：** **Write**。プルリクエストへのコメント、承認、mergeに使います。閲覧だけなら**Read**で十分です。
3. 有効期限を設定して**Create**を選びます。すぐにトークンをコピーしてください。
4. GitComet Proで**Use a token**を選び、次の内容を入力します。
   - **Instance URL (HTTPS)：** `https://bitbucket.example.com`のような、サーバーのアドレス。
   - **Organisation or workspace：** 空欄のままにします。
   - **Email or server username (optional)：** 空欄のままにします。HTTPアクセストークンは単独で送信されます。
   - **Personal / API / access token：** トークンを貼り付けます。
   - **Repository URL：** 自分のリポジトリのいずれかのclone用URL。Data Centerのトークンは所有者を特定できないため、GitComet Proは代わりにこのリポジトリでトークンを確認します。リポジトリを確認しても、承認したことにはなりません。

Data Centerでは、先にサーバーでリポジトリを作成してください。GitComet Proの**Publish repository**操作は、Bitbucket Cloudで利用できます。

Atlassianは、トークンのページを[HTTPアクセストークン](https://confluence.atlassian.com/bitbucketserver/http-access-tokens-939515499.html)で説明しています。

## トークンの有効期限が切れたとき

有効期限が切れたトークンや失効したトークンはBitbucketに拒否され、接続に**Reconnect required**と表示されます。次の手順で直します。

1. 同じスコープまたは権限で新しいトークンを作成します。
2. GitComet Proで接続のメニューを開き、**Reconnect**を選びます。
3. **Use a token**を選び、新しいトークンを貼り付けて、**Reconnect with token**を選びます。
4. リポジトリをもう一度承認します。接続し直すと承認は消えます。

## トラブルシューティング

**トークンがすぐに拒否される。** **Create API token with scopes**で作成し、アプリに**Bitbucket**を選んだこと、**Email or server username**がトークンを作成したAtlassianアカウントのメールアドレスであること、有効期限が切れていないことを確認してください。

**「Connected, but repositories could not be loaded.」** トークンは有効ですが、リポジトリを一覧表示できません。トークンに`read:repository:bitbucket`があり、ワークスペースIDが正しいことを確認してから、**Refresh repositories**を選んでください。

**プルリクエストは読み込まれるが、差分やファイルが空になる。** トークンに`read:pullrequest:bitbucket`はありますが、`read:repository:bitbucket`がありません。プルリクエストのスコープには、リポジトリのコードは含まれません。

**承認やmergeに失敗する。** トークンに`write:pullrequest:bitbucket`がないか、branchの制限により、対象のbranchへのmergeがアカウントに許可されていません。

**パイプラインが読み込まれない、またはパイプラインの実行に失敗する。** トークンに`read:pipeline:bitbucket`がないか、実行と停止に必要な`write:pipeline:bitbucket`がありません。

**新しいリポジトリの公開に失敗する。** トークンには`admin:repository:bitbucket`が、アカウントにはワークスペースでリポジトリを作成する権限が必要です。
