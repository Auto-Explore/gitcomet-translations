---
title: "送信される内容とAIの無効化"
navTitle: "AI"
description: "GitComet ProのAI機能は、既定でオフになっています。使えるプロバイダー、各AI操作が送信する内容、AIを完全にオフにする方法を説明します。"
section: pro-ai
sectionTitle: "AI"
sectionOrder: 105
order: 1
reviewedVersion: "1.1.0"
origin: ai
---

GitComet ProはAIなしで使えます。AI機能はオンにするまでオフのままで、自分で選んで料金を支払うプロバイダーを使います。GitCometのサーバーがコードやリクエストを受け取ることはありません。

## AIのオンとオフ

Global Settings → **AI Providers**を開きます。**AI features**スイッチは、AIのすべての経路を制御します。オフの間は、AIに関する処理は一切実行されず、AIのビューは空のままです。

スイッチの下にある**Network**の行に、現在のリクエストの送信先がわかりやすい言葉で表示されます。たとえば「AI features are off. Nothing is contacted.」や「Requests go to api.example.com.」です。

## プロバイダー

プロバイダーごとにタイルとスイッチがあります。複数をオンにしている場合、リクエストは**Default**と表示されたプロバイダーに送信されます。変更するには**Make default**を選択します。

- **Local model**：Ollama、llama.cpp、LM Studioなど、手元のコンピューターで動くサーバーです。リクエストはこのコンピューターの外に出ません。
- **OpenAI compatible**：OpenRouterなど、OpenAI APIに対応した任意のエンドポイントを自分のキーで使います。
- **Anthropic Messages**：Anthropic APIを自分のキーで使います。
- インストールしてサインイン済みの**Claude Code**、**Codex**、**OpenCode**、**GitHub Copilot**のコマンドラインツール。

コマンドラインツールは、ユーザーのサインインを使って自身のプロバイダーにリクエストを送信するため、そのプロバイダーの利用規約が適用されます。commitメッセージ、説明、下書きの場合は、リクエストごとに1回、このデバイスの空のフォルダーで、ツールをオフにして実行されます。**Resolve using AI**とAIレビューレポートでは、選択したアクセス権限で、リポジトリの中でエージェントとして実行されます。

入力したキーは、OSのキーチェーンに保存されます。

## 各AI操作が送信する内容

AIにリクエストを送信する操作には、必ずAIマークが付いています。選択する前に、ツールチップで、何を依頼し、何を送信し、どのプロバイダー、モデル、推論レベルが回答するかを確認できます。たとえば、commitメッセージの下書きでは、stage済みの差分と最近のcommitの件名が送信されます。

GitComet ProのAI操作は次のとおりです。

- **Write a commit message with AI**によるcommitメッセージの下書き
- Historyの**AI**タブにある、各ブロックのメモと**Explain this change**
- Reviewの右クリックメニューにある**Explain**（クリックまたは選択した行が対象）
- Reviewの**Context**タブでの、変更全体のまとめの下書き
- Exploreでの、プルリクエストのタイトルと説明の下書き
- プルリクエストの[AIレビューレポート](/gitcomet-pro/ai-features/#ai-review-reports)。選んだコーディングエージェントがレビューし、管理役のモデルがその回答を指摘としてまとめます。
- **Resolve using AI**。GitCometだけでは解決できないconflictがmergeに残っている間、**Abort merge**の隣に表示されます。コーディングエージェントを、様子を確認できるセッションとして実行し、commitは行いません。

バックグラウンドで送信されるものはありません。リクエストが始まるのは、マークの付いた操作を選択したときだけです。
