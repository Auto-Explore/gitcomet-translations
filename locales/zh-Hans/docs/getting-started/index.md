---
title: "快速上手"
description: "在 GitComet 中打开或克隆仓库、审阅更改、暂存并完成第一次提交，以及与远程仓库同步。设置 Git、你的身份和工作空间。"
section: Getting Started
sectionTitle: "快速上手"
sectionOrder: 3
order: 1
origin: ai
---

[安装 GitComet](/installation/) 后，打开一个仓库，完成一轮审阅、暂存和提交。

## 检查 Git 和你的身份

GitComet 需要 Git 2.53 或更高版本。在 macOS 上用 `Cmd+,`，在 Windows 和 Linux 上用 `Ctrl+,` 打开 Global Settings，然后选择 **Executables** 查看检测到的版本和路径。如果你想用的 Git 不在应用的 `PATH` 中，请选择自定义可执行文件。

Git 会在提交中使用你配置的姓名和邮箱。如果还没有设置，请在仓库中运行以下命令，为该仓库进行配置：

```bash
git config user.name "Your Name"
git config user.email "you@example.com"
```

如果希望所有仓库默认使用同一身份，请改用 `git config --global`。

## 打开或克隆仓库

- **打开现有仓库：**按 `Cmd+O` 或 `Ctrl+O`，选择仓库文件夹。也可以将仓库文件夹拖入 GitComet。
- **克隆远程仓库：**选择 **Clone repository**，然后输入远程 URL 和目标位置。克隆对话框会显示进度，并可随时取消。
- **新建仓库：**选择 **Initialize repository**，或按照[初始化](/getting-started/git-concepts/init/)操作，然后在 GitComet 中打开该文件夹。

**Open repository**、**Clone repository** 和 **Initialize repository** 位于应用菜单，以及仓库标签页后面的 **+** 菜单中。命令面板（`Cmd+P` 或 `Ctrl+P`）中也有。

如果终端中可以使用 `gitcomet` 命令，你可以直接打开仓库：

```bash
gitcomet /path/to/repo
```

在 Linux 和 macOS 上，GitComet 窗口打开后命令就会返回，关闭终端后应用仍继续运行。如果想让 GitComet 保持与终端关联，例如查看日志输出，或让脚本等到窗口关闭，请传入 `--foreground` 或设置 `GITCOMET_FOREGROUND=1`：

```bash
gitcomet --foreground /path/to/repo
```

`git difftool` 和 `git mergetool` 会话始终等待工具窗口关闭。

GitComet 在标签页中打开仓库。用 `Cmd+Shift+O` 或 `Ctrl+Shift+O` 查找已打开和最近关闭的仓库；列表保留最近的 150 个仓库。

## 工作空间与窗口

工作空间将一个窗口中的仓库组织在一起。用 `Cmd+N` 或 `Ctrl+N` 打开新窗口，然后在其中打开仓库。在 Global Settings → **Workspaces** 中可以管理已保存的工作空间，以及它们的名称、颜色和主题覆盖。

在工作空间中打开一个仓库后，工作空间就会保存。为它设置名称、标题栏颜色或主题后，即使关闭了最后一个仓库，它也会保留。

按 `Cmd+Shift+R` 或 `Ctrl+Shift+R` 打开已保存的工作空间。如果当前窗口是空的，工作空间会在这里打开；否则 GitComet 会切换到或打开该工作空间自己的窗口。要重新整理标签页，请右键点击仓库标签页，打开 **Move**，然后选择 **Move to new window** 或某个已命名的工作空间。

