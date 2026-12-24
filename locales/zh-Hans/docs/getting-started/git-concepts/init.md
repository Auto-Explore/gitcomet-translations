---
title: "初始化"
description: "了解 git init 的作用。"
section: Getting Started
sectionTitle: "快速上手"
sectionOrder: 3
order: 6
origin: ai
---

`git init` 在现有目录中创建新的 Git 仓库。

当你的电脑上已有项目文件夹，并希望 Git 开始跟踪它时，通常从这里开始。

## `git init` 的作用

运行 `git init` 时，Git 会在该目录中设置所需的仓库元数据。

通常意味着：

- 创建隐藏的 `.git` 目录。
- 准备好仓库，让 Git 可以跟踪提交、分支和其他历史数据。
- 将普通文件夹变成 Git [仓库](../repository/)。

它不会自动创建远程仓库、下载历史或在线发布任何内容。

## 何时使用 `git init`

在以下情况下使用 `git init`：

- 你在本地开始了一个项目，想用 Git 跟踪它。
- 你收到一个还不是 Git 仓库的文件夹。
- 你想在第一次[提交](../commit/)之前创建一个全新的仓库。

如果仓库已经存在于其他位置，你通常需要的是[克隆](../clone/)。

## 克隆与初始化

两个命令都会创建可用的本地仓库，但解决的问题不同。

- `git init` 从你已有的目录创建新仓库。
- [克隆](../clone/)会复制现有仓库，包括它的历史和远程信息。

简而言之，用 `git init` 新建仓库，用克隆复制已有的仓库。

## 接下来做什么

初始化仓库后，常见的后续步骤是：

1. 检查[工作区](../worktree/)中有哪些文件。
2. 暂存你想先纳入的文件。
3. 创建第一个[提交](../commit/)。
4. 如果想将仓库[推送](../fetch-pull-and-push/)到其他位置，可以稍后添加远程仓库。

文件夹初始化为 Git 仓库后，GitComet 就可以像打开其他本地仓库一样打开它，并显示它的历史、分支和文件状态。

在项目文件夹的终端中：

```bash
git init
gitcomet .
```

也可以在 GitComet 中用 `Cmd+O` / `Ctrl+O` 打开该文件夹。请按照[快速上手](/getting-started/#make-your-first-commit)审阅、暂存并创建第一次提交。
