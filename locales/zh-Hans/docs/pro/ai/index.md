---
title: "发送的内容与关闭 AI"
navTitle: "AI"
description: "GitComet Pro 的 AI 功能默认关闭。了解你可以使用哪些服务商、每个 AI 操作会发送什么，以及如何完全关闭 AI。"
section: pro-ai
sectionTitle: "AI"
sectionOrder: 105
order: 1
reviewedVersion: "1.1.0"
origin: ai
---

GitComet Pro 不使用 AI 也能工作。在你开启之前，它的 AI 功能处于关闭状态，并且使用的是由你选择并自行付费的服务商。GitComet 的服务器绝不会收到你的代码或请求。

## 开启或关闭 AI

打开 Global Settings → **AI Providers**。**AI features** 开关控制所有 AI 路径。关闭时，不会运行任何与 AI 相关的内容，AI 视图也会保持为空。

开关下方的 **Network** 行会用通俗的语言说明请求当前发送到哪里。例如：“AI features are off. Nothing is contacted.” 或 “Requests go to api.example.com.”

## 服务商

每个服务商都有自己的卡片和开关。开启多个时，请求会发送给标记为 **Default** 的服务商；选择 **Make default** 可指定它。

- **Local model**：你计算机上的服务器，例如 Ollama、llama.cpp 或 LM Studio。请求不会离开这台计算机。
- **OpenAI compatible**：任何支持 OpenAI API 的端点，例如 OpenRouter，使用你自己的密钥。
- **Anthropic Messages**：使用你自己的密钥访问 Anthropic API。
- 你已安装并登录的 **Claude Code**、**Codex**、**OpenCode** 和 **GitHub Copilot** 命令行工具。

命令行工具会以你的登录身份向其自己的服务商发送请求，因此适用该服务商的条款。对于提交说明、解释和草稿，它会在此设备上的一个空文件夹中针对每个请求运行一次，并关闭其工具。**Resolve using AI** 和 AI 评审报告会将它作为智能体在本地仓库中运行，权限由你选择。

你输入的密钥保存在操作系统的钥匙串中。

## 每个 AI 操作会发送什么

每个会发送 AI 请求的操作都带有 AI 标记。在你选择之前，其工具提示会说明它询问什么、发送什么，以及由哪个服务商、模型和推理强度来回答。例如，提交说明草稿会发送已暂存的差异和最近提交的主题行。

GitComet Pro 中的 AI 操作包括：

- 使用 **Write a commit message with AI** 起草提交说明，
- 在 History 的 **AI** 标签页中，为每个补丁块添加说明，以及 **Explain this change**，
- Review 右键菜单中的 **Explain**，用于你点击或选择的行，
- 在 Review 的 **Context** 标签页中，为整个更改起草摘要，
- 在 Explore 中起草拉取请求的标题和描述，
- 拉取请求的 [AI 评审报告](/gitcomet-pro/ai-features/#ai-review-reports)：由你选择的编码智能体进行评审，再由主管模型将它们的回答合并为发现，
- **Resolve using AI**：当合并存在 GitComet 自身无法解决的冲突时，显示在 **Abort merge** 旁边。它会将你的编码智能体作为一个你可以观察的会话来运行，并且绝不会提交。

不会在后台发送任何内容。只有当你选择带有该标记的操作时，才会发起请求。
