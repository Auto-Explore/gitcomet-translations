---
title: "Azure DevOps"
description: "個人用アクセストークンまたはMicrosoftのサインインで、GitComet ProをAzure DevOps ServicesまたはAzure DevOps Serverに接続する方法です。機能ごとに必要なトークンのスコープと、トークンの作成場所も紹介します。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 3
origin: ai
---

GitComet Proは、**Azure DevOps Services**（`dev.azure.com`、古い`*.visualstudio.com`のアドレスを含む）と、REST API 7.1を備えた**Azure DevOps Server**のGitリポジトリに対応しています。接続すると、プルリクエストとそのスレッドのレビュー、投票、プルリクエストの完了と破棄、YAMLパイプラインの開始ができます。自動完了を設定したり、クラシックパイプラインを開始したりするには、ブラウザーでAzure DevOpsを開いてください。[ホスティングサービスの対応表](../../forge-support-matrix/)

Azure DevOpsの作業項目は表示されません。GitComet Proが対応しているのはAzure ReposとAzure Pipelinesだけで、Team Foundation Version Control (TFVC)のリポジトリには対応していません。

## 接続方法の選択

| お使いのアカウント | 使うもの |
| --- | --- |
| dev.azure.comの職場または学校アカウント（Microsoft Entra ID） | [Microsoftのサインイン](#sign-in-with-a-work-or-school-account)、またはトークン |
| 個人用のMicrosoftアカウント（outlook.com、hotmail.com、live.com） | [個人用アクセストークン](#create-a-personal-access-token) |
| Azure DevOps Server | [個人用アクセストークン](#create-a-personal-access-token) |

Microsoftのサインインを使えるのは職場または学校アカウントだけなので、個人用のMicrosoftアカウントにはトークンが必要です。登録済みのMicrosoftアプリがないビルドでもトークンが必要です。その場合、フォームに**Browser sign-in is unavailable for this host in this build**と表示されます。

## 組織名の確認

組織は、Azure DevOpsのアドレスのパスの最初の部分です。

```text
https://dev.azure.com/contoso/Website/_git/website
                      ^^^^^^^ organization
```

`https://contoso.visualstudio.com`のような古いアドレスでは、組織は`contoso`です。

Azure DevOps Serverでは、代わりに**コレクション**を入力します。通常は`DefaultCollection`です。サーバーが`https://devops.example.com/tfs/DefaultCollection`のような仮想ディレクトリの下にある場合は、コレクションとして`tfs/DefaultCollection`を入力します。

## 職場または学校アカウントでのサインイン

1. Global Settings（macOSでは`Cmd+,`、WindowsとLinuxでは`Ctrl+,`）を開き、**Forge connections**を選びます。
2. **Create connection**を選び、次に**Azure DevOps**を選びます。
3. **Organisation or server collection**に組織を入力します。
4. **Connect Azure DevOps**を選びます。ブラウザーでMicrosoftのサインインページが開きます。サインインして、アクセス許可の要求を承諾します。
5. GitComet Proに戻ります。接続が保存され、リポジトリの一覧が表示されます。

ブラウザーからGitComet Proに戻れない場合は、**Use a token**でトークンのフォームを開き、**Use device sign-in**を選びます。GitComet Proにコードが表示されるので、サインインページを開いてコードを入力し、要求を承認します。

サインインする前に、組織のMicrosoft Entra管理者によるGitComet Proの許可が必要な場合があります。Microsoftから管理者の承認を求められたら、管理者に要求を送るか、代わりに個人用アクセストークンを使ってください。

## 個人用アクセストークンの作成

個人用アクセストークンは、組織の中でユーザーごとに作成します。Microsoftは、同じ手順を[個人用アクセストークンの使用](https://learn.microsoft.com/en-us/azure/devops/organizations/accounts/use-personal-access-tokens-to-authenticate)で説明しています。

1. [dev.azure.com](https://dev.azure.com)にサインインし、組織を開きます。
2. **User settings**（右上のアバターの横にある、歯車の付いた人物アイコン）を開き、**Personal access tokens**を選びます。

   直接開くこともできます。

   ```text
   https://dev.azure.com/<organization>/_usersSettings/tokens
   ```

   Azure DevOps Serverでのアドレスは`https://<server>/<collection>/_usersSettings/tokens`です。

   GitComet Proでは、組織を入力した後に**Create token in browser**を選ぶと、このページが開きます。
3. **New Token**を選びます。
4. フォームに入力します。
   - **Name：** `GitComet Pro`など、後で見分けられる名前。
   - **Organization：** リポジトリがある組織。**All accessible organizations**は避けてください。1つの組織に限定したトークンのほうが安全で、GitComet Proは接続ごとに1つの組織を使います。
   - **Expiration (UTC)：** 組織のポリシーが許す範囲でできるだけ長い期間。最長は1年です。トークンの有効期限が切れたら、新しいトークンを作成して接続し直します。
   - **Scopes：** **Custom defined**を選び、次のセクションにあるスコープを選択します。**Full access**は選ばないでください。
5. **Create**を選び、すぐにトークンをコピーします。Azure DevOpsに表示されるのは1回だけです。

### トークンのスコープ

GitComet Proには3つのスコープが必要です。それぞれのアクセスレベルによって、使える機能が決まります。

| 範囲 | アクセス | GitComet Proでの用途 |
| --- | --- | --- |
| **Code** | **Read & write** | リポジトリ、プルリクエスト、変更されたファイル、コメントのスレッド、branchポリシーの結果の読み取り。書き込みアクセスがあれば、コメント、返信、スレッドの解決、投票、レビュー担当の追加、プルリクエストの作成、編集、完了、ファイルの添付もできます。 |
| **Build** | **Read & execute** | パイプライン、実行、ステージ、ジョブ、ログの読み取り。実行アクセスがあれば、パイプラインの実行、実行のキャンセル、失敗したステージの再試行もできます。 |
| **Project and Team** | **Read** | 組織のプロジェクトの一覧表示。GitComet Proはこれでリポジトリを見つけます。レビュー担当を追加するときのチームメンバーの一覧表示にも使います。 |

**Project and Team**は、最初に表示されるスコープの一覧にはありません。フォームの下部にある**Show all scopes**を選ぶと見つかります。

使う機能が少なければ、権限をさらに絞れます。

- **閲覧のみ：** Code **Read**、Build **Read**、Project and Team **Read**。プルリクエスト、スレッド、パイプラインを見られますが、何かを変更する操作はすべて、Azure DevOpsの権限エラーで失敗します。
- **新しいリポジトリの公開：** **Read & write**の代わりにCode **Read, write, & manage**を使います。これが必要なのは、ローカルのリポジトリをAzure Reposの新しいリポジトリとして公開する場合だけです。
- **パイプラインなし：** **Build**を選択しません。プルリクエストの機能は引き続き動作し、パイプラインの画面にはAzure DevOpsの権限エラーが表示されます。

GitComet Proには、**Work Items**、**Release**、**Test Management**、**Packaging**、**Identity**も、Codeの**Full**と**Status**のレベルも必要ありません。

トークンの権限が、Azure DevOpsでの自分の権限を超えることはありません。ブラウザーで完了できないプルリクエストは、書き込みアクセスを持つトークンでも完了できません。

## トークンでの接続

1. **Forge connections**で**Create connection**、**Azure DevOps**、**Use a token**の順に選びます。
2. フォームに入力します。
   - **Instance URL (HTTPS)：** dev.azure.comの場合は空欄のままにします。Azure DevOps Serverの場合は、`https://devops.example.com`のように、サーバーのアドレスを入力します。
   - **Organisation or workspace：** 組織、またはサーバーのコレクション。
   - **Personal / API / access token：** トークンを貼り付けます。
   - **Repository URL (optional)：** 空欄のままにします。
3. **Connect with token**を選びます。

GitComet Proは、トークンが誰のものかをAzure DevOpsに問い合わせて確認し、オペレーティングシステムのキーチェーンに保存します。トークンがデバイスの外に出るのは、Azure DevOpsに送られるときだけです。

## リポジトリの承認

接続が保存されると、**Repository access**の一覧に、組織の中で読み取れるすべてのプロジェクトのGitリポジトリが表示されます。GitComet Proで使いたいリポジトリをそれぞれ選ぶと、このデバイスで承認されます。承認するまで、そのリポジトリについてAzure DevOpsから読み込まれるものはありません。

GitComet Proは、リモートのURLを使って、ローカルのcloneをAzure DevOpsと対応付けます。次の形式はすべて認識されます。

```text
https://dev.azure.com/contoso/Website/_git/website
https://contoso@dev.azure.com/contoso/Website/_git/website
https://contoso.visualstudio.com/Website/_git/website
git@ssh.dev.azure.com:v3/contoso/Website/website
```

## トークンの有効期限が切れたとき

有効期限が切れたトークンや失効したトークンはAzure DevOpsに拒否され、接続に**Reconnect required**と表示されます。次の手順で直します。

1. 同じスコープで新しいトークンを作成するか、**Personal access tokens**で古いトークンを開いて**Regenerate**を選びます。
2. GitComet Proで接続のメニューを開き、**Reconnect**を選びます。
3. **Use a token**を選び、新しいトークンを貼り付けて、**Reconnect with token**を選びます。
4. リポジトリをもう一度承認します。接続し直すと承認は消えます。

## トラブルシューティング

**「Enter an Azure DevOps organisation or collection.」** **Organisation**フィールドが空です。Azure DevOpsのアドレスにある名前を入力してください。

**「Connected, but repositories could not be loaded.」** トークンは有効ですが、プロジェクトやリポジトリを一覧表示できません。トークンに**Project and Team: Read**と**Code: Read**があり、別の組織ではなくこの組織用に作成されていることを確認してください。その後、**Refresh repositories**を選びます。

**トークンがすぐに拒否される。** トークンの**Organization**が入力した組織と一致していて、有効期限が切れていないことを確認してください。組織の管理者が、ポリシーで個人用アクセストークンを制限していることもあります。トークンが許可されているか、管理者に確認してください。

**プルリクエストは読み込まれるが、コメントや投票に失敗する。** トークンにCode **Read**しかありません。Code **Read & write**で作成し、接続し直してください。

**パイプラインが読み込まれない、またはパイプラインの実行に失敗する。** トークンに**Build**がないか、実行には**Read & execute**が必要なのにBuild **Read**になっています。

**リポジトリが一覧にない。** 一覧には、正常な状態のプロジェクトにある、読み取り可能なGitリポジトリが表示されます。プロジェクトのメンバーであることを確認してから、**Refresh repositories**を選んでください。**Verify repository URL**を選んでclone用のURLを貼り付けることもできます。
