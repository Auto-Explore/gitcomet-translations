---
title: "Gitの基本"
description: "このセクションは、Gitを初めて使う人に向けたものです。Gitとは何か、どのように動くのかの概要を説明します。"
section: Getting Started
sectionTitle: "最初の一歩"
sectionOrder: 3
order: 3
origin: ai
---

## Gitとは

一言でいえば、Gitは分散型のバージョン管理システム（DVCS）です。Gitはファイルの変更を時系列で記録し、リポジトリのどのcloneにもプロジェクトの完全な履歴が含まれます。そのため、中央のサーバーに頼らず、履歴の確認、commit、過去の変更の見直しをローカルで行えます。それでも、GitHubやGitLabのようなサービスは便利です。チームがリポジトリを公開し、変更をやり取りし、同じプロジェクトで共同作業するための共有の場所を提供してくれるからです。

## トピック

- [リポジトリ](./repository/)
- [clone](./clone/)
- [init](./init/)
- [worktree](./worktree/)
- [ファイルの状態](./file-states/)
- [staging area](./staging-area/)
- [差分](./diff/)
- [commit](./commit/)
- [履歴とHEAD](./history-and-head/)
- [branch](./branch/)
- [fetch、pull、push](./fetch-pull-and-push/)
- [merge](./merge/)
- [mergeのconflict](./merge-conflicts/)
- [rebase](./rebase/)
- [cherry-pick](./cherry-pick/)
- [stash](./stash/)
- [submodule](./submodules/)

## Gitでよく使う用語

| 用語 | 意味 |
| --- | --- |
| [branch](./branch/) | 名前の付いた開発の流れです。実際には、branchはその流れの最新のcommitを指す、動かせるラベルです。 |
| [cherry-pick](./cherry-pick/) | `git cherry-pick`コマンドは、既存のcommit 1つの変更を、元のbranch全体をmergeせずに、現在のbranchに新しいcommitとして適用します。 |
| [checkout](./history-and-head/) | 別のbranchやcommitに切り替えるためのGitのコマンドです。以前からのGitの使い方では、`git checkout`は新しいbranchを作って切り替えるのにも使われます。 |
| [clone](./clone/) | `git clone`コマンドは、履歴とremoteの情報を含めて、既存のリポジトリの新しいローカルコピーを作ります。 |
| [commit](./commit/) | commitは、stage済みの変更を、メッセージとメタデータとともにリポジトリの履歴に保存したスナップショットです。通常は`git commit`コマンドで作ります。 |
| commitハッシュ | Gitがcommitに割り当てる一意の識別子です。プロジェクトの履歴の正確な1点を指し示せます。 |
| 認証情報マネージャー | tokenやパスワードなどの認証情報を安全に保管し、Gitの操作のときに渡すツールです。 |
| [差分](./diff/) | ファイル、commit、branchの2つのバージョンの間で何が変わったかを示す比較です。コマンドラインでは、通常`git diff`で確認します。 |
| fast-forward | 統合すべき別のbranchの履歴がないため、Gitがbranchのポインターを前に進めるだけで済むmergeの一種です。 |
| [fetch](./fetch-pull-and-push/) | `git fetch`コマンドは、更新されたcommitとリモートのbranchの情報をダウンロードします。現在のbranchやworktreeが自動的に変わることはありません。 |
| [ファイルの状態](./file-states/) | 未追跡、変更済み、stage済み、commit済みなど、Gitにおけるファイルの現在の状態です。 |
| forkしたリポジトリ | リポジトリの別のコピーです。通常は別のアカウントに作り、元のリポジトリとは独立して作業できます。 |
| [HEAD](./history-and-head/) | リポジトリの履歴における現在の位置をGitが呼ぶ名前です。通常は、現在checkoutしているbranchまたはcommitを指します。 |
| [履歴](./history-and-head/) | リポジトリに時系列で保存されたcommitの記録です。プロジェクトがどのように変わってきたかを示します。 |
| HTTPS | Gitがリモートのリポジトリに接続し、ネットワーク経由でデータを転送するために使えるWebベースのプロトコルです。 |
| [init](./init/) | `git init`コマンドは、ディレクトリに新しいGitリポジトリを作ります。 |
| Large File Storage | Git LFSと呼ばれる拡張機能です。大きなファイルを通常のGitオブジェクトの保存場所の外に置き、リポジトリには軽い参照だけを残します。 |
| [ローカルリポジトリ](./repository/) | 自分のコンピューターにあるGitリポジトリのコピーです。履歴、branch、ローカルのcommitを含みます。 |
| [merge](./merge/) | `git merge`コマンドは、fast-forwardするかmerge commitを作ることで、別の開発の流れを現在のbranchに統合します。 |
| [mergeのconflict](./merge-conflicts/) | Gitが2つの変更を自動的に統合できず、最終的な結果を人が決める必要がある状態です。 |
| merge commit | 2つの履歴の流れを1つに統合するときにGitが作るcommitです。通常は、あるbranchを別のbranchにmergeした後にできます。 |
| [pull](./fetch-pull-and-push/) | `git pull`コマンドは、リモートの変更をfetchしてから統合し、現在のローカルbranchに取り込みます。 |
| プルリクエスト | あるbranchやforkの変更をレビューし、別の共有branchにmergeするよう求める依頼です。GitHubのようなホスティングサービスで広く使われています。 |
| [push](./fetch-pull-and-push/) | `git push`コマンドは、ローカルのcommitをリモートのリポジトリに送り、ほかの人がアクセスできるようにします。 |
| [rebase](./rebase/) | `git rebase`コマンドは、commitを別の基点のcommitの上に適用し直します。branchの履歴は新しいcommitとして書き換えられます。 |
| [リポジトリ](./repository/) | ディスク上に見える作業ファイルと、保存した変更を記録するGitの履歴を含む、Gitプロジェクトの全体です。 |
| [リモートリポジトリ](./repository/) | 別の場所にホストされたリポジトリのコピーです。fetch、pull、pushの相手になります。 |
| Secure Shell（SSH） | Gitが認証とリモートのリポジトリとの通信に使える安全な接続方式です。多くの場合、SSH鍵を使います。 |
| commitのsquash | 複数のcommitを1つにまとめ、履歴を短く整理することです。 |
| squash merge | branchのすべての変更を、対象のbranchに1つの新しいcommitとして記録するmergeの方法です。 |
| [stage](./staging-area/) | 現在の編集を一度にすべてcommitするのではなく、次のcommitに入れる変更を選ぶことです。 |
| [stash](./stash/) | `git stash`コマンドは、commitしていない変更を一時的に保管します。別の作業に切り替えて、後で元に戻せます。 |
| [submodule](./submodules/) | 別のリポジトリの中で、特定のcommitとして追跡される独立したGitリポジトリです。 |
| 追跡branch | 対応するリモートのbranchを追うように設定されたローカルbranchです。fetch、pull、変更の比較がしやすくなります。 |
| トランクbranch | リポジトリの中心となる共有branchです。多くは`main`や`master`という名前で、プロジェクトの主要な履歴を保ちます。 |
| upstream | ローカルbranchが既定で追跡するリモートのbranchです。一度設定すると、`git pull`や`git push`などのコマンドは、通常そのupstream branchを自動的に使います。 |
| [worktree](./worktree/) | 現在checkoutされているディスク上のファイルです。ローカルで見たり編集したりできます。 |
