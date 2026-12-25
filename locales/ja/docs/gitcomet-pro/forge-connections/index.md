---
title: "ホスティングサービスとの接続"
navTitle: "ホスティングサービスとの接続"
description: "ブラウザーでのサインインまたは個人用アクセストークンでGitComet ProをGitHub、GitLab、Azure DevOps、Bitbucket、Gitea、Forgejoに接続し、その機能がこのデバイスで使ってよいリポジトリを承認する方法です。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 4
origin: ai
---

接続は、GitComet Proをコードホスティングサービスのアカウントと結び付けます。接続すると、GitComet Proにリポジトリのプルリクエスト、レビュースレッド、パイプラインの実行が表示され、アプリを離れずにコメント、投票、mergeができます。

GitComet Proは、次のホスティングサービスに対応しています。

| サービス | ホスト型サービス | セルフホスト |
| --- | --- | --- |
| GitHub | github.com、およびデータ所在地を指定したGitHub Enterprise Cloud（`*.ghe.com`） | GitHub Enterprise Server |
| GitLab | gitlab.com | GitLab Self-Managed |
| Azure DevOps | dev.azure.com | Azure DevOps Server |
| Bitbucket | bitbucket.org | Bitbucket Data Center |
| GiteaとForgejo | gitea.com、codeberg.org | 自分のインスタンス |

特定のサーバーのバージョンを確認したり、サービスごとの操作を比べたりするには、[ホスティングサービスの対応表](../forge-support-matrix/)をご覧ください。

## 接続はデバイス内に保存される

GitComet Proは、お使いのコンピューターからホスティングサービスと直接通信します。サービスの認証情報はオペレーティングシステムのキーチェーンに保存され、GitComet Proのサーバーに届くことはありません。接続はデバイス間で同期されないため、コンピューターごとに接続し直します。

接続しただけでは、リポジトリはGitComet Proに公開されません。各リポジトリを、先に**このデバイスで承認**する必要があります。承認されるまでは、トークンで読み取れるリポジトリであっても、GitComet Proはサービスから何も読み込みません。承認が関係するのはホスティングサービスの機能だけです。Gitでのfetch、pull、pushはこれまでどおり動作します。

ホスティングサービスとの接続は、Git自体には使われません。SSHでfetchやpushを行うには、[Gitホスティングサービス用のSSH鍵](/getting-started/ssh-keys-for-git-hosts/)の説明に従って、サービスのアカウントにSSH鍵を追加してください。

## 接続の作成

1. Global Settings（macOSでは`Cmd+,`、WindowsとLinuxでは`Ctrl+,`）を開き、**Forge connections**を選びます。
2. **Create connection**を選び、次にホスティングサービスを選びます。
3. 次のどちらかの方法で接続します。
   - **ブラウザーでのサインイン。** サービス名の付いた**Connect**ボタンを選びます。GitComet Proがサービスのサインインページを開くか、そこに入力するコードを表示します。ブラウザーでのサインインを使えるのは、GitComet Proの登録済みアプリがあるホスト型サービスだけです。お使いのサーバーで使えない場合は、接続ボタンが無効になり、フォームに**Browser sign-in is unavailable for this host in this build**と表示されます。代わりにトークンを使ってください。トークンでの接続は、どのサービスでもできます。
   - **トークン。** **Use a token**を選び、フォームに入力します。**Create token in browser**を選ぶと、サービスのトークンページが開きます。トークンを貼り付けて**Connect with token**を選びます。
4. 接続が保存されると、リポジトリの一覧が表示されます。使いたいリポジトリをそれぞれ選ぶと、このデバイスで承認されます。

どの設定フォームにも**Setup guide**ボタンがあり、このサイトにあるそのサービスの説明を開けます。

### トークンのフォーム

| フィールド | 入力する内容 |
| --- | --- |
| **Instance URL (HTTPS)** | ホスト型サービスの場合は空欄のままにします。セルフホストのサーバーの場合は、`https://git.example.com`のようにアドレスを入力します。データ所在地を指定したGitHub Enterprise Cloudの場合は、`https://octocorp.ghe.com`のように、エンタープライズのアドレスを入力します。 |
| **Organisation or workspace** | Azure DevOpsとBitbucketのみ。リポジトリが属する組織、コレクション、またはワークスペースです。 |
| **Email or server username (optional)** | Bitbucketのみ。APIトークンの場合は、Atlassianアカウントのメールアドレスを入力します。Data CenterのHTTPアクセストークンのように、Bitbucketが単独で受け付けるトークンの場合は空欄のままにします。 |
| **Personal / API / access token** | 作成したトークンです。GitLabでは、このフィールドの名前は**Personal access token (Legacy token in GitLab)**です。 |
| **Repository URL (optional)** | プロジェクトアクセストークンなど、所有者を特定できないトークンのためのものです。GitComet Proは、代わりにこのリポジトリでトークンを確認します。リポジトリを確認しても、承認したことにはなりません。 |

