---
title: "评审"
description: "在 GitComet Pro 中逐个文件地评审拉取请求、分支和未提交的工作。收件箱显示等待你处理的内容，标记会记住你读过的内容，Finish review 会发布你的决定。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 6
reviewedVersion: "1.1.0"
origin: ai
---

Review 让你在 GitComet 自己的文件列表和差异视图中逐个文件地阅读更改，并记住你已读过的内容。使用 History 旁边的 **Review** 标签页打开它。

Review 从你的本地 Git 仓库读取更改。评审绝不会暂存、提交或合并任何内容。

## 评审收件箱

Review 打开时显示收件箱，其中列出这个仓库中所有你可以评审的内容。侧边栏的 **Inbox** 组用于筛选列表：

| 筛选条件 | 显示内容 |
| --- | --- |
| **Everything** | 下面的所有行。 |
| **Your turn** | 请求你评审的拉取请求、你的评审中有新提交的拉取请求，以及需要你处理的你自己的拉取请求，例如检查失败或有人请求更改之后。 |
| **In progress** | 你已开始的评审、你自己的草稿拉取请求，以及本地工作：领先于基础分支的分支、工作区和链接的工作区。 |
| **Waiting on others** | 其他所有打开的拉取请求。 |

拉取请求来自本地仓库中每个已建立[代码托管平台连接](../forge-connections/)并获批准的远程仓库。选择某个远程仓库来代替 **All remotes**，即可只列出该远程仓库。已合并的拉取请求不会列出。

**Search reviews** 或 `/` 可筛选列表。列表标题中的两个图标按钮可将其缩小到 **Needs attention** 或 **Changed since review**。如果在你阅读之后拉取请求或分支又有了变化，对应行的 **Status** 列会显示 **New commits**。

选择一行，可在 **Details** 面板中预览，然后选择 **Start review** 或 **Resume review**，或按 `Enter`。

### 评审其他内容

在侧边栏的 **Start a review** 下：

- **Working tree** 评审相对于 `HEAD` 的已暂存、未暂存和未跟踪的更改。
- **A branch or range** 比较任意的 base 和 head。比较从 head 离开 base 的位置开始，与拉取请求相同。
- **PR by number** 或 `Cmd+K` / `Ctrl+K` 可打开列表尚未加载的拉取请求。在 GitLab 上，它显示为 **MR by number**。

## 阅读和标记文件

选择一个文件即可查看其差异。读完后将文件标记为已审阅。标记会记录你读过的内容：如果文件之后发生变化，它会显示 **Changed since review**，需要再次审阅。

在差异工具栏中开启 **Scroll through all files** 后，Review 会在一个可滚动的视图中显示所有文件。每个文件的标题栏都有一个复选框，可就地标记该文件；`R` 可标记当前文件而不滚动。

在差异底部栏中开启 **Auto-mark** 后，只要你查看过文件中的每处更改，该文件就会被标记为已审阅。Global Settings → **Code Review** → **Automatically mark viewed files reviewed** 用于设置 Auto-mark 是否默认开启。

在 GitHub 上，你标记为已查看的文件也会同步到拉取请求。在其他平台上，标记保留在此设备上。

如果作者在你阅读期间推送了更改，横幅会提示有更新的修订版本。在你选择 **Advance** 之前，你会继续阅读已打开的修订版本；未更改文件上的标记会保留。

| 按键 | 操作 |
| --- | --- |
| `J` | 下一个文件 |
| `K` | 上一个文件 |
| `R` | 将文件标记为已审阅或取消标记 |
| `U` | 将文件标记为未审阅 |
| `C` | 对所选的行发表评论 |
| `E` | 显示检查 |
| `Esc` | 返回收件箱 |
| `?` | 显示这些按键 |

命令面板的 **Review:** 下也有相同的操作。在收件箱中，`Up` / `Down` 或 `K` / `J` 可在行间移动，`Home` / `End` 可跳到第一行或最后一行。

## 详细信息标签页

对于打开的评审，**Details** 面板有以下标签页：

- **Context**：更改的内容和从哪里开始阅读、相关文件，以及所选文件的所有者。
- **Evidence**：拉取请求的 **Checks** 及其注解。
- **Impact**：所选文件的相关代码，例如新增的调用、调用方和相关测试。
- **Hotspots**：所更改的代码最近的变动频率。
- **Discussion**：拉取请求的评论讨论串。你可以回复、解决、编辑和删除评论，也可以在所选行上添加自己的评论。所在行已更改的评论会标记为 **Outdated**。
- **Activity**：平台为该拉取请求提供的其他操作，例如通知设置。

## 完成评审

选择 **Finish review**。自己标记最后一个文件时也会打开它。GitComet Pro 会显示你还有多少文件未审阅、有多少讨论串未解决，以及将发布多少条草稿评论。选择 **Comment**、**Approve** 或 **Request changes**，然后选择 **Finish review**，将你的评审及其草稿评论发布到平台。

**Exit review** 会结束评审，不给出结论，也不发布任何内容。

对于分支、范围或未提交的工作，没有可发布的内容，因此按钮显示 **Record decision**，决定保留在此设备上。

完成后，**Discussion** 会显示评审的结果，例如 **You approved this**，并提供 **Open pull request page**，以便在 [Explore](../explore/) 中继续。

## 使用 AI 评审

在拉取请求上，**Report** 标签页包含 AI 报告：由你选择的编码智能体评审该拉取请求，再由主管模型将它们的回答合并为发现。请参阅 [AI 评审报告](../ai-features/#ai-review-reports)。

## 堆叠的拉取请求

当拉取请求属于某个堆叠时，Review 会显示相关的拉取请求，并提供堆叠维护操作，例如 **Rebase stack**、**Merge bottom PR** 和 **Open next PR**。
