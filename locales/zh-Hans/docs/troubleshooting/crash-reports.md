---
title: "崩溃报告"
description: "查找崩溃日志，并附上调查所需的详细信息来报告崩溃。"
section: Troubleshooting
sectionTitle: "故障排除"
sectionOrder: 7
order: 2
origin: ai
---

## 崩溃日志

GitComet 会记录 Rust panic、运行时错误，以及意外结束的会话的恢复信息。日志保存在：

- Linux：`$XDG_STATE_HOME/gitcomet/crashes/`（后备位置：`~/.local/state/gitcomet/crashes/`）
- macOS：`~/Library/Logs/gitcomet/crashes/`
- Windows：`%LOCALAPPDATA%\gitcomet\crashes\`（后备位置：`%APPDATA%\gitcomet\crashes\`）

| 文件 | 包含的内容 |
| --- | --- |
| `panic-*.log` | Rust panic 的详细信息和回溯。Difftastic 内部的 panic 不会写入日志；该文件会改用逐行差异。 |
| `session-in-progress-<pid>.log` | 特定于进程的会话标记。在原生代码中止、进程被终止或界面意外退出后，它可能仍然存在。 |
| `last-runtime-error-<pid>.log` | 最近记录的运行时错误，包括其调用位置和可用的消息。 |
| `pending-startup-report.log` | 为下次启动时的通知保留的已恢复崩溃信息。 |

会话标记可能属于仍在运行的 GitComet 实例。恢复时会忽略这些实例，而不会把它们当作崩溃。

未正常结束的会话本身不会记录堆栈或原因。在 Linux 上，报告可以指出 X11 或 Wayland 事件循环返回的错误。Rust panic 可以提供 panic 发生处的堆栈。

## 报告崩溃

1. 再次启动 GitComet。下次启动界面时会显示恢复的报告。如果从终端启动，GitComet 还会在终端中打印预先填好的议题 URL 和日志路径；在 Linux 和 macOS 上，请使用 `gitcomet --foreground`，使终端保持连接并显示整个会话的输出。
2. 打开报告并检查预先填好的 [GitHub 议题](https://github.com/Auto-Explore/GitComet/issues)。其中包含应用版本、平台、可用的故障详细信息和捕获的回溯。GitComet Pro 则会打开自己的[联系支持表单](/gitcomet-pro/privacy-and-support/)。
3. 补充导致崩溃的步骤和你当时正在执行的操作。请注明安装方式和相关的仓库特征，例如差异很大或正在进行合并。
4. 提交议题之前，请检查其中的路径或其他敏感信息，并在需要时附上相关日志。

在免费版中，打开 GitHub 议题后通知仍会保留，直到你关闭它。在 Pro 中，提交成功即表示已确认所查看的事件。如果之后的启动失败，待处理的报告会保留。

如果应用打开后很快就关闭，来不及显示通知，请直接打开日志目录，并手动创建包含相同详细信息的议题。
