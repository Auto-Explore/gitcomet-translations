---
title: "承認または変更の依頼"
navTitle: "承認と変更の依頼"
description: "GitComet Proで、Comment、Approve、Request changesのどれかでレビューを完了する方法と、ホスティングサービスごとに使える判定を説明します。"
section: pro-review
sectionTitle: "レビュー"
sectionOrder: 104
order: 4
reviewedVersion: "1.1.0"
origin: ai
---

プルリクエストを読み終えたら、レビューを完了して、判定、まとめ、すべての下書きを、1つのレビューとしてホスティングサービスに送ります。

## レビューの完了

1. 見出しの**Finish review**を選びます。最後のファイルに自分で印を付けたときにも開きます。
2. 概要で、未確認のファイル数、未解決のスレッド数、投稿される下書きコメントの数を確認します。
3. 判定として**Comment**、**Approve**、**Request changes**のどれかを選びます。このプルリクエストでサービスが受け付ける判定だけが表示されます。
4. 必要であれば、まとめを書きます。
5. **Finish review**を選びます。判定、まとめ、下書きがホスティングサービスに投稿されます。

判定は、読んでいるリビジョンに適用されます。送信してもmergeされることはありません。[チェックとmerge](/pro/review/checks-and-merging/)をご覧ください。

**Exit review**は、判定なしでレビューを終え、何も投稿しません。

完了すると、**Discussion**タブに、**You approved this**や**You asked for changes**など、レビューの結果が表示されます。**Open pull request page**を選ぶと、プルリクエストがExploreで開き、そこでmergeできます。

判定を変えるには、別の判定でもう一度レビューを完了します。

## ホスティングサービスごとの判定

バージョンごとの対応状況は、[ホスティングサービスの対応表](/gitcomet-pro/forge-support-matrix/)をご覧ください。

| サービス | 使える判定 |
| --- | --- |
| GitHubとGitHub Enterprise | Comment、Approve、Request changes |
| GitLab | Comment、Approve。GitLab 18.11以降ではRequest changesも使えます。 |
| Azure DevOps | Comment、Approve |
| Bitbucket Cloud | Comment、Approve、Request changes |
| Bitbucket Data Center | Comment、Approve、Request changes（**Needs work**として記録） |
| GiteaとForgejo | Comment、Approve、Request changes |

GitHubでは、プルリクエストの作成者はコメントしかできず、下書きのプルリクエストもコメントしか受け付けません。どちらの場合も、GitCometに表示されるのは**Comment**だけです。あなたが誰かは、接続のラベルではなく、接続に使っているサービスのアカウントから判断されます。

## ホスティングサービスがない場合

branch、worktree、範囲には、送信先のサービスがありません。**Finish review**には3つの判断がすべて表示され、**Record decision**が、読んだ内容とともに判断をデバイスに保存します。
