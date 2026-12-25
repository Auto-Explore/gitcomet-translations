---
title: "批准或请求更改"
navTitle: "批准与请求更改"
description: "在 GitComet Pro 中使用 Comment、Approve 或 Request changes 完成评审，并了解每个代码托管平台接受哪些结论。"
section: pro-review
sectionTitle: "评审"
sectionOrder: 104
order: 4
reviewedVersion: "1.1.0"
origin: ai
---

阅读完拉取请求后，完成评审，将你的结论、摘要和所有草稿作为一次评审发送到代码托管平台。

## 完成评审

1. 在标题区选择 **Finish review**。你自己标记最后一个文件时也会打开它。
2. 查看摘要：还有多少文件未审阅、有多少讨论串未解决，以及将发布多少条草稿评论。
3. 选择结论：**Comment**、**Approve** 或 **Request changes**。只会提供平台对该拉取请求接受的结论。
4. 如有需要，撰写摘要。
5. 选择 **Finish review**。结论、摘要和你的草稿会发布到平台。

结论适用于你正在阅读的修订版本。提交评审绝不会合并；参阅[检查与合并](/pro/review/checks-and-merging/)。

**Exit review** 会结束评审，不给出结论，也不发布任何内容。

完成之后，**Discussion** 标签页会显示评审的结果，例如 **You approved this** 或 **You asked for changes**。**Open pull request page** 会在 Explore 中打开该拉取请求，你可以在那里合并它。

要更改结论，请以不同的结论再次完成评审。

## 各平台的结论

有关特定版本的支持情况，请参阅[代码托管平台支持表](/gitcomet-pro/forge-support-matrix/)。

| 平台 | 提供的结论 |
| --- | --- |
| GitHub 和 GitHub Enterprise | Comment、Approve、Request changes |
| GitLab | Comment、Approve。GitLab 18.11 及更高版本还提供 Request changes。 |
| Azure DevOps | Comment、Approve |
| Bitbucket Cloud | Comment、Approve、Request changes |
| Bitbucket Data Center | Comment、Approve、Request changes（记录为 **Needs work**） |
| Gitea 和 Forgejo | Comment、Approve、Request changes |

在 GitHub 上，拉取请求的作者只能对其发表评论，草稿拉取请求也只接受评论。在这两种情况下，GitComet 只提供 **Comment**。它根据连接所用的平台账户来识别你，而不是根据连接的标签。

## 没有代码托管平台时

分支、工作区或范围没有可发送的平台。**Finish review** 提供全部三种决定，**Record decision** 会将决定与你阅读的内容一起保存在设备上。