トークンは、必要最小限の権限で作成してください。GitComet Proにどのような機能があっても、トークンでできるのはスコープが許す範囲までです。

## リポジトリの承認

接続を開くと、**Repository access**の一覧が表示されます。リポジトリを選ぶと承認され、もう一度選ぶと承認が取り消されます。リポジトリが見つからない場合は、**Refresh repositories**を選ぶか、**Verify repository URL**を選んでclone用のURLを貼り付けます。

ホスティングサービス側の権限とローカルの承認は別のものです。サービス側の権限だけでリポジトリが承認されることはなく、承認しても、サービスのアカウントでもともとできないことができるようにはなりません。

## 接続のやり直し、無効化、削除

- **Reconnect**（接続のメニューにあります）は、認証情報を置き換えます。トークンの有効期限が切れたときや、失効させられたときに使います。接続し直すと、その接続でのリポジトリの承認は消えるため、その後でもう一度承認してください。
- **Enabled**スイッチは、何も削除せずに接続をオフにします。もう一度有効にするまで、認証情報、承認、ローカルのレビューは保持されます。
- **Remove connection**は、キーチェーンから認証情報を、接続の承認とともに削除します。ホスティングサービス側のトークンは失効しません。不要になったら、サービス側でも失効させてください。

## ホスティングサービスごとの設定

### GitHub

**Connect GitHub**を選んでサインインします。GitComet Proが先にコードを表示し、GitHubを開いて入力するタイミングは自分で決められます。GitHub Appのアクセスとローカルの承認は別のものです。**Choose repositories on GitHub**はアプリがアクセスできるリポジトリを変更するもので、このデバイスでの承認はそれぞれのリポジトリに必要です。

ブラウザーでのサインインを使えるのはgithub.comだけです。GitHub Enterprise Serverと、データ所在地を指定したGitHub Enterprise Cloud（GHE.com）には、必ずトークンで接続します。

トークンで接続する場合、github.comでは**Instance URL**を空欄のままにします。それ以外では、GitHub Enterprise Serverのアドレス、または`https://octocorp.ghe.com`のようなGHE.comのアドレスを入力します。GHE.comのアドレスには、GitComet Pro 1.0.6以降が必要です。

**きめ細かい権限の個人用アクセストークン**には、次のリポジトリ権限が必要です。

| リポジトリ権限 | アクセス |
| --- | --- |
| **Contents**、**Pull requests**、**Issues**、**Actions** | **Read and write** |
| **Metadata**、**Commit statuses** | **Read-only** |

GitHubには、きめ細かい権限のトークン向けのChecks権限がありません。このトークンを使う場合、GitComet Proには、プルリクエストのGitHub Actionsのチェックとcommitのステータスが表示されます。ほかのアプリのチェックとチェックのアノテーションには、`repo`スコープを持つ**personal access token (classic)**が必要で、組織またはサーバーが従来型のトークンを許可している場合に限られます。どちらのトークンでも、アカウントにリポジトリへのアクセス権が必要で、組織が求めるSSOの承認も済ませておく必要があります。接続したら、このデバイスでリポジトリを承認してください。

