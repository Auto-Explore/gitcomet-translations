---
title: "fetch、pull、push"
reviewedVersion: "0.4.0"
description: "ローカルリポジトリとリモートの間で変更をやり取りするときの、fetch、pull、pushの違いを説明します。"
section: Getting Started
sectionTitle: "最初の一歩"
sectionOrder: 3
order: 14
origin: ai
---

fetch（フェッチ）、pull（プル）、push（プッシュ）は、ローカル[リポジトリ](../repository/)と[リモート](../repository/)の間で変更をやり取りするためにGitが使う主な操作です。

似ているように聞こえますが、働きは異なります。違いを理解することが大切です。1つは読み取るだけ、1つはリモートの作業を現在の[branch](../branch/)に取り込み、もう1つは自分の[commit](../commit/)を公開します。

## fetch

**fetch**は、新しいcommitや更新されたリモートbranchなど、新しい情報をリモートリポジトリからダウンロードしますが、現在の作業中のファイルは自動的に変更しません。

次に何をするか決める前に、リモートで何が変わったかを見たいときに役立ちます。

fetchした後は、次のことができます。

- 新しくダウンロードしたcommitを調べる。
- ローカルbranchをリモートbranchと比較する。
- [merge](../merge/)するか、[rebase](../rebase/)するか、待つかを決める。

fetchは現在のbranchを直接変更しないため、リモートの情報を更新する最も安全な方法です。

## pull

**pull**は、リモートの変更を現在のローカルbranchに取り込みます。

多くの設定では、pullは次の2つを意味します。

1. リモートから変更をfetchする。
2. その変更を現在のbranchに統合する。

統合は[merge](../merge/)として行われ、設定によっては[rebase](../rebase/)として行われます。

pullは便利ですが、現在のローカルbranchを変更し、worktreeも更新することがあるため、fetchより影響が大きくなります。

GitCometのPullでは、名前の付いたリモート上に、fetch済みのupstream branchが現在のbranchに設定されている必要があります。Pullを使えない場合は、先にupstreamを設定してください。理由はツールチップに表示されます。Pullは、すべてのbranchのfetchやrefの整理を先に行わず、そのupstream branchをfetchして統合します。他のリモートbranchを更新し、整理の設定を適用するには**Fetch all**を使います。

### 別のbranchからpullする

**Pull**メニューの**Pull from remote branch…**は、fetch済みのリモートbranchの検索できる一覧を開きます。1つ選ぶと、checkoutしているbranchにmergeします。可能な場合はfast-forwardします。branchのサイドバーメニューにある**Pull into current**は、そのbranchに対して同じことを行います。どちらもcheckoutしているbranchが必要ですが、upstreamは必要ありません。

