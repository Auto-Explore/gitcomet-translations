---
title: "分支"
description: "了解 Git 分支是什么、如何移动，以及本地与远程分支的跟踪如何运作。无需检出即可更新或推送分支，并在 GitComet 中使用 Git Flow。"
section: Getting Started
sectionTitle: "快速上手"
reviewedVersion: "0.4.0"
sectionOrder: 3
order: 12
origin: ai
---

分支是[仓库](../repository/)中一条有名称的开发线。实际上，分支是指向某个提交的标签；在该分支上添加新提交时，标签会随之向前移动。

分支是 Git 的核心概念之一，因为它让你在处理一项更改时不影响另一项。稳定的共享工作通常放在 `main` 上，新功能可以在 `feature/login` 上开发，错误修复可以在 `fix/startup-crash` 上进行。每个分支都让这份工作在提交历史中有自己的位置。

## 为什么需要分支

分支让以下事情变得更容易：

- 独立开发功能、修复或实验
- 把未完成的工作与稳定代码分开
- 协作时，不必让所有人都直接提交到同一条历史线
- 在更改合并到共享分支之前进行评审

没有分支，所有更改都只能发生在一条连续的历史中。这很快就会难以管理，尤其是多人在同一个仓库中工作时。

## 如何理解分支

可以把分支看作一个可移动的名称，它附在一条开发线的最新提交上。

```text
A --- B --- C  main
            ^
            HEAD
```

在这个例子中，`main` 指向提交 `C`，而 `HEAD` 表示当前检出的分支是 `main`。

在当前检出的分支上添加新提交时，道理也一样。例如，`main` 当前指向提交 `A`，你在它之上创建了新提交 `B`，那么：

- `A` 是 `B` 的父提交
- `B` 成为分支 `main` 所指向的新提交
- `HEAD` 随 `main` 移动，现在指向 `B`

```text
Before:

A  main
^
HEAD

After committing B on main:

A --- B  main
      ^
      HEAD
```

例如：

1. 你从 `main` 开始。
2. 你创建了一个名为 `feature/login` 的新分支。
3. 两个分支名称最初指向同一个提交。
4. 你在 `feature/login` 上做了两个新提交。
5. `feature/login` 向前移动到这些新提交，而 `main` 留在原处。

```text
Before new work:

A --- B  main, feature/login

After two commits on feature/login:

A --- B  main
       \
        C --- D  feature/login
                 ^
                 HEAD
```

这就是 Git 中分支很轻量的原因。创建分支时，Git 并不会复制整个仓库，主要只是在同一个提交图中再创建一个指针。

## 当前分支

任何时候，你通常都在一个当前分支上工作。新提交会添加到这个分支上。

如果从一个分支切换到另一个分支，Git 会更新工作区，使其与检出的分支一致。因此，切换分支可能会改变你在本地看到的文件。

```text
HEAD -> main

or after switching:

HEAD -> feature/login
```

当前分支与 `HEAD` 的关系在[历史与 HEAD](../history-and-head/)中有介绍，简单来说，`HEAD` 通常指向你当前检出的分支。

## 创建和切换分支

常见的工作流如下：

1. 从某个分支开始，例如 `main`。
2. 为即将开始的工作创建新分支。
3. 在该分支上提交你的更改。
4. 之后根据团队的工作流，合并或变基这些工作。

创建分支时，除非你明确指定其他起点，否则它从当前提交开始。这个起点很重要，因为它决定了分支从哪段历史开始。

切换分支不会删除你的提交，只会改变你当前查看和延续的开发线。如果 Git 阻止切换分支，通常是因为未提交的更改会被覆盖，需要先提交、储藏或丢弃。

## 克隆后的分支

当你[克隆](../clone/)仓库时，Git 会在你的电脑上创建仓库历史的本地副本，并检出一个分支供你使用。

在典型的克隆中：

- 你会得到一个当前本地分支，通常是 `main`
- Git 还会记录远程仓库的分支信息
- 该远程仓库通常名为 `origin`

也就是说，克隆之后你并不会一直只有一个分支可用。它给你一个起始的本地分支，并让你可以访问仓库中的其他分支。

## 本地分支

本地分支是存在于你这份仓库副本中的分支。

你会用它来：

- 在切换任务时切换过去
- 直接在自己的电脑上提交
- 在本地开发功能、修复问题或做实验

如果你在本地创建 `feature/login`，在把它推送到远程仓库之前，这个分支只存在于你的电脑上。

