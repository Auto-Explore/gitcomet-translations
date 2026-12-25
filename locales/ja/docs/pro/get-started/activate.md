---
title: "このデバイスでの有効化"
navTitle: "このデバイスでの有効化"
description: "コードを使ったGitComet Proへのサインイン、接続中のデバイスの確認、オフラインで作業するときの動作を説明します。"
section: pro-get-started
sectionTitle: "最初の一歩"
sectionOrder: 102
order: 3
reviewedVersion: "1.0.0"
origin: ai
---

GitComet Proには、デバイスごとに有効なライセンスが必要です。アプリからGitComet Proのアカウントにサインインすると、デバイスが有効になります。

## このコンピューターの接続

1. Global Settings → **Account**を開き、**Connect this machine**を選びます。ブラウザーが開きます。
2. アプリに、短いコードと、それを入力するアドレスが表示されます。
3. ブラウザーで、求められた場合はアカウントにサインインします。**Connect a device**で、GitComet Proに表示されたコードを入力します。
4. ページに**Device connected**と表示されます。アプリに戻ると、ライセンスが確認され、ロックが解除されます。

ライセンスが確認されるまで、Proはライセンス画面を表示します。開いているリポジトリと途中の作業は、その後ろにそのまま残ります。

## デバイス

[pro.gitcomet.dev](https://pro.gitcomet.dev/)にあるアカウントの**Devices**ページには、GitComet Proがあなたのアカウントでサインインしているコンピューターがすべて表示されます。使わなくなったコンピューターや紛失したコンピューターの横にある**Revoke**を選ぶと、そのコンピューターはライセンスを確認できなくなります。デバイス側では、Global Settings → **Account** → **Sign out**でサインアウトできます。

## オフラインでの作業

ライセンスを確認するたびに、デバイスは署名付きライセンスを受け取り、しばらくの間オフラインでも使えます。期限が切れると、Proに**Your licence needs a check**と表示されます。インターネットに接続し、**Check licence**を選んで続けてください。

オフラインでの作業が影響するのは、ライセンスの確認だけです。Gitとホスティングサービスとの接続は、それぞれのネットワークアクセスを使い、GitCometのサーバーを通りません。
