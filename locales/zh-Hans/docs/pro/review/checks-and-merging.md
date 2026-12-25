---
title: "检查与合并"
navTitle: "检查与合并"
description: "在 Review 中阅读拉取请求的检查和注解，然后在 GitComet Pro 的 Explore 中进行合并、更新，或使用自动合并和合并队列。"
section: pro-review
sectionTitle: "评审"
sectionOrder: 104
order: 5
reviewedVersion: "1.1.0"
origin: ai
---

Review 显示拉取请求的检查是否通过。合并在 Explore 中进行，拉取请求的操作都在那里。

## Review 中的检查

打开 **Evidence** 标签页，或按 `E`。**Checks** 将每项检查列为 **Passed**、**Failed**、**Running** 或 **Waiting**。**Annotations** 按文件和行对检查的注解进行分组；选择某项检查可查看其注解。

检查属于某个修订版本。如果你正在阅读较旧的修订版本，Evidence 会说明这些检查针对平台上较新的版本。没有拉取请求的分支和工作区没有检查。

## 在 Explore 中合并

从操作栏打开 Explore，选择 **Pull requests**，然后打开拉取请求。完成评审后，Review 的 **Discussion** 标签页中的 **Open pull request page** 也会带你到那里。提供的操作取决于平台、仓库的设置和你的权限；无法使用的操作会在工具提示中说明原因。

有关特定版本的支持情况，请参阅[代码托管平台支持表](/gitcomet-pro/forge-support-matrix/)。

| 平台 | 合并方式 | 其他操作 |
| --- | --- | --- |
| GitHub | 合并、压缩、变基 | 自动合并、github.com 上的合并队列、通过合并或变基更新 |
| GitLab | 合并、压缩 | 自动合并、GitLab 17.11 及更高版本上的合并列车、通过变基更新 |
| Azure DevOps | 合并、压缩、变基 | 自动完成 |
| Bitbucket Cloud | 合并、压缩 | |
| Bitbucket Data Center | 合并、压缩、变基 | |
| Gitea 和 Forgejo | 合并、压缩、变基 | 通过合并或变基更新 |

当 GitHub 仓库使用合并队列时，会显示 **Join merge queue** 和 **Leave merge queue**。**Enable auto-merge**（在 Azure DevOps 上为 **Enable auto-complete**）会在满足要求时合并拉取请求。

## 合并后清理

合并后，**Clean up leftovers?** 会列出该拉取请求留下的本地分支、远程分支和链接的工作区。选择要删除哪些。参阅[合并之后](/gitcomet-pro/explore/#after-a-merge)。

## Actions 与运行

Explore → **Actions** 列出仓库的 CI 运行。在平台支持的情况下，你可以阅读作业日志，并使用 **Re-run**、**Re-run failed jobs** 和 **Cancel run**。已完成的作业会在第一个失败的步骤处打开；其他步骤在你选择时加载。

## 冲突

有冲突的拉取请求会在 Review 的标题区显示 **Conflicts**。**Resolve merge** 会选择或添加一个带有该拉取请求分支的本地工作区，并将 base 合并到其中，这样你就可以在那里使用 GitComet 的合并工具解决冲突。在你推送之前，不会推送任何内容。[差异与合并工具](/diff-and-merge-tools/)介绍合并工具，[发送的内容与关闭 AI](/pro/ai/)介绍 **Resolve using AI**。