同一仓库中已打开的工作区在每个窗口中共用一个[标签页组](/getting-started/git-concepts/worktree/#worktree-tab-groups)。

工作空间用来在 GitComet 中组织项目。[链接的工作区](/getting-started/git-concepts/worktree/#linked-worktrees)则是单独的 Git 检出；你可以像打开其他仓库一样，在工作空间的标签页中打开这些工作区。

## 为仓库命名

GitComet 默认用文件夹名称显示仓库。要显示其他名称，请在应用菜单中选择 **Repository Settings**，或右键点击仓库标签页并选择 **Repository Settings**。输入 **Repository name**，然后选择 **Save**。清空该字段并保存，即可恢复文件夹名称。

该名称会显示在 Home、仓库选择器和标签页组标题中，该克隆的所有工作空间和链接的工作区都共用它。GitComet 将名称保存在你的电脑上。文件夹、Git 配置和远程仓库都保持不变。参阅[仓库设置指南](https://github.com/Auto-Explore/GitComet/blob/main/docs/repository-settings.md)。

## 熟悉界面

| 区域 | 用途 |
| --- | --- |
| 仓库标签页 | 无需打开其他应用即可在项目之间切换。 |
| 侧边栏 | 浏览分支、远程仓库、标签、工作区、子模组、储藏和文件，或跟踪单个文件的历史。 |
| History | 选择一个提交，查看它的说明和更改的文件。 |
| 工作副本和已暂存的文件 | 审阅当前的编辑，选择哪些内容进入下一次提交。 |
| 差异面板 | 阅读更改、暂存选中的部分、编辑文件或解决冲突。 |
| 终端 | 在图形界面旁边运行仓库的 shell 命令。 |
| 文档 | 打开最近使用的文件或独立文件，包括仓库之外的文件。 |

在侧边栏的 **Tags** 部分选择一个标签，即可在 History 中显示它指向的提交。右键点击标签并选择 **Focus**，可以[显示从该标签可到达的历史](/getting-started/git-concepts/history-and-head/#filter-and-inspect-history)。

点击侧边栏中的一行，可以在它下方展开详情和操作；也可以用悬停时出现的 **⋮** 按钮打开菜单。每个部分的标题菜单包含向该部分添加内容的操作，例如 **Add worktree**、**Add branch**、**Add remote** 和 **Stash changes**。Global Settings → **Sidebar** 可以显示或隐藏各个部分并设置顺序；**Reset order** 恢复默认顺序。

**Back** 和 **Forward** 按每个窗口的一条时间线前进或后退，涵盖仓库标签页、视图和你打开过的提交。按住或右键点击任一按钮，可以列出能返回的位置。

命令面板还提供 **Create Branch**、**Fetch All**、**Reload Repository** 和 **Open Global Settings** 等操作。文件、提交和分支的右键菜单提供适用于所选项目的操作。

## 完成第一次提交

1. 用你平时的编辑器编辑文件，或在 GitComet 中打开工作区文件，在 macOS 上按 `Option+E`，在 Windows 和 Linux 上按 `Alt+E`，进入内置编辑器。编辑器打开时，用 `Cmd+S` 或 `Ctrl+S` 保存。
2. 在工作副本中选择更改的文件，审阅它的差异。
3. 暂存整个文件，或用差异边栏只暂存属于同一改动的补丁块或行。在工作区差异中，`Space` 会暂存或取消暂存当前文件，并前进到相邻的文件。
4. 审阅已暂存的差异。这就是 Git 将要提交的内容；之后未暂存的编辑不会进入该提交。
5. 输入 **Summary**，如果更改需要说明，再输入 **Description**。选择 **Commit**，或选择 **Commit & Push** 立即发布提交。当焦点在提交说明输入框时，如果相应按钮可用，`Cmd+Enter` 或 `Ctrl+Enter` 会执行 **Commit**，`Cmd+Shift+Enter` 或 `Ctrl+Shift+Enter` 会执行 **Commit & Push**。如果提交失败，例如被 pre-commit 钩子拒绝，GitComet 会保留你的说明，方便你修复问题后再次提交。

### 编写提交说明

提交框有两个字段：**Summary** 和 **Description**。在 Summary 中按 `Tab` 或 `Enter` 会移到 Description，在 Description 中按 `Shift+Tab` 会移回。将多行文本粘贴到 Summary 时，第一行留在 Summary，其余内容放到 Description 的开头。

字段下方显示光标位置，例如 **Ln 1, Col 12**。Summary 超过警告列（默认 50）后会着色，Description 超过行长限制（默认 72）后也会着色。在 Description 中输入的文字会在行长限制处换行；粘贴的文字保持原样。Global Settings → **Change tracking** 可以设置这两个列数以及 **Wrap commit descriptions as you type**。

在说明下方，**Author** 显示 Git 将为该提交记录的姓名和邮箱。如果显示 **Set user.name and user.email to commit**，说明 Git 没有可用于提交的身份；参阅[检查 Git 和你的身份](#check-git-and-your-identity)。

### 修补提交与跳过钩子

提交说明下方有两个复选框，会改变按钮的作用：

- **Amend previous commit** 用已暂存的更改和新的说明替换上一次提交。两个字段会填入上一次提交的说明，关闭该选项后，你之前输入的内容会恢复。按钮会变成 **Amend** 和 **Amend & Push**。如果要修补的提交已经在远程仓库中，则需要明确执行带租约的强制推送。
- **Skip hooks** 提交时不运行仓库的 `pre-commit` 和 `commit-msg` 钩子，相当于 `git commit --no-verify`。其他钩子（例如 `prepare-commit-msg` 和 `post-commit`）仍会运行。此时 **Commit & Push** 还会跳过 `pre-push` 钩子。按钮会显示你的选择，例如 **Commit without Hooks** 或 **Amend & Push without Hooks**。

**Skip hooks** 对同一窗口中之后的提交保持开启，直到你将它关闭。它不会被保存，因此新窗口总会运行钩子。工具栏的 **Push** 始终运行钩子。

Git LFS 通过它的 `pre-push` 钩子上传文件内容。当 **Commit & Push** 跳过该钩子，而要发布的提交包含 LFS 文件时，GitComet 会在推送前自行运行 `git lfs push`。如果缺少 LFS 内容，推送会停止，而不会发布远程仓库无法提供文件的提交。

部分暂存、比较、预览和 blame 请参阅[审阅更改](/getting-started/reviewing-changes/)。

## 与远程仓库同步

**Fetch** 下载远程历史，让你可以审阅传入的更改。**Pull** 将远程更改整合到当前分支；GitComet 提供合并、变基和快进策略。**Push** 将本地提交发布到配置的远程仓库。

GitComet 使用你的 Git 身份验证设置，并可以在应用中显示凭据、SSH 密码短语和主机验证提示。SSH 远程仓库请参阅 [SSH 密钥](/getting-started/ssh-keys/)，这些操作的区别请参阅[获取、拉取与推送](/getting-started/git-concepts/fetch-pull-and-push/)。

## 本节内容

- [审阅更改](/getting-started/reviewing-changes/)
- [Git 基础](/getting-started/git-concepts/)
- [SSH 密钥](/getting-started/ssh-keys/)
- [用于 Git 托管平台的 SSH 密钥](/getting-started/ssh-keys-for-git-hosts/)
- [中止或撤销合并](/getting-started/undoing-a-merge/)
