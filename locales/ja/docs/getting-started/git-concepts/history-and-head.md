---
title: "履歴とHEAD"
reviewedVersion: "0.4.0"
description: "Gitの履歴とHEAD、そして現在のbranchやcommitがcommitグラフとどう関係するかを説明します。"
section: Getting Started
sectionTitle: "最初の一歩"
sectionOrder: 3
order: 11
origin: ai
---

Gitの履歴はリポジトリのcommitのつながりで、HEADはその履歴の中での現在の位置を指します。

この2つはGitの基本です。ほとんどの操作は、履歴の中を移動するか、履歴に新しいcommitを追加するものだからです。

## Gitの履歴とは

Gitの履歴は、リポジトリに時間とともに保存されてきたcommitの記録です。

それぞれの[commit](../commit/)はプロジェクトの状態を記録し、通常は1つの親commitを指します。最初のcommitには親がなく、merge commitには2つ以上あります。[branch](../branch/)が関わると、履歴は1本の直線よりもグラフとして理解する方が正確ですが、初心者のうちは、保存されたプロジェクトの状態の並びと考えると分かりやすくなります。

履歴から次のことが分かります。

- 時間とともに何が変わったかを見る。
- 変更がいつ加えられたかを理解する。
- プロジェクトの古いバージョンと新しいバージョンを比較する。
- 必要なら以前のcommitに戻る。

## HEADの意味

`HEAD`は、リポジトリの履歴の中での現在の位置を表すGitの名前です。

ほとんどの場合、`HEAD`は現在checkoutしているbranchを指します。つまり、新しいcommitはそのbranchに追加され、`HEAD`も一緒に進みます。

例えば、

```text
A --- B --- C  main
            ^
            HEAD
```

この例では、`HEAD`は`main`にあり、`main`はcommit `C`を指しています。

## HEADと現在のbranch

branchを切り替えると、`HEAD`はcheckoutしたbranchに移動します。

```text
Before switching:

A --- B --- C  main
       \
        D --- E  feature
                ^
                HEAD

After switching to main:

A --- B --- C  main
            ^
            HEAD
       \
        D --- E  feature
```

そのため、branchを切り替えると次のものが変わることがあります。

- 見ているcommit。
- worktreeに表示されるファイル。
- 新しいcommitが追加されるbranch。

`HEAD`がよくリポジトリの中の「現在いる場所」と説明されるのも、このためです。

## 分離したHEAD

`HEAD`がbranchではなくcommitを直接指すことがあります。これを**分離したHEAD**（detached HEAD）の状態と呼びます。

branchの先端ではなく、特定のcommitをcheckoutすると起こります。

分離したHEADは、それ自体が間違いや危険というわけではありません。ただし、そこで作成した新しいcommitは、branchを作成しない限り、通常のbranch名に結び付きません。

## GitCometでの履歴とHEAD

GitCometでは、リポジトリの履歴と、その中での現在の位置の両方が分かります。

次のものが含まれます。

- commitの一覧またはグラフ。
- 現在のbranch。
- 現在checkoutしているcommit。
- ローカルbranchとリモートbranchの関係。

履歴と`HEAD`を理解すると、他の多くのGitの操作も考えやすくなります。特に、[branch](../branch/)の切り替え、[rebase](../rebase/)、[conflictの解決](../merge-conflicts/)がそうです。

## 履歴の絞り込みと調査

