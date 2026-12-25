---
title: "ホスティングサービスの対応表"
navTitle: "ホスティングサービスの対応表"
description: "GitComet Proデスクトップアプリの操作を、ホスティングサービスとサーバーのバージョンごとに比較します。古いセルフホスト版も含みます。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 4
origin: ai
---

**GitComet Pro 1.0.5**で利用できる、ホスティングサービスごとの操作を比較します。この表は2026年11月25日に確認しました。**GHE.com**の列はPro 1.0.6についてのもので、2026年12月8日に確認しました。Pro 1.0.5は、データ所在地を指定したGitHub Enterprise Cloudには接続できません。**merge済みのプルリクエストのbranchを削除する**の行は、Pro 1.1.0についてのものです。Pro 1.0.4をGitHub Enterprise Serverで使っている場合は、[リリースの比較](#opening-a-private-pull-request-on-github-enterprise-server)をご覧ください。

**1.26+**のようなリンク付きのバージョンは、GitCometでその操作を使える、ホスティングサービス側の最初のリリースを示します。詳細を見るには、バージョンにポインターを合わせるか、選択してください。

<a href="./forge-support-matrix.csv" download>対応表の全体をダウンロード（CSV、英語）</a>。表計算ソフトでは、見出し行と**Area**、**Operation**の列を固定してください。

## 既知の問題

{% include "forge-support/known-issues.njk" %}

## よく使う操作の比較

{% include "forge-support/common-operations.njk" %}

## ホスティングサービスごとのすべての操作

お使いのホスティングサービスを開き、機能の分野を選びます。「プルリクエスト」にはGitLabのマージリクエストも含まれます。`github.com`のGitHub Enterprise Cloudアカウントでは、**GitHub.com**を使ってください。`.ghe.com`で終わるエンタープライズのアドレスでは、Pro 1.0.6以降が必要な**GHE.com**を使ってください。Gitea.comとCodebergでは、検出されたGiteaまたはForgejoのバージョンを使ってください。

{% include "forge-support/all-operations.njk" %}

## GitHub Enterprise Serverで非公開のプルリクエストを開く

**Pro 1.0.4**では、Exploreはプルリクエストを読み込む前にGitHub Enterprise Server (GHES)のバージョンを確認します。Pro 1.0.5は、Global Settingsにバージョンの警告が表示されていても、読み取りを試みます。この表は、正しいインスタンスに接続し、このデバイスで非公開リポジトリを承認し、認証情報に読み取りアクセスを与えていることを前提としています。対応表の全体にある**3.23.0-rc.1**は、リリース候補についてのものです。[接続の設定](../forge-connections/#approve-repositories) · [Pro 1.0.4のリリースノート](https://gitcomet.dev/pro/changelog/#v1.0.4)

{% include "forge-support/private-pull-requests.njk" %}

## セルの見方

{% from "forge-support/macros.njk" import status with context %}

| セル | 意味 |
| --- | --- |
| {{ status("Yes") }} | 選択した製品とバージョンで、GitCometがこの操作を提供しています。ライセンス、ローカルでのリポジトリの承認、アカウントのアクセス権、トークンのスコープ、リポジトリの設定、プルリクエストや実行の状態が影響することがあります。 |
| {{ status("No") }} | このサービスとバージョンでは、このビルドにその操作の専用機能がありません。ホスティングサービスのWebサイトやAPIでは利用できる場合があります。 |
| [1.26+](#from-gitea-1-26) | この操作には、同じホスティングサービスのより新しいリリースが必要です。この例では、GitCometはGitea 1.26以降でこの操作を提供します。 |
| {{ status("Known issue") }} | GitCometはこの操作を提供していますが、そのリクエストがサービス側のAPIと合わないか、設定済みのサーバーで失敗しました。影響を受けるバージョンと対処方法を見るには、強調表示されたセルを選択してください。 |
| **{{ "Browser" | supportLabel }}** / **{{ "N/A" | supportLabel }}** | 「ブラウザー」は、この操作のためにホスティングサービスのWebサイトを開くことを示します。「対象外」は、GitHubの入力数の上限のように、その行が別の製品に固有のものであることを示します。 |
| **{{ "Best effort" | supportLabel }}** | GHESのバージョンが、Pro 1.0.5の下限である3.20より古いか、不明です。GitCometは操作を試み、成功するかどうかはサーバーが決めます。これらのリリースについて記載したモードと制限にも、同じ条件が付きます。 |
| **{{ "Adapter only" | supportLabel }}** | GitCometはリクエストを組み立てられますが、Exploreでこの操作を提供するには、このプルリクエストに対する明示的な権限が必要です。ここでは、接続からその権限を得られません。ホスティングサービスのWebサイトを使ってください。 |
| **{{ "If enabled" | supportLabel }}** / **{{ "Licensed feature" | supportLabel }}** | リポジトリで、自動merge、GitHubのmerge queue、GitLabのmerge trainのうち該当するものが有効になっている必要があります。また、GitLabでライセンス機能が確認できた場合にだけ、GitCometは対応するレビューの判定を提供します。 |
| **{{ "Local" | supportLabel }}** / **{{ "Synced" | supportLabel }}** | 「ローカル」の下書きや確認済みファイルの印は、このデバイスに残ります。「同期あり」の印にはGitHubの確認済みファイル用のAPIを使い、サーバーに必要なフィールドがない場合は、進み具合をローカルに保存します。 |
| **{{ "Native review" | supportLabel }}** / **{{ "Draft notes" | supportLabel }}** | ネイティブの保留中のレビューは、送信するまでホスティングサービス側に保存されます。GitLabでは、公開するまで下書きのメモが1件ずつ保存されます。 |
| **{{ "Server search" | supportLabel }}** / **{{ "Loaded rows" | supportLabel }}** | 「サーバー側の検索」は、ホスティングサービスに問い合わせます。「読み込み済みの行」は、GitCometがすでに取得した結果だけを検索します。 |
| **{{ "Registered app" | supportLabel }}** / **{{ "Hosted only" | supportLabel }}** | ブラウザーでのサインインには、デスクトップのビルドにアプリの登録が必要です。Giteaの場合はGitea.com、Forgejoの場合はCodebergで利用できます。セルフホストのインスタンスではトークンを使います。 |
| **{{ "Per-PR REST" | supportLabel }}** / **{{ "Batched GraphQL" | supportLabel }}** | GitCometは、チェックの概要をプルリクエスト1件ずつ、または複数のプルリクエストについて1回のクエリで取得します。 |
| **{{ "Run ID" | supportLabel }}** / **{{ "Run lookup" | supportLabel }}** / **{{ "Server dependent" | supportLabel }}** | GitHubのワークフローを開始した後、GitCometは返されたIDで実行を開くか、新しい実行を検索します。「サーバーによる」は、どちらの応答にも対応することを示します。バージョンを検出できないGHESでは、手動の入力を25個まで使えるものとみなします。 |
| **{{ "No inputs" | supportLabel }}** / **{{ "YAML only" | supportLabel }}** / **{{ "Project upload" | supportLabel }}** | Bitbucket Cloudの**Run again**には、入力が空だとわかっている以前のパイプラインが必要です。Azureでは、YAMLパイプラインはアプリ内で開始し、クラシックパイプラインはWebサイトで開きます。GitLabは、プロジェクトへのアップロードに対してMarkdownの参照を返します。 |
| **{{ "Needs REST 7.1" | supportLabel }}** | GitCometはREST 7.1のリクエストを送信します。Microsoftの一覧では、Azure DevOps Server 2022がREST 7.0、Server 2022.1が7.1です。[MicrosoftのAPIバージョン一覧](https://learn.microsoft.com/en-us/rest/api/azure/devops/#api-and-tfs-version-mapping) |

## ホスティングサービスの最低バージョン

{% include "forge-support/versions.njk" %}

## テストの対象範囲

この表は、デスクトップアプリの操作について記載しています。アダプターのテストでは、製品とバージョンごとに、どの操作を提供すると示すかを確認します。ほかのテストでは、対応していない書き込みを、クライアントが送信前に止めることを確認します。これらの確認だけでは、ホスティングサービス側がどのエンドポイントを実装しているかは確かめられません。

- **GitHub.com。** デスクトップアプリの実際のセッションで、トークンでの接続とリポジトリの承認を確認しました。実際のリポジトリを使ったテストでは、プルリクエストの読み取り、下書きとレビュー可能の切り替え、branchの更新、mergeを確認しました。Pro 1.0.5のCIでは、merge queueの2つのリクエストもGitHubのGraphQLスキーマと照合しています。Pro 1.0.4は、キューから外すときに誤った入力を送信します。このリリースでキューから外すには、GitHubでプルリクエストを開いてください。[GitHubのキューから外すための入力](https://docs.github.com/en/graphql/reference/pulls#dequeuepullrequestinput)
- **データ所在地を指定したGitHub Enterprise Cloud (GHE.com)。** 試用エンタープライズで、きめ細かい権限のトークンと非公開リポジトリを使ったデスクトップアプリの実際のセッションにより、トークンでの接続、リポジトリの承認、プルリクエストとissueとActionsの一覧、プルリクエストの表示、そしてissueの作成、コメント、ラベル付け、担当者の割り当て、クローズ、再オープンを確認しました。デスクトップアプリのテストは、これらのセッションの記録を再生します。プルリクエストへの書き込み、ワークフローの実行、ログ、成果物はそこでは試しておらず、それらのセルはGitHub.comに準じます。きめ細かい権限のトークンでは、GitHubのどのホストでもプルリクエストのチェックの実行を読み取れません。[トークンの権限](../forge-connections/github/#token-permissions)
- **GitHub Enterprise Server。** リリースごとのテストで、GitHubが公開している3.18、3.19、3.20、3.21、3.22、3.23.0-rc.1のスキーマと、RESTのリクエストおよびGraphQLを照合しました。テストの対象は、承認済みの非公開プルリクエストの読み取りを含む、選択した操作です。テストはモックに対して実行しました。バージョン3.6と、バージョンを検出できない環境については、固定データに基づくテストがあります。たとえば、GitHubのドキュメントにはGHES 3.20のmerge queueの説明がありますが、GitCometはそこではキューの操作を提供していません。[GHES 3.20のmerge queue](https://docs.github.com/en/enterprise-server@3.20/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue)
- **GiteaとForgejo。** CIでは、Gitea 1.25.0、1.26.0、1.27.1とForgejo 17.0.2に対してデスクトップのアダプターを実行します。リポジトリの検出、承認済みの非公開プルリクエストの読み取り、そしてissueへの書き込みを別の経路で読み戻して確認します。Giteaでは、1.25.0でのスレッド解決のエラーと、新しい2つのリリースでの両方の状態変更も確認します。APIを直接使うテストでは、表示されている9つのバージョンすべてでプルリクエストのリアクションを追加、削除しましたが、デスクトップアプリにはリアクションの操作はありません。[GiteaのAPI](https://docs.gitea.com/api/1.27/) · [ForgejoのAPI](https://forgejo.org/docs/latest/user/api/usage/)
- **GitLabとAzure DevOps。** CIでは、GitLabのアダプターによるプロジェクトの検索、マージリクエストの一覧表示、パイプラインのジョブの一覧表示を、GitLab 19.5.1のスキーマと照合します。APIを直接使う別のテストでは、GitLab Self-ManagedとAzure DevOps Servicesからビルドの成果物をダウンロードしました。GitCometは、どちらについても成果物を直接ダウンロードする機能を提供していません。実際に使ったGitLabサーバーは、リリースを公開していませんでした。Azure DevOps Serverの要件は、デスクトップアプリのリクエストとMicrosoftのバージョン一覧に基づいています。[GitLabのジョブ成果物のAPI](https://docs.gitlab.com/api/job_artifacts/#download-job-artifacts-by-job-id) · [Azureのビルド成果物のAPI](https://learn.microsoft.com/en-us/rest/api/azure/devops/build/artifacts/list?view=azure-devops-rest-7.1)
- **Bitbucket。** CIでは、リポジトリの検索、プルリクエストの一覧表示、バージョン付きのプルリクエストの編集を、Data Center 8.18と10.2のスキーマと照合します。別のモックによるテストでは、Cloudのプルリクエストの一覧を確認し、デスクトップアプリが提供していないData Center 10.2のリポジトリ作成リクエストが受け付けられることを確認しました。実際のCloudリポジトリでは、廃止されたissueトラッカーがHTTP 410を返し、リポジトリの詳細は200を返しました。[Cloudのissueトラッカーの廃止](https://developer.atlassian.com/cloud/bitbucket/changelog/#CHANGE-3401) · [Data Center 10.2のOpenAPI](https://dac-static.atlassian.com/server/bitbucket/10.2.swagger.v3.json)

残りのセルは、デスクトップアプリの実装とバージョンの確認について記載しています。テストの対象は、選択したリクエスト、固定データ、実際の環境です。すべての操作とリリースについて、ホスティングサービス側が対応しているか、拒否するかを確かめるものではありません。
