---
title: "AI 功能"
description: "开启 GitComet Pro 的可选 AI 功能，选择本地模型、API 端点或编码智能体 CLI 作为服务商，并使用 AI 提交说明、解释、AI 备注、AI 评审报告、合并冲突帮助和编码智能体会话状态。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 7
reviewedVersion: "1.1.0"
origin: ai
---

GitComet Pro 的 AI 功能是可选的，并且**默认关闭**。在你开启它们并设置服务商之前，不会运行任何与 AI 相关的内容，也不会向任何地方发送内容。每个会发送 AI 请求的操作都带有 AI 标记，让你可以将它与应用的其他部分区分开。

## 开启 AI 并选择服务商

1. 打开 Global Settings（macOS 上为 `Cmd+,`，Windows 和 Linux 上为 `Ctrl+,`），然后选择 **AI Providers**。
2. 开启 **AI features**。
3. 选择一个服务商卡片，填写其设置，然后选择 **Save**。**Test connection** 会向服务商发送一个简短的测试请求。

| 服务商 | 使用的内容 |
| --- | --- |
| **Local model** | 这台计算机上的模型服务器。请求不会离开这台计算机。 |
| **OpenAI compatible** | 任何支持 OpenAI 格式的 API。输入其 **Endpoint**（基础 URL，必要时包含 `/v1`）、**Model name** 和 **API key**。 |
| **Anthropic Messages** | Anthropic 的 Messages API，使用你自己的 API 密钥。 |
| **Claude Code CLI**、**Codex CLI**、**OpenCode CLI**、**GitHub Copilot CLI** | 安装在这台计算机上的编码智能体 CLI，使用你自己的登录身份。GitComet Pro 会在你的 `PATH` 中查找它；如需使用其他位置的 CLI，请输入 **Binary path**。 |

每个服务商都有自己的开关。开启多个时，请求会发送给标记为 **Default** 的服务商；选择 **Make default** 可更改。页面顶部的 **Network** 行始终会说明请求发送到哪里，例如 **Requests stay on this machine** 或 **Requests go to** 加上主机名。

API 密钥保存在操作系统的钥匙串中，绝不会保存在 GitComet Pro 的设置文件中。**Remove** 会删除服务商及其保存的密钥。

关闭 **AI features** 会立即停止所有 AI 路径，并让 AI 视图保持为空。

### Windows 上的 CLI 服务商

在 Windows 上，使用 npm 安装的 CLI 通过其 `.cmd` 文件启动。如果 GitComet Pro 无法启动某个 CLI，请将其 `.exe` 或 `.cmd` 文件的路径填入 **Binary path**。

## AI 提交说明

有已暂存的更改时，选择提交框中 **Previous commit messages** 旁边的 AI 按钮。GitComet Pro 会为已暂存的更改编写说明并放入提交框，你可以在提交前进行编辑。

## 解释更改

在 History 中打开某个文件的更改，然后从命令面板运行 **Explain this change**，或在 macOS 上按 `Cmd+Option+E`，在 Windows 和 Linux 上按 `Ctrl+Alt+E`。解释会显示在侧边栏的 **AI** 标签页中。

**Annotate this change** 会请求为所选提交或工作区更改中的每个补丁块提供简短备注，并给出各自的风险级别。选择一条备注即可在差异中打开其文件。备注是模型对更改的解读，而不是结论。

## 使用 AI 解决合并冲突

当合并因冲突而停止时，History 会在 **Abort merge** 旁边显示 **Resolve using AI**。它需要一个 CLI 服务商；仅有模型端点无法编辑文件。

1. GitComet 会先解决它能安全解决的部分，并暂存已完全解决的文件。
2. 然后，GitComet Pro 会在你的工作区中将 CLI 作为智能体启动，并提供剩余的冲突、两个分支的摘要以及你添加的指示。
3. 在打开的面板中跟进对话。运行期间，你可以更改模型、推理强度和访问级别。

| 访问级别 | 智能体可以做什么 |
| --- | --- |
| **Sandboxed** | 编辑文件和运行命令。GitComet Pro 会拒绝更改历史的 Git 命令。 |
| **Ask first** | 每个命令和编辑都要等待你批准。 |
| **Full access**（默认） | CLI 自身允许的任何操作。GitComet Pro 不会保护历史。 |

