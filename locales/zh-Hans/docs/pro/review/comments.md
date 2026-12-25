---
title: "评论、草稿与讨论串"
navTitle: "评论、草稿与讨论串"
description: "在 GitComet Pro 中对代码行发表评论，立即发布或保存为评审草稿，回复和解决讨论串，并继续待处理的评审。"
section: pro-review
sectionTitle: "评审"
sectionOrder: 104
order: 3
reviewedVersion: "1.1.0"
origin: ai
---

Review 中的评论就是代码托管平台自己的评论。它们显示在差异中所评论的行之后，以及 **Discussion** 标签页中。

## 对代码行发表评论

1. 在差异中选择代码行，或右键点击某一行，然后选择 **Comment**。按 `C` 可对所选的行发表评论。
2. 撰写评论。
3. 选择发送方式：
   - **Comment** 立即将其发布到拉取请求。
   - **Save as draft** 会将其保留到你[完成评审](/pro/review/verdicts/)为止。草稿会与你的结论一起发布。

如果发布失败，编辑框会保持打开并保留你的文字，同时说明原因。如果仓库没有平台连接，或仓库未获批准，评论会作为备注保存在设备上。

差异边栏会显示在某行发表评论的人的姓名首字母，**Changed files** 列表会显示每个文件的评论数。**Hide comment** 会隐藏差异中的评论卡片；点击边栏标记可重新显示。

## 讨论串

每条评论都是一个讨论串。讨论串显示作者、时间、表情回应和回复；如果由拉取请求的作者撰写，还会显示 **Author** 徽标。

- **Write a reply** 在讨论串中回复。
- 在支持解决讨论的平台上，**Resolve** 将其标记为已解决，**Reopen** 重新打开它。
- 在平台允许的情况下，**Edit** 和 **Delete** 可修改你自己的评论。
- 如果评论所在的行之后发生了更改，该评论会标记为 **Outdated**。

## 待处理的评审

在 GitHub、Gitea、Forgejo 和 Bitbucket Data Center 上，你在平台网站上开始但未提交的评审就是你的待处理评审。GitComet 会接续它：你保存的草稿会加入其中，**Finish review** 会将它连同其评论一起提交。待处理评审打开期间，平台不接受其他评审，因此 **Comment** 会等待并说明情况；**Save as draft** 仍然可用。

在 GitLab 上，草稿就是 GitLab 的草稿备注，在发布之前你也可以在 gitlab.com 上看到它们。

## 平台特有的内容

有些平台会在详细信息标签页中添加自己的部分：

- GitLab 上的 **Suggestions** 列出建议的更改。应用某条建议时，经你确认后会将其提交到源分支。
- Bitbucket 上的 **Tasks and blockers** 列出拉取请求的任务。
- GitLab 17.11 及更高版本上的 **Merge train** 显示拉取请求在合并列车中的位置。

## 后续步骤

[批准或请求更改](/pro/review/verdicts/)。