checkoutしていないbranchを更新するには、[checkoutせずにbranchを更新またはpushする](../branch/#update-or-push-a-branch-without-checking-it-out)をご覧ください。

### 進行状況とキャンセル

進行状況カードには、現在の操作が表示されます。**Details**は**Git activity**を開き、**Stop**は操作をキャンセルします。キャンセルしても、Gitがすでに終えた作業は元に戻りません。続ける前にリポジトリを確認してください。コマンドが止まったままの場合は、[リモート操作のトラブルシューティング](/troubleshooting/#fetch-pull-push-or-clone-fails)をご覧ください。

## push

**push**は、ローカルのcommitをリモートリポジトリに送ります。

作業を共同作業者と共有したいとき、またはGitHubのような共有のリモートにバックアップしたいときに、通常pushします。

pushが送るのは、ローカルにあり、公開できる状態のcommitだけです。worktreeのcommitしていない変更は自動的には含まれません。

GitCometで現在のbranchの一部だけを公開するには、履歴でそのbranchのcommitを右クリックし、**Push up to here**を選びます。GitCometはそのcommitと祖先をpushし、それより新しいcommitはローカルに残します。

submoduleのあるリポジトリでは、submoduleのリモートにないsubmoduleのcommitを公開することになる場合、pushは止まります。[submoduleを含むcommitとpush](../submodules/#commit-and-push-with-submodules)をご覧ください。

## 簡単な覚え方

- **fetch**：「現在のbranchを変えずに、リモートの更新をダウンロードする。」
- **pull**：「リモートの更新を現在のbranchに取り込む。」
- **push**：「ローカルのcommitをリモートに送る。」

## よくある流れ

一般的な共同作業の流れは次のとおりです。

1. リモートに新しい作業があるかを見るためにfetchします。
2. リモートの変更を統合する準備ができたらpullします。
3. ローカルで変更し、stageしてcommitを作成します。
4. commitをpushして共有します。

実際にはチームによって流れが少し違うこともありますが、この3つの操作の基本的な目的は変わりません。

## GitCometでの表示

GitCometは、サイドバーと各[リポジトリタブ](#pull-and-push-marks-on-tabs)に、branchが対応するリモートbranchより進んでいるか遅れているかを表示します。

これにより、次のどれが必要そうかが分かります。

- リモートの情報を更新するためのfetch。
- upstreamの変更を取り込むためのpull。
- ローカルのcommitを公開するためのpush。

GitCometには、merge、rebase、fast-forwardのみ、可能な場合はfast-forward、というpullの方針があります。チームのワークフローに合うものを選んでください。fast-forwardのみのpullは、ローカルとリモートの履歴が分かれている場合、merge commitを作成せずに止まります。

commitボックスの**Commit & Push**は、commitとpushを1ステップで行います。macOSでは、`Cmd+Option+Down`でpull、`Cmd+Option+Up`でpushします。ツールバーからのpushでは、リポジトリの`pre-push`フックが必ず実行されます。スキップするのは、**Skip hooks**をオンにした**Commit & Push**だけです。[amendとフックのスキップ](/getting-started/#amend-and-skip-hooks)をご覧ください。

強制pushの流れでは、上書きする前に、リース（lease）を使ってリモートが想定した状態かどうかを確認します。公開済みのbranchを書き換えると共同作業者に影響することに変わりはないため、使う前にbranchとリモートを確認してください。

認証の確認画面とSSHリモートについては、[SSH鍵](/getting-started/ssh-keys/)をご覧ください。

## 自動fetch

開いているリポジトリのリモートの情報を最新に保つには、Global Settings → **Remotes**で**Automatically fetch repositories**を有効にします。既定ではオフです。**Fetch interval (minutes)**の既定値は30で、5から1,440までの整数を指定できます。自動fetchは**Fetch all**のリモートの選択と整理の設定を使います。pull、merge、rebase、ファイルのcheckoutは行いません。

この設定は、選択していないリポジトリタブも含め、開いているすべてのワークスペースウィンドウに適用され、GitCometを最小化している間もfetchは続きます。閉じたワークスペースウィンドウは対象外です。fetchの設定が同じリンクされたworktreeは、fetchの予定を共有します。リモートに新しい変更がない非アクティブなリポジトリは、確認の頻度が下がります。

**Pull**のドロップダウンを開くと、自動fetchの結果、最後に成功したfetchの日時、失敗や次の試行の情報が表示されます。自動fetchは、保存済みの認証情報とロック解除済みのSSH鍵を使い、サインインの確認画面は開きません。リモートで認証が必要な場合は、**Fetch all**で認証を済ませてください。接続できないサーバーは、しばらく待ってから再試行されます。サインインが必要なリモートは、手動のfetchが成功するまで一時停止します。

予定と復旧の詳細は、[自動fetchのリファレンス](https://github.com/Auto-Explore/GitComet/blob/main/docs/automatic-fetch.md)をご覧ください。

## タブに表示されるpullとpushの印

現在のbranchとそのupstreamが異なるとき、リポジトリタブには頭文字の代わりに印が表示されます。

| 印 | 意味 |
| --- | --- |
| **↓N** | pullするcommitがN個あります。 |
| **↑N** | pushするcommitがN個あります。 |
| **↓↑** | pullするcommitとpushするcommitの両方があります。 |

99を超える数は**99+**と表示されます。タブにカーソルを合わせると、branch、そのupstream、それぞれの方向の数が表示されます。灰色の印は最後に分かっていた情報で、古い可能性があります。

印は、選択しているかどうか、自動fetchがオンかオフかに関係なく、どのタブにも表示されます。GitCometはリモートに接続せず、ディスク上のbranchから印を読み取ります。そのため、リモートの新しいcommitはfetchの後に表示されます。

## tagをpushする

Pushメニューには、tagに関する2つの操作があります。

- **Push with annotated tags**は、Gitの`--follow-tags`の動作を使い、branchと、そのcommitから到達できる注釈付きtagを公開します。
- **Push with all tags**は、`--tags`を使い、軽量tagや現在のbranchの外にあるtagも含めて、ローカルのすべてのtagを公開します。

pushする前に確認画面を見てください。新しいtagと、リモートのtagとの衝突が一覧で表示されます。どちらの操作も、既存のリモートtagを強制的に上書きしません。プレビューは試しの実行で、実際のpushでは通常のGitの認証を使います。