GitCometの履歴モードには、到達できるすべてのcommit、最初の親だけの履歴、mergeを除く、mergeのみ、すべてのbranchがあります。作成者のフィルターや[ファイル履歴タブ](/getting-started/reviewing-changes/#file-history)を使うと、結果を絞り込めます。commitを選択すると、checkoutせずにそのファイルを確認できます。履歴の一覧にフォーカスがあるときは、`Up` / `Down`、`PageUp` / `PageDown`、`Home` / `End`で選択を移動できます。

グラフでは、同じ名前のローカルbranchとリモートbranchは同じ色のレーンになります。まだどのリモートbranchにもないcommitは、破線のレーンと中抜きの点で表示されます。Global Settings → **Git log** → **Highlight selected commit lane**をオンにすると、mergeを選択したときに、そのすべての親も強調表示されます。

履歴の行を右クリックすると、commitのメニューが開きます。そのcommitにあるbranchとtagは、commit自体の操作の上にグループとして表示されます。グループを展開すると、そのrefの操作が表示されます。commitの操作には、次のサブメニューがあります。

| サブメニュー | 操作 |
| --- | --- |
| **Compare** | commitに比較用の印を付けるか、作業ツリーまたは印を付けたリビジョンと比較します。 |
| **Rebase** | そのcommitへの通常のrebaseと対話的なrebase。 |
| **Merge** | 既定のmergeと、fast-forwardしないmerge。別のbranchでは**Squash into current**も使えます。 |
| **Export** | **Patch**、複数選択用の**Patch multiple commits**、**Copy changes to clipboard**。 |
| **Reset** | **Reset soft**、**Reset mixed**、**Reset hard**。 |

ローカルbranch、リモートbranch、リモート、tagのいずれかを右クリックして**Focus**を選ぶと、そこから到達できる履歴が表示されます。複数の項目に同時にフォーカスでき、現在の履歴モードも引き続き適用されます。項目を外すには**Stop focus**を選びます。履歴フィルターのメニューからフォーカスをすべて解除することもできます。

リモートの右クリックメニューには**Hide from history graph**もあります。非表示のリモートやそのbranchにフォーカスすると、その履歴が再び表示されます。

### ツール用refの非表示

Global Settings → **Git log** → **Hidden refs**では、**Hide tool and bookkeeping refs**を設定できます。既定ではオンです。**All branches**では、コーディングエージェントのチェックポイント、プルリクエストのref、Gitのノート、保守用のrefなど、特定のrefからしか到達できない履歴が非表示になります。HEADと、表示中のbranchから到達できるcommitは表示されたままです。

これらのrefも含めるには、主スイッチをオフにするか、名前空間ごとのスイッチを変更します。名前空間を追加するには、`refs/review`のような値を入力し、Enterキーか**Add**を押します。ワイルドカードは使えません。リモートbranchを非表示にするには、代わりにリモートの右クリックメニューを使います。この設定はすべてのワークスペースウィンドウに適用されます。組み込みの名前空間については、[非表示refのリファレンス](https://github.com/Auto-Explore/GitComet/blob/main/docs/hidden-refs.md)をご覧ください。

Global Settings → **Git log** → **Show graph gradient**で、グラフの横にあるレーンの色のグラデーションをオンまたはオフにします。

履歴の2つの時点の間の変更を見るには、[リビジョンの比較](/getting-started/reviewing-changes/#compare-commits-branches-and-tags)を使います。

## commit署名のバッジ

署名の検証は、Gitログが遅くなることがあるため、アップグレード後も含めて**既定ではオフ**です。Global Settings → **Git log** → **Verify commit signatures**を有効にすると、表示中のcommitと選択したcommitを確認します。GitCometは、ローカルの署名設定を使って署名を検証するようGitに依頼します。画面の外にある履歴をバックグラウンドで検証することはありません。

Gitは既定で、OpenPGP署名に`gpg`、X.509署名に`gpgsm`、SSH署名に`ssh-keygen`を使います。Global Settings → **Executables**には、**GPG**と**ssh-keygen**の状態が表示されます。バッジに独自の検証プログラムを使うには、ユーザーまたはシステムのGit設定でそのプログラムを指定します。

検証プログラムには、署名者の公開鍵と、必要な信頼設定へのアクセスが必要です。SSHによるcommit署名の設定は、SSHリモートの認証とは別のものです。

| バッジ | 意味 |
| --- | --- |
| Verified | 信頼された鍵による正しい署名です。 |
| Untrusted key | 署名は正しいものの、鍵がこのコンピューターで信頼されていません。 |
| Expired | 署名の有効期限が切れています。 |
| Expired key | 署名鍵の有効期限が切れています。 |
| Bad signature | 署名がcommitと一致しません。 |
| Revoked key | 署名鍵が失効しています。 |
| バッジなし | 検証がオフになっている、commitに署名がない、または鍵や検証プログラムがないなどの理由で検証を完了できませんでした。 |

鍵を読み込んだり信頼設定を変更したりした後は、検証を有効にした状態でGlobal Settings → **Executables** → **Recheck**を選ぶか、リポジトリを開き直して、キャッシュされた結果を更新します。Gitの結果を直接確認するには、リポジトリの中で次のコマンドを実行します。`COMMIT`はSHAまたはリビジョンに置き換えてください。

```bash
git log -1 --format='%G? %GK %GS' COMMIT
```

## reflog

reflogには、branchの切り替えや履歴の書き換えなど、参照のローカルでの動きが記録されます。コマンドパレットを開いて**Show Reflog**を選ぶと、GitCometの下部パネルでこれらの項目を確認できます。

reflogは、resetやrebaseの後に以前のcommitを見つけるのに役立ちます。自分のリポジトリだけにあるもので、共有の履歴やバックアップの代わりにはなりません。
