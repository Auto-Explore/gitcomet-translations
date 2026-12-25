---
title: "branch"
description: "Gitのbranchとは何か、どのように動くか、ローカルとリモートのbranchの追跡がどう働くかを説明します。checkoutせずにbranchを更新またはpushする方法と、GitCometでのGit Flowの使い方も紹介します。"
section: Getting Started
sectionTitle: "最初の一歩"
reviewedVersion: "0.4.0"
sectionOrder: 3
order: 12
origin: ai
---

branch（ブランチ）は、[リポジトリ](../repository/)の中にある名前の付いた開発の流れです。実際には、branchはcommitを指すラベルで、そのbranchに新しいcommitを追加すると、ラベルも一緒に前へ進みます。

branchはGitの中心となる考え方の1つです。ある変更に取り組みながら、別の変更に影響を与えずに済むからです。安定した共有の作業は通常`main`に置き、新機能は`feature/login`、不具合の修正は`fix/startup-crash`のようなbranchで進めます。それぞれのbranchが、その作業にcommit履歴の中での居場所を与えます。

## branchがある理由

branchがあると、次のことが簡単になります。

- 機能、修正、実験をそれぞれ独立して進める
- 未完成の作業を安定したコードから分けておく
- 全員が同じ履歴に直接commitしなくても共同作業できる
- 共有branchにmergeする前に変更をレビューする

branchがなければ、すべての変更は1本の続いた履歴の中で行うことになります。特に複数の人が同じリポジトリで作業する場合、すぐに管理が難しくなります。

## branchの考え方

branchは、一連の作業の最新のcommitに付いた、動かせる名前だと考えると分かりやすくなります。

```text
A --- B --- C  main
            ^
            HEAD
```

この例では、`main`がcommit `C`を指し、`HEAD`は現在checkoutしているbranchが`main`であることを示しています。

現在checkoutしているbranchに新しいcommitを追加するときも、考え方は同じです。たとえば、`main`がcommit `A`を指していて、その上に新しいcommit `B`を作成すると、次のようになります。

- `A`は`B`の親commitになります
- `B`は、branch `main`が指す新しいcommitになります
- `HEAD`は`main`と一緒に動き、`B`を指します

```text
Before:

A  main
^
HEAD

After committing B on main:

A --- B  main
      ^
      HEAD
```

例えば、

1. `main`から始めます。
2. `feature/login`という新しいbranchを作成します。
3. 最初は、どちらのbranch名も同じcommitを指しています。
4. `feature/login`で新しいcommitを2つ作成します。
5. `feature/login`は新しいcommitまで進み、`main`は元の場所に残ります。

```text
Before new work:

A --- B  main, feature/login

After two commits on feature/login:

A --- B  main
       \
        C --- D  feature/login
                 ^
                 HEAD
```

Gitのbranchが軽いのはこのためです。branchを作成しても、Gitはリポジトリ全体をコピーしません。基本的には、同じcommitグラフの中にポインターをもう1つ作るだけです。

## 現在のbranch

作業中は通常、現在のbranchが1つあります。新しいcommitは、そのbranchに追加されます。

別のbranchに切り替えると、Gitはcheckoutしたbranchに合わせてworktreeを更新します。そのため、branchを切り替えると、手元に見えるファイルが変わることがあります。

```text
HEAD -> main

or after switching:

HEAD -> feature/login
```

現在のbranchと`HEAD`の関係は[履歴とHEAD](../history-and-head/)で説明しています。簡単に言えば、`HEAD`は通常、現在checkoutしているbranchを指します。

## branchの作成と切り替え

よくある流れは次のとおりです。

1. `main`などのbranchから始めます。
2. これから行う作業のために新しいbranchを作成します。
3. そのbranchで変更をcommitします。
4. 後で、チームのワークフローに合わせてその作業をmergeまたはrebaseします。

branchを作成すると、別の場所を明示しない限り、現在のcommitから始まります。この開始点は重要です。branchがどの履歴から始まるかが決まるからです。

branchを切り替えても、commitは削除されません。表示し、続きを進める開発の流れが変わるだけです。Gitがbranchの切り替えを止める場合、多くはcommitしていない変更が上書きされるためです。先にcommit、stash、または破棄する必要があります。

## cloneした後のbranch

リポジトリを[clone](../clone/)すると、Gitはリポジトリの履歴のローカルコピーをコンピューターに作成し、作業用にbranchを1つcheckoutします。

一般的なcloneでは次のようになります。

- 現在のローカルbranchが1つできます。多くの場合は`main`です
- Gitはリモートリポジトリのbranch情報も記録します
- そのリモートには通常`origin`という名前が付きます

つまり、cloneしても、使えるbranchがずっと1つだけというわけではありません。出発点になるローカルbranchが1つでき、リポジトリの他のbranchも利用できます。

## ローカルbranch

ローカルbranchは、手元のリポジトリの中にあるbranchです。

次のように使うbranchです。

- 別の作業に移るときに切り替える
- 自分のコンピューターで直接commitする
- 機能の開発、修正、実験をローカルで行う

