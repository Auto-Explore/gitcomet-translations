---
title: "submodule"
description: "Gitのsubmoduleとは何か、プロジェクトがなぜ使うのか、そしてGitCometがsubmoduleのcheckoutを親リポジトリとどうそろえるかを説明します。"
section: Getting Started
sectionTitle: "最初の一歩"
reviewedVersion: "0.4.0"
sectionOrder: 3
order: 20
origin: ai
---

submodule（サブモジュール）は、親リポジトリの中で特定のリビジョンとして追跡される、独立したGitの[リポジトリ](../repository/)です。

言い換えると、あるリポジトリは、別のリポジトリを入れ子の依存関係として含めることができます。両者の履歴が1つのリポジトリに混ざることはありません。

## プロジェクトがsubmoduleを使う理由

別のリポジトリを、独立したGitプロジェクトのまま含めたいときに、プロジェクトはsubmoduleを使います。

次のような場合に役立ちます。

- プロジェクトが、別に管理されているリポジトリに依存している。
- 共有コンポーネントを複数のリポジトリで再利用している。
- 入れ子のリポジトリのどのリビジョンを使うかを、親プロジェクトが正確に管理したい。

submoduleはリポジトリをつなぐ方法の1つですが、多くの場合、基本的なGitのワークフローより高度です。

## 親リポジトリが保存するもの

親リポジトリは、submoduleの履歴全体を自分の通常のファイル履歴にコピーするわけではありません。

代わりに、submoduleのリポジトリの特定のcommitへの参照を記録します。つまり親リポジトリは、「ここでは入れ子のリポジトリのこのバージョンを使う」と示しているのです。

submoduleが更新されると、親リポジトリは新しいsubmoduleのcommitへの新しい参照を記録します。

## submoduleが分かりにくい理由

submoduleは強力ですが、把握すべきGitの状態がもう1層増えます。

submoduleを扱うときは、次の点を覚えておく必要があります。

- 親リポジトリとsubmoduleは別々のリポジトリです。
- それぞれに独自の履歴と状態があります。
- submoduleの内容を更新することと、それへの参照を親リポジトリでcommitすることは別の作業です。

## 気を付けること

リポジトリがsubmoduleを使っている場合、次の点に気を付けます。

- submoduleも初期化される方法でリポジトリをcloneする。
- 親リポジトリが指すsubmoduleのcommitが、現在checkoutされているcommitと異なる場合に気付く。
- 必要に応じて、submoduleの変更と、親リポジトリの更新されたsubmoduleの参照の両方をcommitする。

Gitを使い始めたばかりなら、submoduleは別のリポジトリの中にリンクされたリポジトリであり、通常のファイルより少し注意して管理する必要がある、と理解しておけば十分です。

## GitCometでのsubmodule

サイドバーには、submoduleと、**2 ahead**、**1 behind**、**changes**、**head mismatch**などの状態が表示されます。入れ子のリポジトリで作業するには**Open submodule**、初期化されていない場合は**Load submodule**、親が追跡するリビジョンを選ぶには**Change pointer**を使います。

GitCometは、変更されたポインターについて、submoduleの差分の概要とインラインの差分を表示します。submoduleのコマンドを実行する前に、リポジトリを信頼するかどうかを確認します。ポインターを変更した後は、更新されたsubmoduleの参照を確認し、親リポジトリでcommitしてください。

### submoduleを親とそろえる

親リポジトリは、submoduleごとに1つのcommitを記録します。親がそのcommitを移動すると、GitCometは最上位のsubmoduleのcheckoutをそのcommitに合わせます。より深いsubmoduleはGitに任せます。

- **checkout、pull、merge、hard reset、stashの復元の後**、記録されたcommitが移動したsubmoduleが以前のcommitにあった場合、GitCometはそのsubmoduleを新しいcommitにcheckoutします。commitしていない変更があるsubmoduleはそのまま残り、そのことが通知されます。この機能をオフにするには、Global Settings → **Change tracking** → **Move submodules to their new commits**のチェックを外します。
- **移動したsubmoduleを記録されたcommitに戻すには**、右クリックして**Update to recorded commit**を選ぶか、詳細の**Use recorded**を選びます。
- stageしていない変更の一覧で**submoduleの行を破棄すると**、ポインターが元に戻り、submoduleはそのcommitにcheckoutされます。

更新や破棄によってsubmoduleの作業が失われる可能性がある場合、GitCometは止まって先に確認します。submoduleの変更をstashするか、そのcommitを新しい`gitcomet/kept-<commit>`branchに保存するか、作業をそのまま残すかを選べます。

### submoduleを含むcommitとpush

親でのcommitは、submoduleの中のcommitしていない変更を記録しません。submoduleの追跡対象のファイルにcommitしていない変更がある場合、**Commit**は、先にsubmodule内でstashする**Shelve and commit**か、**Leave and commit**かを尋ねます。

親を別のタブで開いている場合、submoduleのタブのcommitボックスに、親の名前とともに**Record in**が表示されます。既定でオンになっており、commitすると新しいsubmoduleのcommitが親リポジトリにも記録されます。**Commit & Push**は、submoduleを先にpushします。

pushの前に、GitCometは、公開されるsubmoduleのcommitがsubmoduleのリモートにあるかを必ず確認します。足りないものがあるとpushは止まり、submoduleを先にpushするか、**Push anyway**を選ぶかを尋ねます。詳細は、[pushのガイドのsubmoduleの項目](https://github.com/Auto-Explore/GitComet/blob/main/docs/appearance-and-push.md#unpushed-submodule-commits)をご覧ください。
