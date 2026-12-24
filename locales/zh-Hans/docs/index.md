---
title: "简介"
navTitle: "简介"
description: "安装 GitComet，学习浏览仓库、精确暂存、历史操作、差异与合并工具、快捷键、主题和故障排除。"
section: Introduction
sectionTitle: "简介"
sectionOrder: 1
order: 1
origin: ai
---

GitComet 是一款面向 Linux、macOS 和 Windows 的开源桌面 Git 客户端。你可以用它浏览仓库历史、审阅和暂存更改、创建提交、管理分支以及解决冲突。

桌面端的操作都在本地进行，不需要 GitComet 账号。获取、拉取和推送会连接到你配置的 Git 远程仓库。开源版对个人和商业用途都免费。

## 从这里开始

- [**安装**](/installation/)：通过软件包或源代码安装
- [**快速上手**](/getting-started/)：打开仓库、完成第一次提交、Git 基础知识和身份验证
- [**审阅更改**](/getting-started/reviewing-changes/)：按行和补丁块暂存、比较、文件编辑器和 blame
- [**差异与合并工具**](/diff-and-merge-tools/)：将 GitComet 用作 `git difftool` 和 `git mergetool`
- [**键盘快捷键**](/keyboard-shortcuts/)：应用、文本输入和差异导航的快捷键
- [**主题**](/themes/)：内置主题、切换主题和自定义主题 JSON 包
- [**故障排除**](/troubleshooting/)：诊断问题

如果你刚开始使用 GitComet，请先阅读[安装](/installation/)，然后继续阅读[快速上手](/getting-started/)。

## 日常操作

- 以内联或并排方式查看差异，可以逐行比较，也可以用 [Difftastic](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic) 按语法比较；既可以一次看一个文件，也可以[在一个视图中查看所有文件](/getting-started/reviewing-changes/#scroll-through-all-files)。
- 暂存整个文件、补丁块或单独的行。
- 将提交、分支和标签相互比较，或与工作区比较。
- 用[交互式变基](/getting-started/git-concepts/rebase/#interactive-rebase-in-gitcomet)、压缩和拣选整理本地历史。
- 使用[链接的工作区](/getting-started/git-concepts/worktree/#linked-worktrees)、[子模组](/getting-started/git-concepts/submodules/)和[储藏](/getting-started/git-concepts/stash/)，也可以只储藏选中的文件、补丁块或行。
- 无需检出即可[更新或推送分支](/getting-started/git-concepts/branch/#update-or-push-a-branch-without-checking-it-out)，还可以运行 [Git Flow](/getting-started/git-concepts/branch/#git-flow) 命令。
- 在[交互式合并工具](/diff-and-merge-tools/#interactive-conflict-resolution)中解决冲突，或将 GitComet 注册为命令行的 difftool 和 mergetool。
- 在 macOS 上按 `Cmd+P`，在 Windows 和 Linux 上按 `Ctrl+P`，即可打开命令面板查找操作。

## 版本与发布

这些指南介绍 **GitComet 0.4.0** 开源版桌面应用，包括工作空间、工作区标签页组、文件管理、Difftastic 差异、Git Flow、Git LFS、git-annex，以及图片和 Mermaid 预览。付费版 GitComet Pro 增加了代码托管平台连接、拉取请求评审、AI 辅助和单点登录。设置和使用方法请参阅 [GitComet Pro 指南](/pro/)。[GitComet Pro 页面](https://gitcomet.dev/pro/)介绍方案和价格，[版本页面](https://gitcomet.dev/#editions)比较各个版本。

GitComet 更新很快。如果你的应用中没有这里介绍的某个控件，请对照[更新日志](https://gitcomet.dev/changelog/)和[已发布的版本](https://github.com/Auto-Explore/GitComet/releases)检查应用版本。

## 更多资源

- [提出功能建议或报告错误](https://github.com/Auto-Explore/GitComet/issues)
- [加入我们的 Discord](https://discord.gg/2ufDGP8RnA)
- [GitComet 能做什么](https://gitcomet.dev/features/)：完整的功能列表。
- [更新日志](https://gitcomet.dev/changelog/)：所有版本，最新的在最前面。
