---
title: "GitComet Pro"
navTitle: "概要"
description: "GitComet ProでGitCometに何が加わるか、何が必要か、どこから始めるかを説明します。6つのホスティングサービスのプルリクエストを、デスクトップでレビューして承認できます。"
section: pro-overview
sectionTitle: "概要"
sectionOrder: 101
order: 1
reviewedVersion: "1.1.0"
origin: ai
---

GitComet Proは、GitCometの有料版です。同じデスクトップ用のGitクライアントに、プルリクエストのレビュー、ホスティングサービスのワークスペース、任意で使えるAIが加わります。[オープンソース版のドキュメント](/)の内容はすべてProにも当てはまります。ここでは、Proで加わるものだけを説明します。

## Proで加わるもの

- **Review**では、プルリクエスト、ローカルbranch、作業ツリー、リンクされたworktreeを、お使いのコンピューターのGitから1つの画面で読めます。ファイルを確認済みにし、行にコメントし、最後の判定をホスティングサービスに投稿します。[レビューの受信箱](/pro/review/)をご覧ください。
- **Explore**には、承認済みの各リモートのプルリクエスト、issue、CIの実行が一覧表示されます。ホスティングサービスが対応していれば、merge、自動merge、merge queue、再実行も使えます。[チェックとmerge](/pro/review/checks-and-merging/)をご覧ください。
- **Forge connections**では、GitHub、GitLab、Azure DevOps、Bitbucket、Gitea、Forgejoに接続できます。ホスト型でもセルフホストでもかまいません。複数のアカウントを同時に接続できます。[ホスティングサービスへの接続](/pro/forge-connections/)をご覧ください。
- **コーディングエージェント**：Claude Code、Codex、OpenCode、Copilot CLIなど、すでに使っているエージェントが、履歴の横にセッションとして表示されます。
- **任意で使えるAI**：自分のプロバイダーで、commitメッセージの下書き、Reviewでの説明、プルリクエストのAIレビューレポート、mergeのconflictの手助けを利用できます。オンにするまで、AIはオフのままです。[送信される内容とAIの無効化](/pro/ai/)をご覧ください。

## Proに必要なもの

- GitComet Proのアカウントとライセンス。アカウントは、サインイン、ライセンス、更新にだけ使われます。[このデバイスでの有効化](/pro/get-started/activate/)をご覧ください。
- 無料版と同じGit 2.53以降。
- ホスティングサービスの機能を使うには、そのサービスのアカウント。認証情報は、デバイスのOSのキーチェーンに保存されます。

リポジトリ、プルリクエスト、コメント、ホスティングサービスのトークンがGitCometのサーバーを通ることはありません。デスクトップアプリが、お使いのホスティングサービスと直接通信します。

## ここから始める

1. [GitComet Proのインストール](/pro/get-started/install/)
2. [このデバイスでの有効化](/pro/get-started/activate/)
3. [ホスティングサービスへの接続](/pro/forge-connections/)と[リポジトリの承認](/pro/forge-connections/approve-repositories/)
4. [プルリクエストのレビュー](/pro/review/review-a-pull-request/)

各バージョンのリリースノートは、[GitComet Proの変更履歴](https://gitcomet.dev/pro/changelog/)にあります。

[GitComet Proのリファレンス](/gitcomet-pro/)では、プロジェクトとプロファイル、シングルサインオン、プライバシーとサポート、[ホスティングサービスの対応表](/gitcomet-pro/forge-support-matrix/)を説明しています。
