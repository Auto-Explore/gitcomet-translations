---
title: "Gitホスティングサービス用のSSH鍵"
navTitle: "Gitホスティングサービス用のSSH鍵"
description: "GitHub、GitLab、Azure DevOps、Bitbucket、Gitea、Forgejo用のSSH鍵を作成してアカウントに登録し、~/.ssh/configでSSHが使う鍵を指定し、GitCometやGitComet Proで使う前に接続を確認する方法です。"
section: Getting Started
sectionTitle: "最初の一歩"
sectionOrder: 3
order: 4
origin: ai
---

このページでは、GitCometが対応するGitホスティングサービスごとに、SSH鍵の設定方法を説明します。手順はGitCometでもGitComet Proでも同じです。どちらも、SSHでのclone、fetch、pull、pushに、お使いのコンピューターのGitとOpenSSHの設定を使います。

GitComet Proの[ホスティングサービスとの接続](/gitcomet-pro/forge-connections/)は、SSHとは別のものです。ブラウザーでのサインインまたはトークンを使ってプルリクエストやパイプラインを表示するもので、Gitの認証方法は変わりません。fetchとpushには、引き続きSSH鍵またはHTTPSの認証情報が必要です。

鍵ペアの基礎知識と、鍵の確認、バックアップ、削除の方法は[SSH鍵](/getting-started/ssh-keys/)をご覧ください。Windowsでは、以下のコマンドをGit Bashで実行してください。

## 概要

ホスティングサービスごとに、次の作業を行います。

1. 鍵を作成します。通常は、サービスとコンピューターの組み合わせごとに1つ作ります。
2. **公開**鍵（`.pub`）を、そのサービスのアカウントに登録します。
3. `~/.ssh/config`に`Host`の項目を追加し、SSHがそのサービスにその鍵を使うようにします。
4. `ssh -T`で接続を確認します。
5. サービスのSSH URLでcloneするか、既存のリモートをそのURLに変更します。

サービスごとに鍵を分けておくと、ほかの鍵に触れずに1つだけ無効にできます。鍵が複数ある場合は、`~/.ssh/config`の`IdentitiesOnly yes`の指定が重要です。指定がないと、SSHは見つかった鍵をすべて試し、サーバーによっては失敗が続いた時点で接続を切ります。

## 鍵の作成

Ed25519は、GitHub、GitLab、Bitbucket、Gitea、Forgejoで使えます。

```bash
ssh-keygen -t ed25519 -C "you@example.com (gitlab)" -f ~/.ssh/id_gitlab
```

Azure DevOpsで使えるのはRSA鍵だけです。Azure DevOps ServicesでもAzure DevOps Serverでも同じです。

```bash
ssh-keygen -t rsa -b 4096 -C "you@example.com (azure devops)" -f ~/.ssh/id_azuredevops
```

`-f`でファイル名を指定するので、既定の`~/.ssh/id_ed25519`は上書きされません。`-C`は、あとでサービスの鍵一覧で見分けるためのコメントです。

`ssh-keygen`にパスフレーズを求められたら、設定してください。鍵が必要になると、GitCometがアプリ内にパスフレーズのプロンプトを表示します。毎回入力しなくて済むようにするには、`ssh-add ~/.ssh/id_gitlab`で鍵をSSHエージェントに読み込みます。既存の鍵にパスフレーズを追加または変更するには、`ssh-keygen -p -f ~/.ssh/id_gitlab`を実行します。

公開鍵を表示してコピーします。

```bash
cat ~/.ssh/id_gitlab.pub
```

鍵の種類（`ssh-ed25519`または`ssh-rsa`）からコメントまで、1行全体を貼り付けてください。`.pub`の付かないファイルは秘密鍵なので、絶対に貼り付けないでください。

## SSHで使う鍵の指定

`~/.ssh/config`に、サービスごとに1つの項目を追加します。ファイルがなければ作成し、自分だけが読めるようにしてください（`chmod 600 ~/.ssh/config`）。

