---
title: "评审拉取请求"
navTitle: "评审拉取请求"
description: "在 GitComet Pro 中阅读拉取请求更改的文件，将其标记为已审阅，并使用 Context、Evidence、Discussion 和 Activity 标签页。"
section: pro-review
sectionTitle: "评审"
sectionOrder: 104
order: 2
reviewedVersion: "1.1.0"
origin: ai
---

在[评审收件箱](/pro/review/)中选择一个拉取请求，然后选择 **Start review**。你也可以在 Explore 中该拉取请求的页面上用 **Review** 按钮打开。

GitComet 从你本地的 Git 读取拉取请求。如果仓库中已有该拉取请求的 head 提交，它会立即打开；否则 GitComet 会先获取这一个提交。代码托管平台只提供拉取请求的详细信息、已查看的文件和讨论，绝不提供文件内容。

## 布局

- 标题区显示标题、状态（例如 **Draft**、**Merged** 或 **Closed**）、适用时的 **Conflicts** 标记、主要操作，以及正在比较的内容。**Finish review** 位于标题区，用于 [AI 评审报告](/gitcomet-pro/ai-features/#ai-review-reports)的 **Report** 标签页也在这里。
- 侧边栏的 **Changed files** 标签页列出文件，以及每个文件的审阅标记和评论数。可以在列表标题处进行分组和排序。
- 差异区以内联或并排方式显示所选文件，与 GitComet 其他位置的差异相同。在差异工具栏中开启 **Scroll through all files**，可在一个滚动视图中阅读所有文件。
- 详细信息标签页包括 **Context**（描述和代码所有者）、**Evidence**（检查和注解）、**Discussion**（讨论串和草稿）和 **Activity**（谁在何时做了什么）。**Impact** 和 **Hotspots** 也在这里。

**Open locally** 会打开已检出该拉取请求分支的工作区，便于你构建和运行。如果没有工作区检出该分支，按钮会显示为 **Open as worktree** 并添加一个。

## 将文件标记为已审阅

在差异底部栏中选择 **Mark reviewed**，或按 `R`。一次查看一个文件时，会打开下一个文件。滚动浏览所有文件时，每个文件的标题处都有一个复选框，标记后你会停留在原处。

在差异底部栏中开启 **Auto-mark** 后，只要你查看过文件中的每处更改，该文件就会被标记为已审阅。

标记记录的是你阅读的内容，而不只是文件名。如果相同的内容在变基之后或另一个分支上出现，它仍然是已审阅状态。

如果文件在你标记之后发生更改，其标记会变为 **Changed since review**。阅读更改，然后选择 **Mark reviewed again**。

在 GitHub 上，标记会在后台与拉取请求的 **Viewed** 复选框同步，因此与你在 github.com 上看到的一致。对于其他平台，标记保存在设备上。

## 键盘快捷键

当焦点在 Review 中且不在文本框中时，可以使用以下快捷键。在 Review 中按 `?` 可查看它们。

| 按键 | 操作 |
| --- | --- |
| `J` | 下一个文件 |
| `K` | 上一个文件 |
| `R` | 将文件标记为已审阅或取消标记 |
| `U` | 将文件标记为未审阅 |
| `C` | 对所选的行发表评论 |
| `E` | 显示检查 |
| `Esc` | 返回收件箱 |

## 较新的修订版本

如果作者在你阅读期间推送了内容，会有一条横幅提示有较新的修订版本，GitComet 会继续显示你打开的版本。你的标记、草稿和结论适用于你正在阅读的修订版本。选择 **Advance** 可转到较新的修订版本；未更改文件上的标记会保留。**Later** 会将横幅保留为 **Newer revision waiting** 标记。

## 后续步骤

[评论、草稿与讨论串](/pro/review/comments/)。