GitComet Pro 会暂存智能体解决的文件，但绝不会提交。有些文件绝不会交给智能体，并会注明原因，包括在一方被删除、添加或重命名的文件、子模组、符号链接、Git LFS 文件、`.gitattributes` 指定以其他方式合并的文件、非 UTF-8 文本，以及合并停止后在磁盘上发生更改的文件。

**Stop and close** 会结束会话。最小化面板后，智能体会继续工作。仓库的标签页会显示会话的标记：正在工作、需要处理、已完成或失败。智能体仍在工作时，退出应用或关闭窗口、标签页都会先询问你。

## AI 评审报告

在 [Review](../review/) 中打开拉取请求时，**Report** 标签页包含 AI 报告。由你选择的编码智能体 CLI 各自评审该拉取请求，再由主管模型将它们的回答合并为与代码行关联的发现。报告只提供发现，绝不给出结论，也不会向平台发布任何内容。

### 设置并运行评审

1. 打开 **Report** 标签页。在 **Reviewers** 下选择进行评审的 CLI，并选择一个 **Manager**。Codex、Claude Code、GitHub Copilot 和 OpenCode 1 可以评审。模型端点可以作为主管，但不能作为评审者。
2. 为这次运行选择 **Permissions**。同一级别适用于每个评审者。
3. 在 **Instructions** 下，勾选评审者应遵循的指示。
4. 检查运行按钮上方显示的工作区，然后选择 **Run review**。使用 **Full permissions** 时，按钮显示为 **Run · Full access**。

每个评审者都在位于拉取请求最新提交的同一个工作区中独立评审。如果没有干净的工作区，GitComet Pro 会为这次运行添加一个，并在之后保留它。

| 权限 | 评审者可以做什么 |
| --- | --- |
| **Read only** | 读取本地仓库中的文件，并运行可识别的检查命令。GitComet Pro 会拒绝编辑，并对其他任何操作进行询问。 |
| **Auto** | 还可以在不询问的情况下读取本地仓库之外的文件。这可能会暴露私人文件。 |
| **Full permissions** | 无需询问即可读取和编辑工作区之外的文件、运行命令和推送提交。仅对你信任的更改使用。 |

默认为 **Full permissions**。可在 Global Settings → **Code Review** → **AI report** 中设置 **Default permissions**、默认评审者和主管模型。在 Report 标签页中所做的选择只适用于一次运行。

要编写指示，请打开 Global Settings → **Code Review** → **Instructions**，然后选择 **Add instruction**。为它命名，并填写评审者应阅读的文本。**Include by default** 会为每次新运行选中它。指示以纯文本形式保存在此设备上，因此请不要包含机密信息。

如果拉取请求更改了编码智能体的配置方式，例如 `.claude` 或 `.codex` 下的文件，运行会等待，直到你选择 **Review with these files in effect**。

### 评审运行期间

每个评审者都有自己的对话，你可以在其中回答它的问题和批准请求，或使用 **Stop** 停止它。**Finish with N reviews** 会停止其余评审者，并将已完成的 N 份评审交给主管模型。**Cancel review** 会结束运行，不生成报告。

评审运行期间，你可以继续工作。Explore 中该拉取请求的预览和侧边栏的 **Coding agents** 部分会显示其状态。如果在运行期间退出，**Save and quit** 会将已完成的回答保留在此设备上，以便稍后在 Report 标签页中选择 **Resume review**；**Discard and quit** 会放弃未完成的运行。

### 阅读报告

报告开头的 **Where to look** 会列出更改的文件，并说明每个文件被多少条发现提及、最近有多少次提交更改过该文件，以及其中更改过的函数的复杂度有何变化。随后是各条发现，每条都有严重程度和提出它的评审者数量。

- **Show in code** 会打开发现所指的代码行，“后退”可返回报告。
- **Comment** 会打开 Review 的评论编辑框并填入该发现的文本，供你编辑和发布。
- **Dismiss** 会将发现收起，**Undo** 可将其恢复。**Copy findings** 会复制你未忽略的发现。
- **Reviewer results** 显示每个评审者自己的回答。

