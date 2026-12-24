---
title: "mergeの中止と取り消し"
description: "GitCometで、途中のmergeを中止する方法、完了したmergeをresetで取り消す方法、merge前のcommitからbranchを作成する方法を説明します。"
section: Getting Started
sectionTitle: "最初の一歩"
sectionOrder: 3
order: 5
origin: ai
---

間違ったbranchをmergeした場合や気が変わった場合、次の手順は、mergeがまだ途中かどうかで変わります。Gitがmergeの完了を待っている間は、**Abort merge**を使います。mergeが完了した後は、resetを使うか、以前のcommitから新しいbranchを作成します。

## 途中のmergeを中止する

1. 対象のリポジトリをGitCometで開きます。conflictで止まっている場合も含め、mergeの途中では、リポジトリの操作バーに**MERGING**と表示されます。
2. **MERGING**の横にある赤い**Abort merge**ボタンを選びます。コンパクトなレイアウトでは、ボタンの表示は**Abort**です。
3. 確認の内容を読み、**Abort merge**を選んで操作を取り消します。

GitCometは`git merge --abort`に相当する処理を実行し、リポジトリの状態を更新します。merge中に行ったconflictの解決作業は失われます。その編集を残したい場合は、確認する前に別の場所にコピーしてください。

Gitは、mergeの前の状態を復元しようとします。commitしていない変更がある状態でmergeを始めた場合、その変更を完全には復元できないことがあります。[Gitのmergeの中止の動作](https://git-scm.com/docs/git-merge)をご覧ください。

## 完了したローカルのmergeを取り消す

conflictなしで完了するmergeでは、すぐにmerge commitが作成されるか、branchがfast-forwardされます。この場合、中止できる途中のmergeはもうありません。pushする前に最後のmergeを取り消すには、次のようにします。

1. mergeを受け取ったbranchをcheckoutします。別のbranchのcommitを右クリックした場合でも、resetは**現在のbranch**に作用します。
2. 履歴で、mergeの前にこのbranchが指していたcommitを探します。merge commitの場合は、mergeを受け取ったbranch上の**最初の親**です。fast-forwardの場合は、branchの元の先端を選びます。merge commitはありません。
3. その以前のcommitを右クリックし、**Reset**を開いて、次の中からモードを選びます。
4. 確認ダイアログで対象とモードを確かめ、**Reset**を選びます。

- **Reset soft**は、branchを選択したcommitに移し、staging areaとファイルはそのまま残します。reset前に作業中の変更がなければ、mergeの変更はstageされたままになります。
- **Reset mixed**は、branchを移し、staging areaを選択したcommitに戻します。ファイルは変わらないため、mergeの変更は作業中のファイルに残り、確認できます。
- **Reset hard**は、branchを移し、追跡対象のファイルとstaging areaを選択したcommitに戻します。追跡対象のファイルに対するローカルの変更は破棄されます。追跡対象のパスの復元を妨げる未追跡のファイルも、削除されることがあります。

branchを戻すだけでなく、mergeによるファイルの変更も破棄したい場合は、**hard**を使います。必要なローカルの作業は、先にcommit、[stash](/getting-started/git-concepts/stash/)、またはコピーしておいてください。resetは、現在のbranchの履歴からそれ以降のcommitも取り除くため、対象をよく確認してください。内部の動作については、[Gitのresetのモード](https://git-scm.com/docs/git-reset)をご覧ください。

## 新しいbranchから続ける

元のbranchとそのmergeを残したまま、以前の状態から続けるには、次のようにします。

1. mergeの前にbranchが指していたcommitを右クリックします。
2. **Create branch from this commit**を選びます。
3. 新しいbranch名を入力し、作成と同時に切り替えるには**Checkout**を有効にします。先に作成しておき、後で新しいbranchを右クリックして**Checkout**を選ぶこともできます。

新しいbranchは、mergeの前から始まります。元のbranchにはmergeが残っているので、そこに戻ることも、2つのbranchを比較することもできます。元のbranchの作業がもう必要ないと確信できるまで、残しておいてください。

新しいbranchに同じリモートbranchを追跡させるには、それをcheckoutし、サイドバーでそのリモートbranchを右クリックして、**Set as tracking upstream**を選びます。これは新しいbranchの[upstream](/getting-started/git-concepts/branch/#remote-branches-and-tracking)を設定するもので、リモートbranchの履歴は変わりません。

## push済みのmergeを扱う

resetが変えるのは、ローカルbranchです。新しいbranchを作成しても、リモートは変わりません。どちらの操作も、それだけではpush済みのmergeを取り消せません。

resetの後でリモートの履歴を置き換えるには**Force Push**が必要です。branch保護やリポジトリの方針で禁止されていることもあります。GitCometは`git push --force-with-lease`を使いますが、それでも公開済みの履歴を書き換えることに変わりはありません。進める前に、そのbranchを共有している全員と合意してください。[Gitの強制pushの動作](https://git-scm.com/docs/git-push)をご覧ください。

共有のbranchでは、代わりに新しいcommitで[mergeをrevertする](https://git-scm.com/docs/git-revert)ことを検討してください。revertは公開済みの履歴を保ちますが、mergeをrevertすると、同じbranchからの今後のmergeで取り込まれる内容に影響します。

関連する議論：[mergeの中止と完了したmergeの取り消し](https://github.com/Auto-Explore/GitComet/issues/576)。
