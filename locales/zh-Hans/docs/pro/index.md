---
title: "GitComet Pro"
navTitle: "概述"
description: "GitComet Pro 在 GitComet 的基础上增加了什么、需要什么，以及从哪里开始。在桌面上评审并批准六个代码托管平台上的拉取请求。"
section: pro-overview
sectionTitle: "概述"
sectionOrder: 101
order: 1
reviewedVersion: "1.1.0"
origin: ai
---

GitComet Pro 是 GitComet 的付费版。它是同一个桌面 Git 客户端，并增加了拉取请求评审、代码托管平台工作空间和可选的 AI。[开源版文档](/)中的所有内容也适用于 Pro；这里的页面只介绍 Pro 增加的内容。

## Pro 增加的内容

- **Review** 在一个界面中读取拉取请求、本地分支、工作区或链接的工作区，数据来自你本地的 Git。你可以将文件标记为已审阅，对代码行发表评论，最后给出结论并发布到代码托管平台。参阅[评审收件箱](/pro/review/)。
- **Explore** 列出每个已批准的远程仓库的拉取请求、议题和 CI 运行，并在平台支持时提供合并、自动合并、合并队列和重新运行。参阅[检查与合并](/pro/review/checks-and-merging/)。
- **Forge connections**：连接 GitHub、GitLab、Azure DevOps、Bitbucket、Gitea 和 Forgejo，托管或自托管均可。可以同时连接多个账户。参阅[连接代码托管平台](/pro/forge-connections/)。
- **编码智能体**：你已经在使用的 Claude Code、Codex、OpenCode 和 Copilot CLI 等，会作为会话显示在你的历史旁边。
- **可选的 AI**：使用你自己的服务商，提供提交说明草稿、Review 中的解释、拉取请求的 AI 评审报告，以及合并冲突方面的帮助。在你开启之前，AI 处于关闭状态。参阅[发送的内容与关闭 AI](/pro/ai/)。

## Pro 的要求

- GitComet Pro 账户和许可证。账户仅用于登录、许可和更新；参阅[在此设备上激活](/pro/get-started/activate/)。
- 与免费版相同，需要 Git 2.53 或更高版本。
- 要使用代码托管平台功能，需要该平台的账户。凭据保存在设备上操作系统的钥匙串中。

你的仓库、拉取请求、评论和平台令牌绝不会经过 GitComet 的服务器。桌面应用直接与你的代码托管平台通信。

## 从这里开始

1. [安装 GitComet Pro](/pro/get-started/install/)
2. [在此设备上激活](/pro/get-started/activate/)
3. [连接代码托管平台](/pro/forge-connections/)并[批准仓库](/pro/forge-connections/approve-repositories/)
4. [评审拉取请求](/pro/review/review-a-pull-request/)

各版本的发布说明见 [GitComet Pro 更新日志](https://gitcomet.dev/pro/changelog/)。

[GitComet Pro 参考](/gitcomet-pro/)介绍项目与配置文件、单点登录、隐私与支持，以及[代码托管平台支持表](/gitcomet-pro/forge-support-matrix/)。