手順の全体、各権限の用途、任意の権限、GHE.comへの接続については、[GitHub](./github/)をご覧ください。GitHubの説明：[きめ細かい権限の個人用アクセストークンの作成](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token)、[GitHub Enterprise Serverでの従来型の個人用アクセストークンの作成](https://docs.github.com/en/enterprise-server@3.20/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-personal-access-token-classic)。

### GitLab

**Connect GitLab**を選ぶと、gitlab.comにブラウザーでサインインできます。ブラウザーからGitComet Proに戻れない場合は、トークンのフォームの**Use device sign-in**を選ぶと、代わりに入力するコードが表示されます。

トークンを使うには、`api`スコープを持つ個人用アクセストークンを作成します。GitLabではこれをレガシートークンと呼び、フォームのフィールド名は**Personal access token (Legacy token in GitLab)**です。**Create token in browser**を選ぶと、そのスコープが選ばれた状態でGitLabのトークンページが開きます。GitLab Self-Managedには必ずトークンで接続します。**Repository URL**も入力すれば、プロジェクトアクセストークンも使えます。GitLabの説明：[個人用アクセストークン](https://docs.gitlab.com/user/profile/personal_access_tokens/)、[プロジェクトアクセストークン](https://docs.gitlab.com/user/project/settings/project_access_tokens/)。

### Azure DevOps

Azure DevOps Servicesでは、ビルドに登録済みのMicrosoftアプリが含まれている場合、**Connect Azure DevOps**を選んで職場または学校アカウントでサインインします。**Use a token**はServicesでも使え、個人用のMicrosoftアカウントとAzure DevOps Serverではトークンが必須です。[Azure DevOpsの設定とトークンのスコープ](./azure-devops/) · [Microsoftの個人用アクセストークンのガイド](https://learn.microsoft.com/en-us/azure/devops/organizations/accounts/use-personal-access-tokens-to-authenticate)

### Bitbucket

Bitbucketにはトークンでのみ接続できます。Bitbucket Cloudでは、**Create token in browser**、**Create API token with scopes**の順に選び、アプリとして**Bitbucket**を選んで、GitComet Proに必要なスコープを選択します。単なる**Create API token**で作成したトークンにはスコープがなく、Bitbucketでは使えません。アプリパスワードには対応していません。

Bitbucket Data Centerでは、サーバーのアドレスを入力し、HTTPアクセストークンを使います。Data Centerのトークンは所有者を特定できないため、**Repository URL**も入力してください。

手順の全体と正確なスコープについては[Bitbucket](./bitbucket/)を、Atlassianの説明は[APIトークンの作成](https://support.atlassian.com/bitbucket-cloud/docs/create-an-api-token/)と[HTTPアクセストークン](https://confluence.atlassian.com/bitbucketserver/http-access-tokens-939515499.html)をご覧ください。

### GiteaとForgejo

**Gitea / Forgejo**を選び、次に**Gitea.com**または**Codeberg**を選んで、ブラウザーでサインインします。自分のGiteaまたはForgejoサーバーの場合は、**Use a token**を選んでサーバーのアドレスを入力し、そのサーバーの**Settings → Applications**でアクセストークンを作成します。**Repository and Organization Access**で**All**を選び、**repository**と**issue**を**Read and Write**に、**user**を**Read**に設定します。**organization: Read and Write**は、新しいリポジトリを組織に公開する場合だけ追加してください。

手順の全体と各権限の用途については[GiteaとForgejo](./gitea-and-forgejo/)を、あわせてForgejoの[アクセストークンのスコープ](https://forgejo.org/docs/latest/user/authentication/token-scope/)とCodebergの[アクセストークンの生成](https://docs.codeberg.org/advanced/access-token/)をご覧ください。

## トラブルシューティング

**「Browser sign-in is unavailable for this host in this build.」** このビルドには、そのサーバー用に登録されたサインインアプリがないため、接続ボタンが無効になっています。セルフホストのサーバーでは常にこうなります。**Use a token**を選んでください。

**「This host uses GitHub Enterprise Cloud on GHE.com. … This edition currently has no GitComet forge integration.」** GitComet Pro 1.0.5は、`.ghe.com`のアドレスをすべて拒否していました。トークンでGHE.comに接続できるGitComet Pro 1.0.6以降に更新してください。[GHE.comへの接続](./github/#connect-to-ghe-com)をご覧ください。

**「Connected, but repositories could not be loaded.」** トークンは受け付けられましたが、リポジトリを一覧表示できません。たいていはスコープが足りません。上にある各サービスの項を確認してから、**Refresh repositories**を選んでください。

**セルフホストのサーバーの更新を促すエラーが出る。** GiteaとForgejoの一部の操作では、Pro 1.0.5が、インストールされているバージョンと、GitCometでその操作に対応しているバージョンを表示します。古いGitHub Enterprise ServerがGraphQLのフィールドを拒否した場合は、GitCometが対応する下限である3.20がメッセージに示されます。対応しているリリースについて、管理者に問い合わせてください。その間も、ホスティングサービス上でリポジトリを開けます。更新後は、Forge connectionsで**Refresh repositories**を選んでください。[ホスティングサービスの対応表](../forge-support-matrix/)

**「Reconnect required.」** 保存された認証情報がホスティングサービスに拒否されました。たいていは、トークンの有効期限が切れたか、失効させられたためです。新しいトークンを作成し、接続のメニューから**Reconnect**を選んでください。

**「This credential belongs to a different connection.」** そのトークンは、別の接続ですでに接続しているアカウントのものです。新しい接続として追加するか、その別の接続をつなぎ直してください。
