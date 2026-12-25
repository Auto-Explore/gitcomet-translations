---
title: "评审收件箱"
navTitle: "评审"
description: "在 GitComet Pro 中打开 Review，查看等待你处理的拉取请求、你已开始的评审，以及可以评审的本地分支和工作区。"
section: pro-review
sectionTitle: "评审"
sectionOrder: 104
order: 1
reviewedVersion: "1.1.0"
origin: ai
---

Review 是仓库操作栏中的一个视图，位于 History 旁边。它打开时显示评审收件箱：这个仓库中所有你可以评审的内容。

## 收件箱显示的内容

侧边栏中的 **Inbox** 组用于筛选列表。

- **Your turn**：请求你评审的拉取请求、你的评审中有新提交的拉取请求，以及需要你处理的你自己的拉取请求，例如检查失败或有人请求更改之后。
- **In progress**：你已开始的评审、你自己的草稿拉取请求，以及本地工作。本地工作包括领先于基础分支的每个分支、工作区和每个链接的工作区。
- **Waiting on others**：其他所有打开的拉取请求。
- **Everything**：以上全部。

拉取请求来自这个本地仓库的每个已批准的远程仓库，因此收件箱需要有[平台连接](/pro/forge-connections/)和[已批准的仓库](/pro/forge-connections/approve-repositories/)才能列出它们。如果只想列出一个远程仓库，请选择它来代替 **All remotes**。

每一行显示其 **Status**、**Checks** 和 **Last activity**。如果你阅读之后拉取请求或分支又有了变化，对应的评审会显示 **New commits**。按 `/` 可搜索列表。

没有可评审的内容时，收件箱会显示 **Nothing new to review**。

## 打开评审

选择一行，可在详细信息面板中预览。选择 **Start review**，或对已开始的评审选择 **Resume review**，也可以按 `Enter`。

## 评审未列出的内容

在侧边栏的 **Start a review** 下：

- **Working tree** 评审相对于 `HEAD` 的已暂存、未暂存和未跟踪的更改。
- **A branch or range** 比较你选择的 base 和 head。比较从 head 离开 base 的位置开始，与拉取请求相同。
- **PR by number** 或 `Cmd+K` / `Ctrl+K` 可打开列表尚未加载的拉取请求。

## 没有代码托管平台的评审

分支、工作区和范围的评审方式与拉取请求相同：标记文件、写备注，最后做出决定。没有代码托管平台时，评论会作为备注保存在设备上，**Record decision** 会将决定与你阅读的内容一起保存。不会向任何地方发送内容。

## 后续步骤

- [评审拉取请求](/pro/review/review-a-pull-request/)
- [评论、草稿与讨论串](/pro/review/comments/)
- [批准或请求更改](/pro/review/verdicts/)
- [检查与合并](/pro/review/checks-and-merging/)