`feature/login`をローカルで作成した場合、リモートリポジトリにpushするまで、そのbranchは自分のコンピューターにしかありません。

## リモートbranchと追跡

GitHubのようなサービスで共有しているリポジトリには、リモートbranchもあります。日常のGitの利用では、通常`origin/main`や`origin/feature/login`のような名前で表示されます。

これらの名前から、次のようなことが分かります。

- リモートにどのbranchがあるか
- ローカルbranchが進んでいるか、遅れているか
- 次のpushやpullの相手がどこか

追跡branchは、リモートのbranchに追従するように設定したローカルbranchです。たとえば、ローカルの`main`は`origin/main`を追跡できます。

```text
Local repository           Remote repository

main  ------------------>  origin/main
feature/login ---------->  origin/feature/login
experiment                 (no remote branch yet)
```

上の矢印は追跡の関係を表すもので、リポジトリ全体のコピーではありません。

ローカルbranchがリモートbranchを追跡していると、Gitは次のことが分かります。

- `git pull`は、そのリモートbranchの変更をローカルbranchに取り込む
- `git push`は、ローカルのcommitをそのリモートbranchに送る
- 進み・遅れの数は、そのリモートbranchと比較する

最初に設定した後、毎日のGitの作業が自動的に感じられるのは、この追跡の関係があるからです。

## ローカルbranchと追跡branch

この2つの用語は関連していますが、同じ意味ではありません。

- ローカルbranchは、ローカルリポジトリにあるすべてのbranchです。
- 追跡branchは、upstreamのリモートbranchを設定したローカルbranchです。

つまり、

- 追跡branchはすべてローカルbranchです
- ローカルbranchがすべて追跡branchとは限りません

たとえば、何も追跡しないローカルだけの実験用branchを作成することも、`origin/feature/login`に追従するためのbranchを作成することもできます。

このページではbranchの仕組みを中心に説明しています。ネットワークに関する内容は、[リポジトリ](../repository/)と[fetch、pull、push](../fetch-pull-and-push/)をご覧ください。

## GitCometでのbranch

GitCometでは、branchの情報から大切なことがすぐに分かります。

- 現在どのbranchにいるか
- 見ているのが主な開発の流れか、脇のbranchか
- 現在の作業が、他のbranchや共有の履歴とどう関係しているか
- ローカルbranchがリモートbranchとつながっているか

これが重要なのは、多くのGitの操作が現在のbranchに左右されるためです。commit、pull、push、merge、rebaseは、すべて特定のbranchの上で行います。

### checkoutせずにbranchを更新またはpushする

現在のbranch以外のローカルbranchを右クリックし、**Update or push**を開きます。

| 操作 | 内容 |
| --- | --- |
| **Fast-forward to upstream** | 最後にfetchした時点のupstreamまでbranchを進めます。 |
| **Fetch and fast-forward** | そのupstream branchだけをfetchし、branchをそこまで進めます。 |
| **Push branch** | branchのcommitをupstreamにpushします。upstreamがない場合は、リモートとbranchを尋ねるダイアログが表示されます。 |
| **Set upstream branch**または**Change upstream branch** | branchをリモートbranchに関連付けます。 |

どちらの更新もfast-forwardだけを行うため、merge commitを作成することも、ローカルのcommitを破棄することもありません。リンクされたworktreeでcheckoutしているbranchは、そのworktreeの中で更新されます。このとき、そのworktreeに未commitの変更がないことが必要です。コマンドパレットには**Fetch and Fast-Forward Branch**と**Push Branch**があります。

別のbranchを現在のbranchに取り込むには、そのbranchのメニューで**Pull into current**を使います。[fetch、pull、push](../fetch-pull-and-push/#pull-from-another-branch)をご覧ください。

### branchの削除

mergeされていないなどの理由でGitがbranchの削除を拒否すると、**Delete branch anyway?**というタイトルの通知に強制コマンドが表示され、**Delete anyway**と**Cancel**を選べます。

### Git Flow

GitCometはGit Flowを自分で実行するため、何もインストールする必要はありません。git-flow AVH、git-flow-next、Sourcetreeで設定したリポジトリでも使えます。

1. **Repository Settings** → **Git Flow**を開き、**Classic**、**GitHub flow**、**GitLab flow**などのプリセットを選び、branchを確認して**Set up**を選びます。
2. 操作バーの**Git Flow**バッジで、branchの開始、完了、更新を行います。バッジのメニューでは、おすすめの次の操作が最初に表示されます。macOSでは`Cmd+Option+F`、WindowsとLinuxでは`Shift+Alt+F`で同じメニューが開きます。

どのコマンドも、まずfetchし、実行前にconflictをプレビューします。完了の操作では、merge、tagの作成、push、branchの削除を1ステップで行えます。conflictでコマンドが止まると、操作バーに**Continue**と**Abort**が表示されます。完了した後は、何もpushしておらず、worktreeも削除していない間、**Undo**を使えます。

プリセット、branchの種類、フック、共有の`.gitflow`ファイルについては、[Git Flowガイド](https://github.com/Auto-Explore/GitComet/blob/main/docs/git-flow.md)をご覧ください。
