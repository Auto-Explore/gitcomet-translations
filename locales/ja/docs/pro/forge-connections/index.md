---
title: "ホスティングサービスへの接続"
navTitle: "ホスティングサービスとの接続"
description: "GitHub、GitLab、Azure DevOps、Bitbucket、Gitea、ForgejoをブラウザーでのサインインまたはトークンでGitComet Proに接続します。ホスト型とセルフホストのサーバーに対応しています。"
section: pro-forge-connections
sectionTitle: "ホスティングサービスとの接続"
sectionOrder: 103
order: 1
reviewedVersion: "1.0.0"
origin: ai
---

ホスティングサービスとの接続を作成すると、GitComet Proからリポジトリのプルリクエスト、issue、CIの実行を読み取り、操作できるようになります。接続はデバイス上で作成され、認証情報はOSのキーチェーンに保存されます。接続に関する情報がGitCometアカウントに保存されることはありません。

## 対応しているホスティングサービス

| サービス | ホスト型 | セルフホスト |
| --- | --- | --- |
| GitHub | github.com、および`*.ghe.com`でデータ所在地を指定したGitHub Enterprise Cloud（[設定](/gitcomet-pro/forge-connections/github/#connect-to-ghe-com)） | GitHub Enterprise Server（[対応バージョン](/gitcomet-pro/forge-support-matrix/#opening-a-private-pull-request-on-github-enterprise-server)） |
| GitLab | gitlab.com | GitLab Self-Managed |
| Azure DevOps | Azure DevOps Services | Azure DevOps Server |
| Bitbucket | Bitbucket Cloud | Bitbucket Data Center |
| Gitea | gitea.com | 自分で運用するGiteaサーバー |
| Forgejo | Codeberg | 自分で運用するForgejoサーバー |

使える機能は、ホスティングサービスとサーバーのバージョンによって異なります。バージョンごとの対応状況は[ホスティングサービスの対応表](/gitcomet-pro/forge-support-matrix/)をご覧ください。

## 接続の作成

1. Global Settings → **Forge connections**を開き、**Create connection**を選択します。
2. ホスティングサービスを選択します。
3. ブラウザーでのサインインか**Use a token**を選択します。セルフホストのサーバーではトークンを使います。
4. 選んだ方法に応じて、以下の手順に従います。接続が作成されると、GitCometはアクセスできるリポジトリを読み込みます。
5. このデバイスで使う[リポジトリを承認](/pro/forge-connections/approve-repositories/)します。新しい接続には、最初は承認済みのリポジトリがありません。

### ブラウザーでのサインイン

GitHubの場合、GitCometはページを開く前にコードを表示します。**Copy code**を選択し、続けて**Open sign-in page**を選択して、開いたページにコードを入力します。GitCometが待機している間、コードは表示されたままです。**Cancel**で中止できます。

GitHubへのアクセスには、GitComet ProのGitHub Appを使います。サインインしたら**Choose repositories on GitHub**を選択し、アカウントまたは組織と**Only select repositories**を選んでから、GitCometに戻って**Refresh repositories**を選択します。組織によっては、先に所有者がインストールを承認する必要があります。

GitLab.com、Azure DevOps Services、gitea.com、Codebergでは、ブラウザーでサービスのサインインページが開き、許可するとGitCometに戻ります。ブラウザーが開かない場合は、もう一度**Open sign-in page**を選択するか、アドレスを自分で入力してください。Azure DevOpsでは、Microsoftの職場または学校アカウントを使います。

ブラウザーでのサインインを使えないホストでは、GitCometがその旨を表示します。代わりに**Use a token**を選択してください。

### トークン

**Use a token**を選択してから、**Create token in browser**でサービスのトークン設定を開くか、すでにあるトークンを貼り付けます。必要な権限だけを付与してください。

| サービス | トークン |
| --- | --- |
| GitHub | 選択したリポジトリに限定した、きめ細かい権限の個人用アクセストークン |
| GitLab | `api`スコープを持つAPIトークン。プロジェクトアクセストークンでは、リポジトリのURLを検証できます。 |
| Azure DevOps | 使う操作に必要なCodeとBuildの権限を持つ個人用アクセストークン |
| Bitbucket Cloud | AtlassianのAPIトークンまたはアクセストークン。Basic認証で使う場合は、Atlassianアカウントのメールアドレスを追加します。アプリパスワードには対応していません。 |
| Bitbucket Data Center | ユーザー名とHTTPアクセストークン |
| GiteaとForgejo | アクセストークン |

セルフホストのサーバーでは、`https://git.example.com:8443/bitbucket`のように、ポートやパスがあればそれも含めてHTTPSのアドレスを入力します。Azure DevOpsでは組織またはコレクション、Bitbucket Cloudではワークスペースも必要です。デスクトップアプリがサーバーに直接接続するため、VPN経由でアクセスするサーバーも使えます。

## 接続の管理

Global Settings → **Forge connections**には、各接続がホスティングサービス、アカウント、ホスト、状態とともに一覧表示されます。

- **Enabled**で接続を一時停止または再開します。オフにすると保留中の処理は取り消されますが、認証情報、承認、ローカルのレビューは残ります。
- 接続の右クリックメニューまたは操作メニューの**Reconnect**で、もう一度サインインします。再接続すると、承認済みのリポジトリがない状態から始まります。
- **Remove connection**は、認証情報、承認、ローカルのレビューデータを、未送信の下書きも含めてこのデバイスから削除します。ホスティングサービス側のトークンは失効しません。サービスの設定で失効させてください。

同じアカウントでもう一度サインインすると、既存の接続が再利用されます。アカウントやホストが異なる接続は別々に扱われ、GitCometがあるアカウントから別のアカウントに切り替えることはありません。

Linuxでは、GNOME KeyringなどSecret Serviceを提供するキーチェーンのロックが解除されている必要があります。キーチェーンがロックされていると、GitCometは接続を作成できません。