## 远程分支与跟踪

与 GitHub 这类服务共享的仓库还有远程分支。在日常使用 Git 时，你通常会看到 `origin/main` 或 `origin/feature/login` 这样的名称。

这些名称可以帮助你回答以下问题：

- 远程上有哪些分支
- 你的本地分支是领先还是落后
- 下一次推送或拉取会到哪里

跟踪分支是设置为跟随某个远程分支的本地分支。例如，你的本地 `main` 分支可能跟踪 `origin/main`。

```text
Local repository           Remote repository

main  ------------------>  origin/main
feature/login ---------->  origin/feature/login
experiment                 (no remote branch yet)
```

上图中的箭头表示跟踪关系，不表示整个仓库的副本。

当本地分支跟踪远程分支时，Git 就知道：

- `git pull` 应该把该远程分支的更改带到你的本地分支
- `git push` 应该把你的本地提交发送到该远程分支
- 领先和落后的数量应该与该远程分支比较

正是这种跟踪关系，让日常的 Git 工作流在初次设置之后显得很自动。

## 本地分支与跟踪分支

这两个术语相关，但并不相同：

- 本地分支是你本地仓库中的任何分支。
- 跟踪分支是配置了上游远程分支的本地分支。

也就是说：

- 每个跟踪分支都是本地分支
- 并非每个本地分支都是跟踪分支

例如，你可以创建一个不跟踪任何分支的纯本地实验分支，也可以创建一个专门用来跟随 `origin/feature/login` 的分支。

本页主要介绍分支模型。有关网络方面的内容，请参阅[仓库](../repository/)和[获取、拉取与推送](../fetch-pull-and-push/)。

## GitComet 中的分支

在 GitComet 中，分支信息可以帮助你快速回答几个重要问题：

- 你当前在哪个分支上
- 你看到的是主开发线还是旁支
- 你当前的工作与其他分支和共享历史有什么关系
- 你的本地分支是否连接到远程分支

这一点很重要，因为许多 Git 操作都取决于当前分支。提交、拉取、推送、合并和变基都在特定的分支上进行。

### 无需检出即可更新或推送分支

右键点击当前分支以外的本地分支，打开 **Update or push**：

| 操作 | 作用 |
| --- | --- |
| **Fast-forward to upstream** | 将分支移动到上次获取时的上游位置。 |
| **Fetch and fast-forward** | 只获取该上游分支，然后将分支移动到那里。 |
| **Push branch** | 将分支的提交推送到其上游。如果没有上游，会出现对话框询问远程仓库和分支。 |
| **Set upstream branch** 或 **Change upstream branch** | 将分支关联到远程分支。 |

两种更新都只做快进，因此绝不会创建合并提交或丢弃本地提交。如果分支在链接的工作区中检出，则会在该工作区中更新，且该工作区必须没有未提交的更改。命令面板提供 **Fetch and Fast-Forward Branch** 和 **Push Branch**。

如果要把另一个分支合并到当前分支，请在该分支的菜单中使用 **Pull into current**；参阅[获取、拉取与推送](../fetch-pull-and-push/#pull-from-another-branch)。

### 删除分支

当 Git 拒绝删除分支时（例如它尚未合并），会出现标题为 **Delete branch anyway?** 的通知，显示强制命令，并提供 **Delete anyway** 和 **Cancel**。

### Git Flow

GitComet 自行运行 Git Flow，无需安装任何东西，并且可以用于由 git-flow AVH、git-flow-next 或 Sourcetree 设置的仓库。

1. 打开 **Repository Settings** → **Git Flow**，选择一个预设，例如 **Classic**、**GitHub flow** 或 **GitLab flow**，检查各分支，然后选择 **Set up**。
2. 使用操作栏中的 **Git Flow** 徽标来开始、完成或更新分支。徽标的菜单会把推荐的下一步操作放在最前面。在 macOS 上按 `Cmd+Option+F`，在 Windows 和 Linux 上按 `Shift+Alt+F`，可以打开同一个菜单。

每条命令都会先获取，并在运行前预览冲突。完成操作可以一步完成合并、打标签、推送和删除分支。如果冲突使命令停下，操作栏会提供 **Continue** 和 **Abort**。完成之后，只要没有推送任何内容，也没有移除工作区，就会提供 **Undo**。

有关预设、分支类型、钩子和共享的 `.gitflow` 文件，请参阅 [Git Flow 指南](https://github.com/Auto-Explore/GitComet/blob/main/docs/git-flow.md)。
