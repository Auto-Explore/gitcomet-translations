---
title: "Explore"
description: "使用 GitComet Pro 的 Explore 工作空间，在本地仓库的已批准远程仓库中浏览、筛选、创建和合并拉取请求，处理议题，以及启动、跟踪和重新运行工作流。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 5
reviewedVersion: "1.1.0"
origin: ai
---

Explore 显示已打开的仓库在代码托管平台上的动态：拉取请求、议题和工作流运行。使用 History 和 Review 旁边的 **Explore** 标签页打开它。

Explore 需要与仓库所在平台建立[代码托管平台连接](../forge-connections/)，并且该仓库必须在此设备上获得批准。在此之前，Explore 会显示 **Repository approval required** 以及用于解决此问题的按钮。

你看到的操作取决于桌面应用的版本和平台版本。有关较旧的 GitHub Enterprise Server 版本以及各平台的功能，请参阅[代码托管平台支持表](../forge-support-matrix/)。

## 概述

Explore 打开时显示 **Overview**，其中列出本地仓库每个已批准远程仓库的打开的拉取请求、议题和运行。侧边栏依次列出 **Overview**、**Pull requests**、**Issues** 和 **Actions**，各带一个计数。在 GitLab 上，它们显示为 **Merge requests** 和 **Pipelines**。

- 侧边栏中的 **Remotes** 可将每个列表从 **All remotes** 缩小到一个远程仓库。
- **Saved groups** 会保留你经常使用的筛选条件，例如 **Opened by me** 或 **Review requested**。组会针对该仓库和账户保存在此设备上。
- 标题栏中的 **New** 用于创建拉取请求或议题。

选择一行，可在 **Details** 面板中预览。选择 **Open** 或按 `Enter` 可打开完整页面。“后退”和“前进”会在你打开过的列表、搜索和页面之间移动，范围涵盖 Explore、Review 和 History。

### 搜索和筛选列表

**Search** 或 `/` 可筛选列表已加载的行。命令面板中的 **Search forge** 会移到同一个字段。保存的组可以包含搜索文本，平台在支持时会自行搜索这些文本。

拉取请求列表的标题栏中有一个视图菜单，包含 **Open**、**Yours**、**Review requested**、**Drafts**、**Merged** 和 **Closed**。**Filters** 按钮可按 **Author**、**Label**、**Milestone**、**Reviews** 和 **Assignee** 缩小已加载的行，**Clear filters** 可移除这些筛选条件。只有当平台的列表包含相应信息时，筛选条件才会出现。

点击列标题可对已加载的行排序。拖动列边缘可调整宽度，双击边缘可重置宽度。**Status** 列以“已通过的检查数 / 总数”开头；末尾的 `+` 表示仍有更多结果正在到来。

## 拉取请求

拉取请求页面有 **Overview**、**Commits** 和 **Checks** 标签页。要阅读更改的文件，请选择 **Review**，它会在 [Review](../review/) 中打开该拉取请求。

可用的拉取请求操作取决于你的平台、权限和拉取请求的状态。

- 评论，以及批准或请求更改；
- 在平台上合并，平台仍会应用其要求的检查和分支规则；
- **Mark pull request ready** 或 **Convert pull request to draft**，**Close pull request** 或 **Reopen pull request**，以及用 **Edit** 编辑标题和描述；
- 从可搜索的列表中指定标签、编辑受理人和请求评审；
- 使用 **Check out** 检出拉取请求的当前修订版本；请先提交或储藏本地更改；
- 使用 **Open on GitHub**（或你所用平台的名称）在浏览器中打开它。

在 GitHub 上，你可以请求团队进行评审。当你的令牌可以读取团队时，**Load teams** 会列出它们；否则请在评审者字段中输入 `@organization/team`。

### 创建拉取请求

**New** → **Create a pull request** 会打开表单。在 GitLab 上，它显示为 **Create a merge request**。

1. 在 **From** 和 **Into** 下选择分支。更改的文件会显示在表单下方，选择其中一个会在 **Details** 中显示其差异。
2. 如果分支或其最新提交尚未出现在平台上，请在表单中选择 **Push branch** 或 **Push commits**。
3. 输入标题和描述。描述有 **Write** 和 **Preview** 标签页、格式按钮，以及仓库的 **Templates**。
4. 选择 **Open draft pull request** 或 **Open pull request**。按钮旁边的菜单可在 **Draft** 和 **Ready for review** 之间切换。如果平台支持草稿，则默认为草稿。

开启 AI 后，一次请求即可起草标题和描述。它只填写为空的字段。未完成的拉取请求会保留在侧边栏的 **Draft** 下，直到你打开或丢弃它。

### 合并之后

合并后，对话框会保持打开，直到平台确认合并。如果合并正在排队，**Check again** 会读取结果，而不会再次合并。

然后，**Clean up leftovers?** 会列出拉取请求留下的内容，每项都有一个复选框：

- 本地分支；如果当前已检出该分支，可以选择先切换到基础分支；
- 远程分支；
- 链接的工作区。移除工作区会删除其文件夹，包括被忽略的文件。

选择 **Delete leftovers**，或选择 **Done** 保留所有内容。通知会说明删除了多少项，或哪些项无法删除。

在 GitHub 上，已合并的拉取请求还提供 **Delete branch**。确认后，它会删除平台上该拉取请求的分支，而你的本地分支会保留。令牌需要 **Contents: Read and write**。

## 议题

在 GitHub、GitLab、Gitea 和 Forgejo 上，**Issues** 部分列出仓库的议题。打开一个议题即可阅读和添加评论、编辑它、更改其标签和受理人，或将其关闭和重新打开。**Create issue** 用于新建议题。

## 操作

**Actions** 列出运行，并在 **Workflows** 下列出你的平台可用的工作流。其视图菜单提供 **All runs**、**In progress**、**Failed**、**Passed** 和 **Workflows**。打开一个运行，即可查看你的连接所支持的作业、日志或产物。运行仍在进行时，Explore 会跟踪并刷新它，直到结束。

已完成的作业会在其第一个失败或已取消的步骤处打开，其他步骤会在你选择时加载。**Full log** 显示整个作业的日志。在 3.23 之前的 GitHub Enterprise Server 上，Explore 会改为加载整个作业的日志。

根据平台的不同，你可以对运行使用 **Re-run**、**Re-run failed jobs**、**Re-run job**、**Cancel run**，并对等待批准的运行使用 **Approve workflow**。

### 启动工作流运行

1. 在 **Workflows** 中，选择一个工作流，然后选择 **Run workflow**。
2. 选择要在其上运行的分支或标签，并填写工作流的输入。表单会从平台上该引用处的工作流文件读取输入，因为平台将运行的就是这个文件。
3. 确认。GitComet Pro 在每次运行前都会询问，因为运行无法撤销，并且它绝不会自行重试。

如果 GitComet 能识别新的运行，Explore 会选中并跟踪它。运行表单可用于 GitHub、GitLab、Gitea 1.25 及更高版本、Forgejo 15 及更高版本、Bitbucket Cloud，以及 Azure DevOps 的 YAML 流水线。对于 Bitbucket Data Center，请使用外部 CI 服务启动构建。

工作流文件从其他位置包含或导入的配置不会被读取，表单会说明这一点。

## Explore 能做什么取决于你的令牌

Explore 能做的绝不会超出你的平台账户及其凭据所允许的范围。如果某个操作失败或缺失，请检查[代码托管平台连接](../forge-connections/#forge-setup)中为你的平台列出的权限。