当拉取请求有新提交时，报告会说明它是针对哪个修订版本生成的。发现会跟随其代码行；如果对应的代码行已不存在，可以将发现作为文件评论发布。**Review again** 会开始新的运行。

如果主管模型没有给出摘要，**Summarise again** 会使用相同的评审再次请求它。拉取请求更改后，不再提供此选项。

## 编码智能体会话

GitComet Pro 会显示你自己在其应用或终端中运行、正在处理某个仓库的编码智能体：Claude Code、Codex、OpenCode 和 GitHub Copilot CLI。它不会启动或控制它们。

开启 AI 并开启该智能体的 CLI 服务商后：

- History 会标记每个活动会话所基于的提交，并按其状态着色：正在运行、等待你处理或空闲。
- 侧边栏的 **Coding agents** 部分和一个状态项会列出这些会话。
- 会话的菜单可以将其窗口置于最前或在智能体的应用中打开它，在终端中恢复它，复制其恢复命令或会话 ID，以及打开其工作区。

### 会话状态钩子

没有钩子时，GitComet Pro 会根据每个智能体的记录读取状态。对于 Claude Code 和 Codex，你还可以安装钩子，在会话等待你处理时进行报告。在 Global Settings → **AI Providers** 中选择该智能体，然后选择 **Install hooks**。GitComet Pro 会将它们写入智能体自己的设置文件，并先将该文件备份为 `*.before-gitcomet-pro`：

- Claude Code：`~/.claude/settings.json`（或 `CLAUDE_CONFIG_DIR` 中的文件夹）；
- Codex：`~/.codex/hooks.json`（或 `CODEX_HOME` 中的文件夹）。Codex 会先要求你在 `/hooks` 中信任新钩子，然后才运行它们。

每个钩子都会运行 GitComet Pro 自己的命令，该命令只记录会话的 ID、文件夹和状态，绝不记录提示内容。**Uninstall hooks** 可移除它们。如果移动了应用，请重新安装钩子。

### GNOME 上的终端窗口

在 GNOME 上，只有 GNOME Shell 可以将其他应用的窗口置于最前。要在点击智能体时将其所在的终端窗口置于最前，请在 **AI Providers** 下选择 **Install GNOME extension**。该扩展只会列出窗口并将 GitComet Pro 请求的窗口置于最前，不做其他任何事情。你需要注销并重新登录，GNOME 才会启动新扩展。

## 隐私

- **请求会直接发送到你选择的服务商。** 它们不会经过 GitComet Pro 的服务器。使用本地模型时，请求不会离开你的计算机。
- **读取智能体会话仅限元数据。** GitComet Pro 会从智能体保存在磁盘上的内容中读取会话 ID、文件夹、状态、时间和会话标题，绝不读取提示内容或消息。除非你安装钩子，否则它不会向智能体的设置写入任何内容。

CLI 服务商可以做什么取决于具体功能：

| 功能 | CLI 的运行位置及其限制 |
| --- | --- |
| 提交说明、解释和备注 | 一个空文件夹，每个请求运行一次，工具关闭；不保留任何内容。 |
| Resolve using AI | 你的工作区。访问级别会对其进行限制；**Full access** 则由 CLI 自行决定限制。 |
| AI 评审报告 | 拉取请求的本地仓库。**Auto** 还会读取其外部的文件。默认的 **Full permissions** 还可以编辑这些文件。 |

CLI 使用你自己的登录身份及其自己的服务商。

### AI 报告发送和保留的内容

每个评审者 CLI 会自行读取拉取请求的本地仓库。在 **GitComet's notes** 下，勾选还要提供给评审者的备注。Global Settings → **Code Review** 用于设置哪些备注默认勾选。

备注包括拉取请求的标题和描述、提交主题行、检查，以及更改文件的路径和行数。它们还包括 GitComet 自己的度量，例如复杂度、历史和代码所有者。备注不包含任何源代码文本。

评审者还会收到你勾选的每条指示的文本。

主管模型会收到评审者的回答和更改文件的路径。

报告和评审者的回答存储在此设备上。当你退出登录、移除代码托管平台连接或撤销仓库的批准时，它们会被删除。
