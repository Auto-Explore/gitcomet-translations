---
title: "GitHub"
description: "GitComet Proを、github.com、データ所在地を指定したGitHub Enterprise Cloud（GHE.com）、またはGitHub Enterprise Serverに接続する方法です。機能ごとに必要なきめ細かい権限と、GHE.comのアドレスの形式も紹介します。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 2
origin: ai
---

GitComet Proは、**github.com**、**データ所在地を指定したGitHub Enterprise Cloud**（`.ghe.com`で終わるアドレス）、**GitHub Enterprise Server**に対応しています。接続方法は、どれを使っているかで決まります。

| お使いのGitHub | アドレス | 使うもの |
| --- | --- | --- |
| github.com（そこでホストされているEnterprise Cloudの組織を含む） | `github.com` | ブラウザーでのサインイン、または[個人用アクセストークン](#create-a-fine-grained-token) |
| データ所在地を指定したGitHub Enterprise Cloud（GHE.com） | `SUBDOMAIN.ghe.com`（例：`octocorp.ghe.com`） | [個人用アクセストークン](#connect-to-ghe-com)。GitComet Pro 1.0.6以降が必要です。 |
| GitHub Enterprise Server | 自分のサーバーのアドレス | 個人用アクセストークン。[対応バージョン](../../forge-support-matrix/#opening-a-private-pull-request-on-github-enterprise-server)をご覧ください。 |

どれを使っているかわからない場合は、ブラウザーでリポジトリのアドレスを確認してください。`https://github.com/`で始まる場合は、会社がGitHub Enterpriseを契約していてもgithub.comです。`.ghe.com`で終わる場合は、[GHE.comへの接続](#connect-to-ghe-com)の手順に従ってください。

## ブラウザーでのサインイン

ブラウザーでのサインインを使えるのはgithub.comだけです。

1. Global Settings（macOSでは`Cmd+,`、WindowsとLinuxでは`Ctrl+,`）を開き、**Forge connections**を選びます。
2. **Create connection**、**GitHub**、**Connect GitHub**の順に選びます。
3. GitComet Proにコードが表示されます。準備ができたらGitHubを開き、コードを入力して、GitComet Proを承認します。
4. GitComet Proに戻ります。接続が保存され、リポジトリの一覧が表示されます。

GitHub Appのアクセスとローカルの承認は別のものです。**Choose repositories on GitHub**はアプリがアクセスできるリポジトリを変更するもので、このデバイスでの承認はそれぞれのリポジトリに必要です。

## きめ細かい権限のトークンの作成

きめ細かい権限の個人用アクセストークンは、選択したリポジトリと権限に限定されます。GitComet Proでは、github.com、GHE.com、そしてこのトークンを提供しているGitHub Enterprise Serverのリリースで使えます。

1. GitComet Proで**Create connection**、**GitHub**、**Use a token**の順に選びます。GHE.comまたはGitHub Enterprise Serverの場合は、先に**Instance URL (HTTPS)**にアドレスを入力します。
2. **Create token in browser**を選びます。そのアドレスで、GitHubの**New fine-grained personal access token**ページが開きます。GitHubのプロフィール画像から**Settings → Developer settings → Personal access tokens → Fine-grained tokens**と進んでも開けます。
3. `GitComet Pro`などの名前と、有効期限を入力します。
4. **Resource owner**で、リポジトリを所有するアカウントまたは組織を選びます。きめ細かい権限のトークンでアクセスできるのは、1つの所有者のリポジトリだけです。組織によっては、トークンが有効になる前に所有者の承認が必要です。
5. **Repository access**で**All repositories**または**Only select repositories**を選びます。
6. **Permissions → Repository permissions**で、次のセクションにある権限を設定します。ほかの行はすべて**No access**のままにします。
7. **Generate token**を選び、すぐにトークンをコピーします。GitHubに表示されるのは1回だけです。

### トークンの権限

| リポジトリ権限 | アクセス | GitComet Proでの用途 |
| --- | --- | --- |
| **Metadata** | **Read-only** | リポジトリの一覧表示と設定の読み取り。GitHubが自動的に選択します。 |
| **Contents** | **Read and write** | ファイル、commit、branch、差分の読み取り。書き込みアクセスは、merge、プルリクエストのbranchの更新、提案された変更の適用、merge済みのプルリクエストのbranchの削除に使います。 |
| **Pull requests** | **Read and write** | プルリクエスト、レビュー、レビュースレッドの一覧表示と表示。書き込みアクセスは、プルリクエストの作成と編集、コメント、レビュー、ラベル、レビュー担当への依頼に使います。 |
| **Issues** | **Read and write** | issue、ラベル、担当者の一覧表示と表示。書き込みアクセスは、issueの作成、編集、クローズと、コメント、ラベル、担当者に使います。 |
| **Actions** | **Read and write** | ワークフロー、実行、ジョブ、ログ、成果物の一覧表示。書き込みアクセスは、実行の開始、再実行、キャンセルに使います。 |
| **Commit statuses** | **Read-only** | ほかのサービスがプルリクエストのcommitについて報告したステータスの表示。 |

次の権限は、必要な場合だけ追加してください。

- **Workflows: Read and write**：GitComet Proから行う変更が`.github/workflows`にあるファイルに及ぶ場合に必要です。たとえば、提案された変更をワークフローに適用する場合です。これがないと、GitHubはその変更を拒否します。
- **Administration: Read-only**：レビュー担当を依頼するときに、リポジトリのチームを候補として表示します。なくても、チーム名を自分で入力できます。
- **Administration: Read and write**：さらに、ローカルのリポジトリをGitHubの新しいリポジトリとして公開できます。

使う機能が少なければ、権限をさらに絞れます。

- **閲覧のみ：** **Contents**、**Pull requests**、**Issues**、**Actions**を**Read-only**に設定します。プルリクエスト、issue、実行を見られますが、何かを変更する操作はすべて、GitHubの権限エラーで失敗します。

トークンの権限が、GitHubでの自分の権限を超えることはありません。ブラウザーでmergeできないプルリクエストは、**Contents: Read and write**を持つトークンでもmergeできません。

### きめ細かい権限のトークンでのチェック

GitHubは、きめ細かい権限の個人用アクセストークン向けの**Checks**権限を提供していないため、このトークンでのチェックの実行の要求を拒否します。GitComet Pro 1.0.6以降は、代わりに**Actions**権限を使ってプルリクエストのチェックを読み取ります。

- **GitHub Actionsのジョブ**は、ほかのトークンの場合と同じように、状態、所要時間、ログとともに**Checks**タブに表示されます。
- **commitのステータス**は、これまでどおり表示されます。
- コードスキャンやデプロイのサービスなど、**ほかのGitHub Appのチェック**は一覧表示できません。プルリクエストにそうしたチェックがある場合は、**Checks**タブにその旨が表示されます。
- Reviewの**チェックのアノテーション**は利用できません。

ほかのアプリのチェックやアノテーションが必要な場合は、代わりに[従来型のトークン](#use-a-classic-token)で接続してください。

GitComet Pro 1.0.5以前では、きめ細かい権限のトークンを使うと、**Checks**タブにエラーが表示されます。

## 従来型のトークンの使用

**personal access token (classic)**は、組織またはエンタープライズが従来型のトークンを許可していれば使えます。**Settings → Developer settings → Personal access tokens → Tokens (classic)**で、次のスコープを選んで作成します。

| 範囲 | GitComet Proでの用途 |
| --- | --- |
| `repo` | アカウントがアクセスできるすべてのリポジトリについて、チェックの実行を含む、[権限の表](#token-permissions)にあるすべて。 |
| `workflow` | `.github/workflows`にあるファイルの変更。必要な場合だけ追加してください。 |

組織がSAMLシングルサインオンを使っている場合は、GitHubでトークンの横にある**Configure SSO**を選び、その組織に対してトークンを承認します。承認するまで、GitHubはその組織のリポジトリをトークンから隠します。

## トークンでの接続

1. **Forge connections**で**Create connection**、**GitHub**、**Use a token**の順に選びます。
2. フォームに入力します。
   - **Instance URL (HTTPS)：** github.comの場合は空欄のままにします。GHE.comの場合は、`https://octocorp.ghe.com`のように、エンタープライズのアドレスを入力します。GitHub Enterprise Serverの場合は、サーバーのアドレスを入力します。
   - **Personal / API / access token：** トークンを貼り付けます。
   - **Repository URL (optional)：** 空欄のままにします。
3. **Connect with token**を選びます。

GitComet Proは、トークンが誰のものかをGitHubに問い合わせて確認し、オペレーティングシステムのキーチェーンに保存します。トークンがデバイスの外に出るのは、GitHubに送られるときだけです。

接続が保存されると、**Repository access**の一覧にリポジトリが表示されます。GitComet Proで使いたいリポジトリをそれぞれ選ぶと、このデバイスで承認されます。

## GHE.comへの接続

データ所在地を指定したGitHub Enterprise Cloudでは、エンタープライズごとに専用のアドレス`SUBDOMAIN.ghe.com`があります。GitComet Pro 1.0.6以降は、トークンでこれに接続します。

1. ブラウザーで`https://SUBDOMAIN.ghe.com`を開き、エンタープライズにサインインします。
2. そこで[きめ細かい権限のトークンを作成](#create-a-fine-grained-token)するか、[従来型のトークン](#use-a-classic-token)を作成します。github.comのトークンはGHE.comでは使えません。2つは別々のサービスで、アカウントも別です。
3. **Instance URL (HTTPS)**に`https://SUBDOMAIN.ghe.com`を入力して、[トークンで接続](#connect-with-the-token)します。ブラウザーに表示されるアドレスを、パスを付けずに入力してください。APIは、GitComet Proが`api.SUBDOMAIN.ghe.com`に自動で見つけます。

GHE.comで異なる点は次のとおりです。

- **ブラウザーでのサインインは使えません。** 接続ボタンが無効になり、フォームに**Browser sign-in is unavailable for this host in this build**と表示されます。トークンを使ってください。
- **アカウントはエンタープライズが管理します。** ユーザー名には、`mona_octocorp`のようにエンタープライズの短いコードが付きます。アクセスできるのは、エンタープライズがそのアカウントに許可したリポジトリです。
- **GitHubネイティブのプルリクエストのスタック**は、github.comでのみ読み取られます。
- そのほかはすべて、[ホスティングサービスの対応表](../../forge-support-matrix/)の**GitHub.com**の列のとおりです。

一覧にあるホストだけを許可するネットワークでは、GitComet Proが`SUBDOMAIN.ghe.com`と`api.SUBDOMAIN.ghe.com`にHTTPSでアクセスできる必要があります。

ここまでの内容は、Git自体には影響しません。GHE.comのリポジトリのclone、fetch、pushには、ホスティングサービスとの接続の有無にかかわらず、Gitの認証情報またはSSH鍵が使われます。

## トークンの有効期限が切れたとき、失効したとき

有効期限が切れたトークンや失効したトークンはGitHubに拒否され、接続に**Reconnect required**と表示されます。次の手順で直します。

1. 同じ権限で新しいトークンを作成するか、GitHubで古いトークンの横にある**Regenerate token**を選びます。
2. GitComet Proで接続のメニューを開き、**Reconnect**を選びます。
3. **Use a token**を選び、新しいトークンを貼り付けて、**Reconnect with token**を選びます。
4. リポジトリをもう一度承認します。接続し直すと承認は消えます。

## トラブルシューティング

**「This host uses GitHub Enterprise Cloud on GHE.com. … This edition currently has no GitComet forge integration.」** GitComet Pro 1.0.5は、1.0.4で作成した接続を含め、`.ghe.com`のアドレスをすべて拒否していました。GitComet Pro 1.0.6以降に更新してください。以前に保存した接続は、接続し直さなくても再び使えます。

**トークンがすぐに拒否される。** 入力したアドレスと同じアドレスで作成したトークンか確認してください。github.comのトークンは、GHE.comやGitHub Enterprise Serverでは使えません。その逆も同じです。

**リポジトリが一覧にない。** きめ細かい権限のトークンで表示されるのは、**Resource owner**のリポジトリのうち、**Repository access**で選択したものだけです。GitHubでトークンを編集してから、**Refresh repositories**を選んでください。所有者が組織の場合は、組織の所有者によるトークンの承認がまだ必要なことがあります。従来型のトークンの場合は、組織のシングルサインオンに対して承認してください。

**Checksタブに、一部のチェックが表示されないと出る。** GitHubには、きめ細かい権限のトークン向けのChecks権限がないため、GitHub Actions以外のアプリのチェックは一覧表示できません。[きめ細かい権限のトークンでのチェック](#checks-with-a-fine-grained-token)をご覧ください。

**ChecksタブにActionsの権限エラーが表示される。** トークンに**Actions: Read-only**以上がありません。GitHubでトークンを編集して追加してください。接続し直す必要はありません。

**プルリクエストは読み込まれるが、コメント、ラベル付け、作成に失敗する。** トークンの**Pull requests**または**Issues**が**Read-only**になっています。**Read and write**に設定してください。

**mergeやbranchの更新に失敗する。** トークンには**Contents: Read and write**が、アカウントにはGitHubで同じ操作を行う権限が必要です。

**実行の開始、再実行、キャンセルに失敗する。** トークンには**Actions: Read and write**が必要です。

**ワークフローファイルへの変更が拒否される。** きめ細かい権限のトークンには**Workflows: Read and write**を、従来型のトークンには`workflow`スコープを追加してください。

**エラーにサーバーのバージョンが出てくる。** 古いGitHub Enterprise Serverのリリースには、GitComet Proが必要とするものの一部がありません。[ホスティングサービスの対応表](../../forge-support-matrix/)をご覧ください。
