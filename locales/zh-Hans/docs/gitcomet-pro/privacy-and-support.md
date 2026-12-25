---
title: "隐私与支持"
navTitle: "隐私与支持"
description: "GitComet Pro 在你的计算机上保留什么、会发送什么，如何从应用联系支持，以及 GitComet Pro 的崩溃报告如何工作。"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 9
origin: ai
---

## 保留在你计算机上的内容

- **你的仓库。** GitComet Pro 在本地处理你的 Git 仓库。要与支持人员共享哪些文件，由你选择。
- **代码托管平台凭据。** 平台的令牌和登录信息存储在操作系统的钥匙串中。GitComet Pro 从你的计算机直接与每个平台通信，凭据绝不会到达 GitComet Pro 的服务器。请参阅[代码托管平台连接](../forge-connections/#connections-stay-on-your-device)。
- **AI 服务商密钥**同样存储在钥匙串中，AI 请求会直接发送到你选择的服务商。AI 默认关闭。请参阅 [AI 功能](../ai-features/#privacy)。
- **设置和评审**存储在 GitComet Pro 自己的 `gitcomet-pro` 文件夹中，与免费版分开。

GitComet Pro 会联系自己的服务器，以便将计算机连接到你的账户、续订许可证和检查更新。

## 联系支持

选择底部栏中的 **Contact Support**，可以报告功能故障、分享改进建议或告诉我们发生了崩溃。

1. 选择报告类型并描述发生的情况。
2. 保持选中 **Send anonymously** 即可不提供回复地址。如果希望支持人员回复，请取消选中并输入你的电子邮件地址。再次选中会清除该地址。
3. 检查要共享的文件的内容，然后选择 **Add files** 或 **Paste screenshot**。你最多可以附加五个任意类型的文件，压缩前总计不超过 10 MiB。发送前可以移除单个文件。
4. 选择 **Review report**。检查文本、文件名、大小和所有图片缩略图。匿名报告仍可能通过你选择分享的细节识别出你的身份。
5. 选择 **Send report**。如果发送失败，可以使用已检查的相同文件重试。

表单包含 GitComet Pro 的版本、构建和平台。它不会查询账户的电子邮件，也不包含原始日志。文件会以原始名称和内容送达。应用可以对它们进行无损压缩以便传输。

你可以将未完成的报告最小化，稍后从 **Contact Support** 继续。你也可以发送电子邮件至 [gitcomet@gitcomet.dev](mailto:gitcomet@gitcomet.dev)。

## 崩溃报告

当 GitComet Pro 意外停止时，它会在下次启动时说明这一情况，并提供通过同一表单发送崩溃报告的选项。与免费版不同，它不会打开 GitHub 议题。

启动时的警告表示上次会话留下了未完成的记录。显示连接失败时，可以识别所涉及的 X11 或 Wayland 事件循环。如果唯一的证据是会话记录，应用会说明原因未知。仅凭该记录无法判断进程是因睡眠、系统关机还是其他事件而结束。

**Include crash diagnostics** 会分享观察到的退出原因（如果有），以及同一会话捕获到 panic 时的数字堆栈位置。被外部终止的进程可能不会留下堆栈。你可以关闭诊断信息，仍然发送你的描述。报告发送成功或明确关闭警告后，你查看过的那次会话的警告就会清除。

崩溃日志保存在本地，位置与免费版相同，只是在 `gitcomet-pro` 而不是 `gitcomet` 下。例如，在 Linux 上位于 `~/.local/state/gitcomet-pro/crashes/`。其他平台请参阅[崩溃报告](/troubleshooting/crash-reports/)。