```text
Host github.com
    HostName github.com
    User git
    IdentityFile ~/.ssh/id_github
    IdentitiesOnly yes

Host gitlab.com
    HostName gitlab.com
    User git
    IdentityFile ~/.ssh/id_gitlab
    IdentitiesOnly yes

Host ssh.dev.azure.com
    HostName ssh.dev.azure.com
    User git
    IdentityFile ~/.ssh/id_azuredevops
    IdentitiesOnly yes

Host ssh.bitbucket.org
    HostName ssh.bitbucket.org
    User git
    IdentityFile ~/.ssh/id_bitbucket
    IdentitiesOnly yes

Host gitea.com
    HostName gitea.com
    User git
    IdentityFile ~/.ssh/id_gitea
    IdentitiesOnly yes

Host codeberg.org
    HostName codeberg.org
    User git
    IdentityFile ~/.ssh/id_codeberg
    IdentitiesOnly yes
```

使うサービスだけを残してください。セルフホストのサーバーでは、`Host`と`HostName`にそのホスト名を指定し、SSHサービスがポート22以外で待ち受けている場合は`Port`の行を追加します。

初めて接続するとき、SSHはサーバーのホスト鍵のフィンガープリントを確認するよう求めます。受け入れる前に、サービスが公開しているものと比べてください：[GitHub](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints)、[GitLab.com](https://docs.gitlab.com/user/gitlab_com/#ssh-host-keys-fingerprints)、[Azure DevOps](https://learn.microsoft.com/en-us/azure/devops/repos/git/use-ssh-keys-to-authenticate)、[Bitbucket Cloud](https://bitbucket.org/site/ssh)、[Codeberg](https://docs.codeberg.org/security/ssh-fingerprint/)。セルフホストのサーバーでは、管理者に確認してください。

## GitHub

1. 鍵を作成します：`ssh-keygen -t ed25519 -C "you@example.com (github)" -f ~/.ssh/id_github`
2. GitHubで**Settings → SSH and GPG keys**（[github.com/settings/keys](https://github.com/settings/keys)）を開き、**New SSH key**を選びます。
3. **Key type**は**Authentication Key**のままにし、公開鍵を貼り付けて**Add SSH key**を選びます。
4. 接続を確認します。

   ```bash
   ssh -T git@github.com
   ```

   鍵が正しく使えると、`Hi <username>! You've successfully authenticated, but GitHub does not provide shell access.`と返ってきます。

SSH URLの形式：`git@github.com:owner/repository.git`

組織でSAMLシングルサインオンを使っている場合は、GitHubでその鍵の横にある**Configure SSO**を開き、その組織に対して承認してください。承認するまでは、`ssh -T`が成功しても、その組織のリポジトリに対するGitの操作は失敗します。

GitHubの公式ドキュメント：

- [新しいSSH鍵の生成とssh-agentへの追加](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent)
- [GitHubアカウントへの新しいSSH鍵の追加](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account)
- [SSH接続のテスト](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/testing-your-ssh-connection)
- [シングルサインオンで使うSSH鍵の承認](https://docs.github.com/en/enterprise-cloud@latest/authentication/authenticating-with-single-sign-on/authorizing-an-ssh-key-for-use-with-single-sign-on)

## GitLab

1. 鍵を作成します：`ssh-keygen -t ed25519 -C "you@example.com (gitlab)" -f ~/.ssh/id_gitlab`
2. GitLabで自分のアバターを選び、**Preferences → SSH Keys**（[gitlab.com/-/user_settings/ssh_keys](https://gitlab.com/-/user_settings/ssh_keys)）を開いて**Add new key**を選びます。
3. 公開鍵を貼り付けます。**Usage type**は**Authentication & Signing**のままにするか、**Authentication**を選びます。ポリシーで必要な場合は有効期限を設定し、**Add key**を選びます。
4. 接続を確認します。

   ```bash
   ssh -T git@gitlab.com
   ```

   鍵が正しく使えると、`Welcome to GitLab, @<username>!`と返ってきます。

SSH URLの形式：`git@gitlab.com:group/project.git`

GitLab Self-Managedでは、手順、接続の確認、`~/.ssh/config`のすべてで、`gitlab.com`の代わりにお使いのサーバーのホスト名を使います。鍵の有効期限が切れるとGitLabはその鍵を受け付けなくなるので、期限の前に新しい鍵を追加してください。

GitLabの公式ドキュメント：[SSH鍵を使ったGitLabとの通信](https://docs.gitlab.com/user/ssh/)。

## Azure DevOps

1. RSA鍵を作成します：`ssh-keygen -t rsa -b 4096 -C "you@example.com (azure devops)" -f ~/.ssh/id_azuredevops`
2. Azure DevOpsで**User settings**（アバターの横のアイコン）を開き、**SSH public keys**を選びます。`https://dev.azure.com/<organization>/_usersSettings/keys`を直接開くこともできます。
3. **+ New Key**を選び、名前を入力し、公開鍵を貼り付けて**Add**を選びます。
4. 接続を確認します。

   ```bash
   ssh -T git@ssh.dev.azure.com
   ```

   鍵が正しく使えると、`remote: Shell access is not supported.`と返ってきます。これは鍵が受け入れられたことを意味します。鍵が拒否された場合は、`Permission denied (publickey)`と表示されます。

Azure DevOps ServicesのSSH URLの形式：

```text
git@ssh.dev.azure.com:v3/<organization>/<project>/<repository>
```

たとえば、`https://dev.azure.com/contoso/Website/_git/website`のリポジトリは、`git@ssh.dev.azure.com:v3/contoso/Website/website`でcloneします。正確なURLは、リポジトリの**Clone**ボタンの**SSH**に表示されます。

古い`*.visualstudio.com`の組織では、SSHのホストに`vs-ssh.visualstudio.com`を使います。お使いのURLがこのホストを使っている場合は、同じ鍵で`Host vs-ssh.visualstudio.com`の項目を`~/.ssh/config`に追加してください。

Azure DevOps ServerのSSH URLは、`ssh://devops.example.com:22/<collection>/<project>/_git/<repository>`のような形です。ポートとコレクションはサーバーによって異なるため、**Clone**ボタンに表示されるURLを使ってください。

組織の管理者は、SSH認証を無効にできます。ユーザー設定に**SSH public keys**がない場合は、管理者に確認するか、代わりにHTTPSと個人用アクセストークンを使ってください。

Microsoftの公式ドキュメント：[SSH鍵による認証の使用](https://learn.microsoft.com/en-us/azure/devops/repos/git/use-ssh-keys-to-authenticate)。

GitComet ProのAzure DevOps向けの機能も使う場合、サービスとの接続については[Azure DevOps](/gitcomet-pro/forge-connections/azure-devops/)をご覧ください。

## Bitbucket

1. 鍵を作成します：`ssh-keygen -t ed25519 -C "you@example.com (bitbucket)" -f ~/.ssh/id_bitbucket`
2. Bitbucket Cloudで設定の歯車を選び、**Personal Bitbucket settings → SSH keys**（[bitbucket.org/account/settings/ssh-keys](https://bitbucket.org/account/settings/ssh-keys/)）を開いて**Add key**を選びます。
3. ラベルを入力し、公開鍵を貼り付けて**Add key**を選びます。
4. 接続を確認します。

   ```bash
   ssh -T git@ssh.bitbucket.org
   ```

   鍵が正しく使えると、SSH鍵で認証されたことと、シェルへのアクセスが無効であることを伝えるメッセージが返ってきます。

SSH URLの形式：`git@ssh.bitbucket.org:workspace/repository.git`

すでにあるBitbucket CloudのSSHリモートでは、リモートURLの`bitbucket.org`を`ssh.bitbucket.org`に置き換え、リポジトリのパスはそのままにしてください。[Atlassianは2026年12月10日に`bitbucket.org`でのSSHを終了します](https://community.atlassian.com/forums/discussion/3234032/)。HTTPSのリモートには影響ありません。

Bitbucket Data Centerでは、アバター → **Manage account → SSH keys**で鍵を追加します。SSHサービスはポート7999で待ち受けていることが多いため、`ssh://git@bitbucket.example.com:7999/project/repository.git`のような、リポジトリの**Clone**ダイアログに表示されるURLを使ってください。

Atlassianの公式ドキュメント：

- Bitbucket Cloud：[Linux](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-linux/)、[macOS](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-macos/)、[Windows](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-windows/)での個人用SSH鍵の設定
- Bitbucket Data Center：[個人で使うSSHユーザー鍵](https://confluence.atlassian.com/bitbucketserver/ssh-user-keys-for-personal-use-776639793.html)

## GiteaとForgejo

手順は、Gitea、Forgejo、ホスト型サービスのgitea.com、そしてForgejoで動いているCodebergのどれでも同じです。各手順では、お使いのサービスのホスト名を使ってください。

| サービス | ホスト | SSH鍵のページ |
| --- | --- | --- |
| gitea.com | `gitea.com` | [gitea.com/user/settings/keys](https://gitea.com/user/settings/keys) |
| Codeberg | `codeberg.org` | [codeberg.org/user/settings/keys](https://codeberg.org/user/settings/keys) |
| 自分のサーバー | そのホスト名 | `https://<server>/user/settings/keys` |

1. 鍵を作成します。gitea.comの場合：

   ```bash
   ssh-keygen -t ed25519 -C "you@example.com (gitea)" -f ~/.ssh/id_gitea
   ```

2. [SSHで使う鍵の指定](#point-ssh-at-the-key)のとおりに、サービスの`Host`の項目を`~/.ssh/config`に追加します。
3. アバターを開き、**Settings → SSH / GPG Keys**（表のSSH鍵のページ）を選び、**Manage SSH keys**の**Add key**を選びます。
4. 名前を入力し、公開鍵を貼り付けて**Add key**を選びます。
5. 必要に応じて、鍵の横の**Verify**を選び、案内に従って自分の鍵であることを証明します。
6. 接続を確認します。

   ```bash
   ssh -T git@gitea.com
   ```

   鍵が正しく使えると、`Hi there, <username>! You've successfully authenticated with the SSH key named <name>.`のように、アカウント名と鍵の名前を含むあいさつが返り、続いて`Gitea does not provide shell access.`と表示されます。Forgejoのサーバーでは、Giteaの代わりにForgejoと表示されます。

   初めて接続するときは、サーバーのホスト鍵の確認を求められます。gitea.comのホスト鍵はRSAで、フィンガープリントは`SHA256:Fo6Tm/SLyse8uglFB1JShqQWchU0kcPzSRueD1O9K0I`です。

SSH URLの形式：`git@gitea.com:owner/repository.git`。Codebergでは`git@codeberg.org:owner/repository.git`です。

セルフホストのサーバーでは、SSHのユーザーやポートが異なることがあります。リポジトリのページに表示されるSSH URLを使い、`~/.ssh/config`の`User`と`Port`をそれに合わせてください。

GiteaにはSSH鍵のユーザーガイドがありません。Codebergの公式ドキュメントは、GiteaとForgejoのサーバーにも当てはまります：[アカウントへのSSH鍵の追加](https://docs.codeberg.org/security/ssh-key/)。

GitComet ProのGiteaとForgejo向けの機能も使う場合、サービスとの接続については[GiteaとForgejo](/gitcomet-pro/forge-connections/gitea-and-forgejo/)をご覧ください。

## GitCometでの鍵の使用

サービスのSSH URLでcloneするか、既存のHTTPSリモートをSSHに切り替えます。

```bash
git remote set-url origin git@gitlab.com:group/project.git
```

以後、GitCometはfetch、pull、pushにその鍵を使います。鍵にパスフレーズがあり、エージェントに読み込まれていない場合は、GitCometが入力を求めます。自動fetchではプロンプトが開かないため、`ssh-add`で鍵を読み込むか、**Fetch all**を一度実行してパスフレーズを入力してください。

## トラブルシューティング

**`Permission denied (publickey)`。** SSHが提示した鍵は、どれもサービスに受け入れられませんでした。`IdentityFile`に指定した鍵と同じ鍵の`.pub`ファイルを登録したか、`Host`の項目がリモートURLのホストと完全に一致しているかを確認してください。`ssh -vT git@<host>`を実行すると、SSHが試した鍵ファイルを確認できます。

**`Too many authentication failures`。** SSHが、正しい鍵の前にほかの鍵をいくつも提示しました。`~/.ssh/config`のそのホストの項目に`IdentitiesOnly yes`を追加してください。

**ターミナルでは使えるのにGitCometでは使えない。** GitCometからも、ターミナルと同じSSHエージェントと`~/.ssh/config`が使える必要があります。LinuxとmacOSでは、`SSH_AUTH_SOCK`が設定されたセッションからGitCometを起動してください。Windowsでは、GitとGitCometが同じSSHクライアントを使っていることを確認してください。

**`Host key verification failed`。** サーバーのホスト鍵が`~/.ssh/known_hosts`にないか、変更されています。ターミナルで`ssh -T git@<host>`を実行し、フィンガープリントをサービスが公開しているものと比べてから受け入れてください。ホスト鍵が変わっているのにサービスから変更の発表がない場合は、受け入れないでください。
