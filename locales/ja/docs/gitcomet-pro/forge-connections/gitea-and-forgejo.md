---
title: "GiteaとForgejo"
description: "ブラウザーでのサインインまたはアクセストークンで、GitComet ProをGitea、Forgejo、Codeberg、自分のサーバーに接続する方法です。機能ごとに必要なトークンの権限と、トークンの作成場所も紹介します。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 5
origin: ai
---

GitComet Proは、**gitea.com**、**Codeberg**、自分のサーバーを含む**Gitea**と**Forgejo**に対応しています。プルリクエストのレビュー、承認または変更の依頼、merge、ラベルの管理ができます。Exploreでは、Gitea 1.25またはForgejo 15以降でワークフローを手動で開始できます。再実行に対応しているのはGitea 1.26以降です。Forgejoで再実行するには、ホスティングサービス上でその実行を開いてください。[ホスティングサービスの対応表](../../forge-support-matrix/)

| お使いのサーバー | 使うもの |
| --- | --- |
| gitea.comまたはcodeberg.org | ブラウザーでのサインイン、またはアクセストークン |
| 自分のGiteaまたはForgejoサーバー | [アクセストークン](#create-an-access-token) |

## ブラウザーでのサインイン

1. Global Settings（macOSでは`Cmd+,`、WindowsとLinuxでは`Ctrl+,`）を開き、**Forge connections**を選びます。
2. **Create connection**を選び、次に**Gitea / Forgejo**を選びます。
3. **Gitea.com**または**Codeberg**を選び、接続ボタンを選びます。ブラウザーでサインインページが開きます。サインインして、GitComet Proを承認します。
4. GitComet Proに戻ります。接続が保存され、リポジトリの一覧が表示されます。

gitea.comでは、GitComet Proは`read:user`、`read:organization`、`write:repository`、`write:issue`を求めます。これは、下に示すトークンの権限に、所属する組織の読み取りアクセスを加えたものです。Codebergでは、アカウント全体を一度に承認します。

接続ボタンが無効で、フォームに**Browser sign-in is unavailable for this host in this build**と表示される場合、このビルドにはそのサービス用の登録済みアプリがありません。代わりに[アクセストークン](#create-an-access-token)を使ってください。

## アクセストークンの作成

1. サーバーで**Settings → Applications**（`https://<server>/user/settings/applications`）を開きます。GitComet Proでは、サーバーのアドレスを入力した後に**Create token in browser**を選ぶと、このページが開きます。
2. **Generate New Token**に、`GitComet Pro`などの名前を入力します。
3. **Repository and Organization Access**で**All (public, private, and limited)**を選びます。**Public only**では、自分や所属する組織のプライベートリポジトリがトークンから見えません。
4. 次のセクションにある権限を設定します。ほかの行はすべて**No Access**のままにします。
5. **Generate Token**を選び、すぐにトークンをコピーします。サーバーに表示されるのは1回だけです。

ページに**You must select at least one permission to create a token**と表示される場合、**No Access**より上に設定された行がまだありません。

### トークンの権限

| 権限 | アクセス | GitComet Proでの用途 |
| --- | --- | --- |
| **repository** | **Read and Write** | リポジトリの一覧表示と、プルリクエスト、ファイル、commit、branch、tag、commitのステータスの読み取り。書き込みアクセスは、プルリクエストの作成、編集、merge、レビューの送信と却下、レビュー担当への依頼、お使いのバージョンで利用できるActionsの操作に使います。 |
| **issue** | **Read and Write** | issue、プルリクエストの会話、タイムライン、ラベルの読み取り。書き込みアクセスは、コメント、ラベル、購読、そして対応しているバージョンでは添付ファイルに使います。Giteaはプルリクエストの会話をissueとして扱うため、**repository**と一緒にこの権限も必要です。 |
| **user** | **Read** | 接続時にトークンがどのアカウントのものかを特定し、自分のコメントとレビューに印を付けます。 |

次の権限は、必要な場合だけ追加してください。

- **organization: Read and Write**：ローカルのリポジトリを、組織が所有する新しいリポジトリとして公開します。自分のアカウントに公開する場合は不要です。

使う機能が少なければ、権限をさらに絞れます。

- **閲覧のみ：** **repository: Read**、**issue: Read**、**user: Read**。プルリクエスト、会話、Actionsの実行を見られますが、何かを変更する操作はすべて、サーバーの権限エラーで失敗します。

GitComet Proは、**activitypub**、**misc**、**notification**、**package**を使いません。**No Access**のままにしてください。

トークンの権限が、サーバーでの自分の権限を超えることはありません。ブラウザーでmergeできないプルリクエストは、**repository: Read and Write**を持つトークンでもmergeできません。

各権限の範囲については、Forgejoの[アクセストークンのスコープ](https://forgejo.org/docs/latest/user/authentication/token-scope/)とCodebergの[アクセストークンの生成](https://docs.codeberg.org/advanced/access-token/)をご覧ください。

## トークンでの接続

1. **Forge connections**で**Create connection**、**Gitea / Forgejo**、**Use a token**の順に選びます。
2. フォームに入力します。
   - **Instance URL (HTTPS)：** `https://git.example.com`のような、サーバーのアドレス。ホスト型サービスの場合は、`https://gitea.com`または`https://codeberg.org`を入力します。
   - **Personal / API / access token：** トークンを貼り付けます。
   - **Repository URL (optional)：** 空欄のままにします。
3. **Connect with token**を選びます。

GitComet Proは、トークンが誰のものかをサーバーに問い合わせて確認し、オペレーティングシステムのキーチェーンに保存します。トークンがデバイスの外に出るのは、お使いのサーバーに送られるときだけです。

接続が保存されると、**Repository access**の一覧にリポジトリが表示されます。GitComet Proで使いたいリポジトリをそれぞれ選ぶと、このデバイスで承認されます。

## トークンの有効期限が切れたとき、削除されたとき

削除されたトークンはサーバーに拒否され、接続に**Reconnect required**と表示されます。次の手順で直します。

1. 同じ権限で新しいトークンを生成します。
2. GitComet Proで接続のメニューを開き、**Reconnect**を選びます。
3. **Use a token**を選び、新しいトークンを貼り付けて、**Reconnect with token**を選びます。
4. リポジトリをもう一度承認します。接続し直すと承認は消えます。

## トラブルシューティング

**トークンがすぐに拒否される。** **user**が**Read**に設定されているか確認してください。これがないと、GitComet Proはトークンの所有者を特定できません。

**「Connected, but repositories could not be loaded.」** トークンに**repository**へのアクセスがありません。**repository**を**Read**以上に設定してから、**Refresh repositories**を選んでください。

**プライベートリポジトリが見つからない。** トークンが**Public only**で作成されています。**All (public, private, and limited)**で作成し、接続し直してください。

**プルリクエストは読み込まれるが、会話が空、またはコメントできない。** トークンに**issue**がないか、コメントには**Read and Write**が必要なのに**Read**になっています。

**merge、レビュー、ワークフローの実行に失敗する。** トークンに**repository: Read**しかありません。**Read and Write**で作成し、接続し直してください。

**組織への公開に失敗する。** トークンには**organization: Read and Write**が、アカウントにはその組織でリポジトリを作成する権限が必要です。
