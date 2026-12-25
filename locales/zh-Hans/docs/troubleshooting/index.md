---
title: "故障排除"
reviewedVersion: "0.3.3"
description: "诊断 GitComet 的问题，收集有用的信息并报告问题。查找有关 Git 设置、启动问题、图形、身份验证和合并冲突的帮助。"
section: Troubleshooting
sectionTitle: "故障排除"
sectionOrder: 7
order: 1
origin: ai
---

GitComet 的行为与预期不符时，请参阅本部分。

本部分内容：

- [崩溃报告](/troubleshooting/crash-reports/)

如果进行了不需要的合并，请参阅[中止或撤销合并](/getting-started/undoing-a-merge/)。

## 首先检查

检查问题是否已在较新的版本中修复：[更新日志](https://gitcomet.dev/changelog/)列出了每个发布版本，[下载](https://gitcomet.dev/download/)页面提供各平台的安装说明。

## 缺少 Git 或 Git 版本过旧

GitComet 需要 Git 2.53 或更高版本。在 Global Settings → **Executables** 中检查应用报告的版本和路径。桌面应用的环境可能与终端的环境不同。如果 Git 版本较旧，应用会显示更新提示，并停用需要较新 Git 的功能，包括仓库维护。

选择 **System PATH** 可使用自动查找，选择 **Custom executable** 可明确指定 Git。你可以浏览到可执行文件，也可以输入其路径并选择 **Use Path**。如果 GitComet 打开了提示 Git 不可用的界面，请使用其中的 **Open Global Settings** 操作来更正路径。

## Linux 窗口无法打开

请在活动的 Wayland 或 X11 桌面会话中启动 GitComet。在 WSL 中，请使用 WSLg。仅有 Wayland 的会话需要同时设置 `WAYLAND_DISPLAY` 和 `XDG_RUNTIME_DIR`；X11 需要 `DISPLAY`。

如果主窗口无法打开，GitComet 的错误信息会列出每个根本原因；报告问题时请附上全部内容。

如果在 Debian 或 Ubuntu 上，手动安装的二进制文件报告缺少 Fontconfig、XCB、XKB、Vulkan、EGL 或 Wayland 库，请安装 [Linux 安装指南](/installation/linux/)中列出的运行时库。该指南包含安装命令，以及无法运行 AppImage 的系统可用的替代方式。

## 运行 `gitcomet` 后终端没有输出

在 Linux 和 macOS 上，从终端启动的 `gitcomet` 会在窗口打开后与终端分离，因此之后的日志输出不会显示在终端中，命令也会立即返回。要在重现问题时让 GitComet 保持连接到终端，请运行 `gitcomet --foreground`，或设置 `GITCOMET_FOREGROUND=1`。如果命令以代码 2 退出，说明 GitComet 在窗口打开之前就失败了；错误会打印在终端中。

## Windows 图形问题

当 DirectX 12 在启动时或运行期间失败时，GitComet 会自行切换到 DirectX 11 并继续使用它。要自行选择，请打开 Global Settings → **General** → **Graphics** → **Graphics renderer**，选择 **DirectX 11 — compatibility** 并重新启动。要在更新驱动程序后重新尝试 DirectX 12，请选择 **Automatic** 并重新启动；已保存的 DirectX 11 回退设置不会自动重置。参阅 [Windows 图形渲染器](/installation/windows/#graphics-renderer)。

如果在 Global Settings 打开之前启动就失败，请在 PowerShell 中使用临时的渲染器设置启动 GitComet：

```powershell
$env:GPUI_WINDOWS_RENDERER = "dx11"
gitcomet.exe
```

如果可执行文件不在 `PATH` 中，请使用其完整路径。该临时设置只在这个 shell 会话中有效，不会更改已保存的渲染器偏好设置。

## 仓库维护建议

Global Settings → **Maintenance** 控制 **Recommend repository maintenance**。GitComet 每天检查一次 Git 是否建议进行维护，并提供运行维护的选项；它不会自动开始维护。停用该设置可停止建议，或者在某个仓库的 Git 配置中将 `maintenance.auto` 设为 `false` 以跳过该仓库。此功能需要 Git 2.53 或更高版本。

## 获取、拉取、推送或克隆失败

检查远程仓库的 URL 和身份验证提示。对于 SSH 远程仓库，请确认匹配的公钥已在你的 Git 托管平台上注册，并且你的 SSH 设置可以使用私钥。参阅 [SSH 密钥](/getting-started/ssh-keys/)。

Global Settings → **Security / Privacy** 控制允许的 Git 传输协议。在运行子模组操作之前，GitComet 也可能要求你信任某个仓库。操作被阻止时，请查看提示和涉及的仓库。

如果 Pull 不可用，请查看其工具提示，并检查当前分支在已命名的远程仓库上是否有已获取的上游。仅有同名的远程分支是不够的。参阅[拉取](/getting-started/git-concepts/fetch-pull-and-push/#pull)。

自动获取失败时，打开 **Pull** 下拉菜单可查看原因。自动获取不会显示身份验证提示；请使用 **Fetch all** 完成登录，并恢复已暂停的远程仓库。参阅[自动获取](/getting-started/git-concepts/fetch-pull-and-push/#automatic-fetch)。

Git 命令在 300 秒内没有输出或进度时会超时。仍在进行的传输可以运行更长时间。要更改这一无活动限制，请在启动 GitComet 所用的环境中设置 `GITCOMET_GIT_COMMAND_TIMEOUT_SECS`。打开 **Git activity** 可查看命令、最近的进度和捕获的输出。**Stop** 会取消操作，但不会回滚已经完成的工作。

## WSL 仓库中的更改没有显示

对于通过 WSL 共享（例如 `\\wsl.localhost\` 或 `\\wsl$\`）打开的仓库，Windows 无法发送文件更改通知。GitComet 会在窗口重新获得焦点时检查这些仓库的更改。已更改文件列表会显示一个带斜线的眼睛图标和一个 **Refresh** 按钮，可用于立即检查。

## 选择后台标签页时会重新加载

为了限制内存和打开的文件数量，每个窗口会让当前仓库和最近使用的两个非活动标签页保持就绪。其他标签页会释放已加载的数据，并在你再次选择它们时重新加载；它们的选择、导航和打开的文档会保留。仍有操作（例如拉取、推送或提交）在运行的标签页会保持加载，直到操作完成。

如果系统的文件描述符用尽（“Too many open files”），GitComet 会释放非活动标签页并持续 30 秒，同时重新打开当前标签页。GitComet 在启动时会在系统的硬限制之内，把自己的打开文件数限制向 8192 提高。如果在打开许多大型仓库时该错误仍然出现，请关闭一些标签页，或提高你的会话的硬限制。

## 合并了错误的分支后找不到 Abort merge

合并进行中时，**Abort merge** 会显示在 **MERGING** 旁边。没有冲突就完成的合并（包括快进）没有可中止的内容。右键点击当前分支在合并前指向的提交并选择一种重置模式，或者从该提交创建新分支。重置之前请参阅[中止或撤销合并](/getting-started/undoing-a-merge/)，尤其是在你有本地编辑或已经推送了该合并时。

## 无法保存合并结果

只要结果中仍有未解决的冲突，合并视图就会阻止保存。使用 `Shift+F2` / `Shift+F3` 找到剩余的冲突，选择所需的输入版本或编辑输出，然后保存。在仓库中，**Save & stage** 还会在 Git 中将文件标记为已解决。参阅[交互式冲突解决](/diff-and-merge-tools/#interactive-conflict-resolution)。

## 缺少提交签名徽标

启用 Global Settings → **Git log** → **Verify commit signatures**。关闭验证时，**Executables** 会将 **GPG** 和 **ssh-keygen** 显示为 **Not checked**。请检查对应签名格式的验证程序是否已安装，并且可以访问签名者的公钥。有关验证程序设置、徽标含义以及如何刷新缓存的结果，请参阅[提交签名徽标](/getting-started/git-concepts/history-and-head/#commit-signature-badges)。

## Difftastic 显示逐行差异

当 Difftastic 无法比较某个文件时，查看器会改用逐行引擎并显示原因。原因包括不支持的语言、解析错误、源文件超过 1 MB，以及比较耗时超过五秒。对其他文件仍会保留你选择的 Difftastic。参阅[使用 Difftastic 进行语法感知的差异比较](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic)。

## 自定义主题没有出现

将 `.json` 主题包放入[用户主题目录](/themes/custom-themes/#theme-file-location)，声明 `"schema_version": 2`，并使用不与内置主题冲突的文件名和主题键。Global Settings → **Appearance** 会列出被跳过的文件和主题及其路径和原因。扩充后的内置主题保留了 `github.json`、`nord.json`、`catppuccin.json` 和 `eldritch.json` 等文件名；请重命名有冲突的自定义文件，并为其中的主题使用唯一的键。参阅[主题验证](/themes/custom-themes/#overrides-and-validation-behavior)。

## 报告可重现的问题

在 [GitHub 议题](https://github.com/Auto-Explore/GitComet/issues)中附上你的 GitComet 版本、操作系统、Git 版本、安装方式、确切的错误信息和重现步骤。如果应用意外退出，请使用[崩溃报告和日志文件](/troubleshooting/crash-reports/)。
