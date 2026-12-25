---
title: "键盘快捷键"
reviewedVersion: "0.4.0"
description: "GitComet 中可用键盘快捷键的参考。查找 macOS、Windows 和 Linux 上用于导航、暂存、提交、差异和冲突解决的按键。"
section: Keyboard Shortcuts
sectionTitle: "键盘快捷键"
sectionOrder: 5
order: 1
origin: ai
---

`Cmd` 和 `Option` 是 macOS 的修饰键；Windows 和 Linux 使用 `Ctrl` 和 `Alt`。快捷键取决于焦点所在的位置：文本输入框、终端、文件编辑器和冲突输出保留各自的编辑键。右键菜单和命令面板会显示其中可用操作的快捷键。

在 macOS 上按 `Cmd+/`，或在 Windows 和 Linux 上按 `Ctrl+/`，可打开可搜索的键盘快捷键速查表。状态栏中也有对应的按钮。

## 应用

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 新建窗口 | `Cmd+N`, `Cmd+Shift+N` | `Ctrl+N`, `Ctrl+Shift+N` |
| 全局设置 | `Cmd+,` | `Ctrl+,` |
| 命令面板 | `Cmd+P`, `Cmd+Shift+P` | `Ctrl+P`, `Ctrl+Shift+P` |
| 键盘快捷键速查表 | `Cmd+/` | `Ctrl+/` |
| 在当前视图中搜索 | `Cmd+F` | `Ctrl+F` |
| 打开仓库 | `Cmd+O` | `Ctrl+O` |
| 后退 / 前进 | `Option+Left`, `Option+Right` | `Alt+Left`, `Alt+Right` |
| 打开工作空间 | `Cmd+Shift+R` | `Ctrl+Shift+R` |
| 转到提交、分支、标签或修订版本 | `Cmd+G` | `Ctrl+G` |
| 在浏览器中打开仓库的远程地址 | `Cmd+K` | `Ctrl+K` |
| 打开的和最近关闭的仓库 | `Cmd+Shift+O`, `Option+Cmd+O`, `Cmd+Shift+A` | `Ctrl+Shift+O`, `Ctrl+Shift+A` |
| 在外部代码编辑器中打开活动仓库 | `Cmd+Shift+E` | `Ctrl+Shift+E` |
| 在 GitComet 的 Files 侧边栏中定位已打开的文件 | `Cmd+Shift+L` | `Ctrl+Shift+L` |
| 打开差异中文件的文件历史标签页 | `Ctrl+H` | `Ctrl+H` |
| 关闭活动的仓库标签页；如果没有可关闭的仓库标签页，则关闭窗口 | `Cmd+W` | `Ctrl+W` |
| 关闭活动窗口 | `Cmd+Shift+W` | `Ctrl+Shift+W` |
| 上一个仓库标签页 | `Cmd+PageUp`, `Cmd+{`, `Option+Cmd+Left` | `Ctrl+PageUp`, `Ctrl+Shift+Tab` |
| 下一个仓库标签页 | `Cmd+PageDown`, `Cmd+}`, `Option+Cmd+Right` | `Ctrl+PageDown`, `Ctrl+Tab` |
| 放大界面 | `Cmd++`, `Cmd+=` | `Ctrl++`, `Ctrl+=` |
| 缩小 / 重置界面比例 | `Cmd+-`, `Cmd+0` | `Ctrl+-`, `Ctrl+0` |
| 切换全屏 | `Ctrl+Cmd+F` | `F11` |
| 最小化窗口 | `Cmd+M` | `-` |
| 隐藏 GitComet | `Cmd+H` | `-` |
| 隐藏其他应用 | `Option+Cmd+H` | `-` |
| 退出 | `Cmd+Q` | `Ctrl+Q` |

在 Windows 和 Linux 上，`Ctrl` + 滚动也会更改主窗口的界面比例。在 macOS 上请使用按键；按住 `Cmd` 滚动只会滚动内容。

## 仓库和布局

这些快捷键运行的命令与命令面板相同。当焦点位于终端、右键菜单或对话框中时，它们不起作用。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 重新加载仓库 | `Cmd+R`, `F5` | `Ctrl+R`, `F5` |
| 获取全部 | `Cmd+Shift+F` | `Ctrl+Shift+F` |
| 拉取 | `Cmd+Option+Down` | `-` |
| 推送 | `Cmd+Option+Up` | `-` |
| 提交更改 | `Cmd+Option+Enter` | `Ctrl+Alt+Enter` |
| 暂存所有更改 | `Cmd+Option+S` | `Ctrl+Alt+S` |
| 取消暂存所有更改 | `Cmd+Option+U` | `Ctrl+Alt+U` |
| 创建分支 | `Cmd+Option+N` | `Ctrl+Alt+N` |
| 检出分支 | `Cmd+Option+C` | `Ctrl+Alt+C` |
| Git Flow：下一步操作 | `Cmd+Option+F` | `Shift+Alt+F` |
| 储藏更改 | `Cmd+Shift+S` | `Ctrl+Shift+S` |
| 切换侧边栏 | `Cmd+B` | `Ctrl+B` |
| 切换详细信息面板 | `Cmd+Option+B`, `Cmd+Shift+B` | `Ctrl+Alt+B`, `Ctrl+Shift+B` |
| 切换终端 | `Cmd+J` | `Ctrl+J`, `Ctrl+Shift+J` |
| 在外部终端中打开 | `Cmd+Option+T` | `-` |

在 Windows 上，`AltGr` 会以 `Ctrl+Alt` 的形式传给应用。如果某个组合键在你的键盘布局中会输入字符，例如波兰语布局中的 `AltGr+S`，则会输入该字符，而不是运行快捷键。

## 审阅导航

这些快捷键在历史、已更改文件列表和差异之间移动焦点。请参阅[在文件和更改之间移动](/getting-started/reviewing-changes/#move-through-files-and-changes)。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 下一个 / 上一个窗格 | `F6`, `Shift+F6` | `F6`, `Shift+F6` |
| 从历史列表将焦点移到提交的文件 | `Enter` | `Enter` |
| 从文件列表将焦点移到差异 | `Enter` | `Enter` |
| 从差异返回文件列表 | `Escape` | `Escape` |
| 从文件列表返回历史 | `Escape` | `Escape` |
| 展开 / 折叠文件列表中的文件夹或组 | `Right`、`Left` 或 `Enter` | `Right`、`Left` 或 `Enter` |
| 筛选有焦点的文件列表 | `Cmd+F` | `Ctrl+F` |
| 上一个 / 下一个提交 | `Option+Shift+Up`, `Option+Shift+Down` | `Alt+Shift+Up`, `Alt+Shift+Down` |
| 打开所选提交或文件的菜单 | `Shift+F10` | `Shift+F10` |

移到上一个和下一个提交时，已打开的提交差异会停留在同一文件上。当差异位于[外部窗口](/getting-started/reviewing-changes/#place-the-diff-panel)中时，在已更改的文件上按 `Enter` 会把键盘焦点移到该窗口，按 `Escape` 则返回主窗口。

## 在字段和控件之间移动

按 `Tab` 可依次向前移动到文本框、按钮和其他控件。按 `Shift+Tab` 向后移动。焦点在窗口、对话框或弹出框内循环。`Tab` 在字段之间移动，而不会输入制表符；在[提交框](#commit-composer)中，它会先经过 Summary 和 Description，然后才离开。

在内置终端中，shell 使用 `Tab` 进行补全。在差异文件编辑器、Documents 编辑器和冲突输出编辑器中，如果文本可以编辑，`Tab` 会插入制表符。`Shift+Tab` 移到上一个控件。如果这些编辑器中的文本是只读的，`Tab` 会移到下一个控件。

## 文本输入框

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 标准编辑快捷键 | `Cmd+A`, `Cmd+C`, `Cmd+V`, `Cmd+X`, `Cmd+Z`, `Cmd+Shift+Z` | `Ctrl+A`, `Ctrl+C`, `Ctrl+V`, `Ctrl+X`, `Ctrl+Z`, `Ctrl+Shift+Z` |
| 字符面板 | `Ctrl+Cmd+Space` | `-` |
| 移动或选择 | `Arrows`, `Shift+Arrows` | `Arrows`, `Shift+Arrows` |
| 移到行首/行尾 | `Cmd+Left`, `Cmd+Right`, `Home`, `End` | `Home`, `End` |
| 选择到行首/行尾 | `Cmd+Shift+Left`, `Cmd+Shift+Right`, `Shift+Home`, `Shift+End` | `Shift+Home`, `Shift+End` |
| 移到文档开头/末尾 | `Cmd+Home`, `Cmd+End` | `Ctrl+Home`, `Ctrl+End` |
| 翻页 | `PageUp`, `PageDown`, `Shift+PageUp`, `Shift+PageDown` | `PageUp`, `PageDown`, `Shift+PageUp`, `Shift+PageDown` |
| 按单词移动 | `Option+Left`, `Option+Right` | `Ctrl+Left`, `Ctrl+Right` |
| 按单词选择 | `Option+Shift+Left`, `Option+Shift+Right` | `Ctrl+Shift+Left`, `Ctrl+Shift+Right` |
| 删除左侧/右侧的单词 | `Option+Backspace`, `Option+Delete` | `Ctrl+Backspace`, `Ctrl+Delete` |
| 删除到行首/行尾 | `Cmd+Backspace`, `Cmd+Delete` | `Ctrl+Shift+Backspace`, `Ctrl+Shift+Delete` |
| 兼容别名 | `Ctrl+A`、`Ctrl+C`、`Ctrl+V`、`Ctrl+X` 在文本输入框中也有效；部分使用另一种修饰键的按单词快捷键同样可用 | `-` |

## 提交编写框

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 提交已暂存的更改 | `Cmd+Enter` | `Ctrl+Enter` |
| 提交并推送 | `Cmd+Shift+Enter` | `Ctrl+Shift+Enter` |
| 从 Summary 到 Description | `Tab`、`Enter`，或在最后一行按 `Down` | `Tab`、`Enter`，或在最后一行按 `Down` |
| 从 Description 到 Summary | `Shift+Tab`、在开头按 `Backspace`，或在第一行按 `Up` | `Shift+Tab`、在开头按 `Backspace`，或在第一行按 `Up` |

提交快捷键只有在提交说明输入框有焦点且按钮可用时才起作用。当 **Amend previous commit** 或 **Skip hooks** 开启时，这些快捷键会像按钮所示的那样修补提交或跳过钩子。

## 提交说明编辑器

这些快捷键适用于在 **Commit details** 中编辑已有提交的说明时。其 Summary 和 Description 字段之间的移动方式与提交框相同。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 更新提交 | `Cmd+Enter` | `Ctrl+Enter` |
| 取消编辑 | `Escape` | `Escape` |

只有在 **Update commit** 可用时才会执行更新。对于已在上游上的提交，第一次按键会要求确认。请参阅[编辑提交说明](/getting-started/reviewing-changes/#edit-a-commit-message)。

## 内置终端

这些快捷键适用于内置终端有焦点时。单独的 `Ctrl+C`、`Ctrl+V` 和 `Ctrl+A` 会传给 shell，而不由 GitComet 处理。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 复制终端中的所选内容 | `Cmd+C` | `Ctrl+Shift+C` |
| 粘贴剪贴板文本 | `Cmd+V` | `Ctrl+Shift+V` |
| 选择终端缓冲区的全部内容 | `Cmd+A` | `Ctrl+Shift+A` |
| 滚动终端历史 | `Shift+PageUp`, `Shift+PageDown`, `Shift+Home`, `Shift+End` | `Shift+PageUp`, `Shift+PageDown`, `Shift+Home`, `Shift+End` |
| 隐藏终端 | `Cmd+J` | `Ctrl+Shift+J` |
| 键盘快捷键速查表 | `Cmd+/` | `Ctrl+Shift+/` |

在 Windows 和 Linux 上，当终端有焦点时，单独的 `Ctrl+J` 和 `Ctrl+/` 会传给 shell。

## History

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 上一个 / 下一个提交 | `Up`, `Down` | `Up`, `Down` |
| 上一页 / 下一页 | `PageUp`, `PageDown` | `PageUp`, `PageDown` |
| 第一个 / 最后一个提交 | `Home`, `End` | `Home`, `End` |
| 查找提交 | `Cmd+F` | `Ctrl+F` |
| 下一个匹配项 | `Enter`, `F3` | `Enter`, `F3` |
| 上一个匹配项 | `Shift+Enter`, `F2` | `Shift+Enter`, `F2` |
| 关闭查找栏 | `Escape` | `Escape` |

行导航适用于历史列表有焦点时，并会显示所选提交的详细信息。没有选择任何内容时，`PageUp` / `PageDown` 会选择第一个提交。

历史搜索会在整个历史中匹配摘要、作者以及至少四个十六进制字符的纯文本 SHA 前缀。它支持 Match Case、Whole Word 和 Regex。`Enter` 和 `Shift+Enter` 在查找栏有焦点时起作用。请参阅[查找提交](/getting-started/reviewing-changes/#find-a-commit)。

## 侧边栏

这些快捷键适用于侧边栏的 Branches 列表有焦点时。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 上一个 / 下一个标题、文件夹或项目 | `Up`, `Down` | `Up`, `Down` |
| 第一行 / 最后一行 | `Home`, `End` | `Home`, `End` |
| 折叠分区或文件夹，或显示项目的详细信息 | `Space` | `Space` |
| 展开 / 折叠有焦点的行 | `Right`, `Left` | `Right`, `Left` |
| 在历史中显示该项目的提交 | `Enter` | `Enter` |

## 选择器

这些快捷键适用于选择器的搜索输入框有焦点时。在独立的选择器、命令面板和 Home 搜索中，`Shift+Tab` 和 `Tab` 也会在结果之间移动。在 **Create branch** 和 **Add worktree** 等对话框中，这些键会在字段之间移动。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 上一个 / 下一个结果 | `Up`, `Down` | `Up`, `Down` |
| 第一个 / 最后一个结果 | `Cmd+Home`, `Cmd+End` | `Ctrl+Home`, `Ctrl+End` |
| 上一页 / 下一页 | `PageUp`, `PageDown` | `PageUp`, `PageDown` |
| 打开所选结果 | `Enter` | `Enter` |
| 先关闭右键菜单，再关闭选择器 | `Escape` | `Escape` |

## 文件历史标签页

这些快捷键适用于侧边栏文件历史标签页的筛选输入框有焦点时。选择提交后，会立即在主差异中显示它。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 上一个 / 下一个提交 | `Up`, `Down` | `Up`, `Down` |
| 上一页 / 下一页 | `PageUp`, `PageDown` | `PageUp`, `PageDown` |
| 第一个 / 最后一个提交 | `Cmd+Home`, `Cmd+End` | `Ctrl+Home`, `Ctrl+End` |
| 清除筛选器 | `Escape` | `Escape` |

在差异中按 `Ctrl+H` 可打开该标签页，在 macOS 上也是如此；`Cmd+H` 会隐藏应用。该快捷键不会占用文本输入框的编辑键。请参阅[文件历史](/getting-started/reviewing-changes/#file-history)。

## 文件资源管理器

这些快捷键适用于 Files 侧边栏有焦点时。文本编辑器和终端保留各自的编辑键。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 复制 / 剪切 / 粘贴 | `Cmd+C`, `Cmd+X`, `Cmd+V` | `Ctrl+C`, `Ctrl+X`, `Ctrl+V` |
| 将先前复制的文件移动到此处 | `Option+Cmd+V` | 先剪切，再粘贴 |
| 创建副本 | `Cmd+D` | `Ctrl+D` |
| 选择所有可见项目 | `Cmd+A` | `Ctrl+A` |
| 移动所选位置 | `Up`, `Down`, `Home`, `End` | `Up`, `Down`, `Home`, `End` |
| 扩展选择范围 | `Shift` + 导航键 | `Shift` + 导航键 |
| 移动焦点而不更改选择 | `Cmd` + 导航键 | `Ctrl` + 导航键 |
| 展开文件夹 / 折叠或转到父文件夹 | `Right`, `Left` | `Right`, `Left` |
| 重命名 | `F2` | `F2` |
| 展开或折叠文件夹 | `Enter`, `Space` | `Enter`, `Space` |
| 打开有焦点的文件 | `Enter` | `Enter` |
| 撤销 / 重做文件操作 | `Cmd+Z`, `Cmd+Shift+Z` | `Ctrl+Z`、`Ctrl+Shift+Z` 或 `Ctrl+Y` |
| 移到废纸篓 / 永久删除 | `Delete`, `Shift+Delete` | `Delete`, `Shift+Delete` |
| 取消行内输入、待处理的剪切或传输 | `Escape` | `Escape` |

永久删除无法撤销。请参阅[管理文件和文档](/getting-started/reviewing-changes/#manage-files-and-documents)。

## 差异 / 冲突

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 搜索差异 | `Cmd+F` | `Ctrl+F` |
| 在差异搜索中插入换行符 | `Shift+Enter` | `Shift+Enter` |
| 上一个 / 下一个搜索匹配项 | `F2`, `F3` | `F2`, `F3` |
| 关闭搜索、返回文件列表，或关闭当前差异 | `Escape` | `Escape` |
| 上一个 / 下一个工作副本文件 | `F1`, `F4` | `F1`, `F4` |
| 差异来源列表中的上一个 / 下一个文件 | `Option+Up`, `Option+Down` | `Alt+Up`, `Alt+Down` |
| 上一个 / 下一个更改块 | `Up`, `Down` | `Up`, `Down` |
| 将差异滚动一页 | `PageUp`, `PageDown` | `PageUp`, `PageDown` |
| 文件中的第一个 / 最后一个更改块 | `Home`, `End` | `Home`, `End` |
| 上一处更改 | `F2`, `Shift+F7` | `F2`, `Shift+F7` |
| 下一处更改 | `F3`, `F7` | `F3`, `F7` |
| 内联差异 | `Option+I` | `Alt+I` |
| 拆分差异 | `Option+S` | `Alt+S` |
| 切换是否显示空白字符 | `Option+W` | `Alt+W` |
| 进入或离开文件编辑器 | `Option+E` | `Alt+E` |
| 在文件编辑器打开时保存 | `Cmd+S` | `Ctrl+S` |
| 暂存当前文件（未暂存的差异） | `Cmd+S` | `Ctrl+S` |
| 取消暂存当前文件（已暂存的差异） | `Cmd+U` | `Ctrl+U` |
| 确认后丢弃当前文件（未暂存的差异） | `Cmd+U` | `Ctrl+U` |
| 对所选文件取消暂存（已暂存列表），或在确认后丢弃（未暂存列表） | `Delete`, `Backspace` | `Delete` |
| 暂存/取消暂存当前工作区文件并前进 | `Space` | `Space` |
| 暂存所选的行或框出的更改块 | `S` | `S` |
| 对所选的行或框出的更改块取消暂存（已暂存的差异）或丢弃（未暂存的差异） | `U` | `U` |
| 复制文件的相对路径（工作区差异） | `Cmd+Shift+C` | `Ctrl+Shift+C` |
| 在外部代码编辑器中打开文件 | `Cmd+E` | `Ctrl+E` |
| 切换 blame | `Option+B` | `Alt+B` |
| 全选 / 复制所选的差异文本 | `Cmd+A`, `Cmd+C` | `Ctrl+A`, `Ctrl+C` |
| 三方冲突的选择 | `A` 基础版本、`B` 我方、`C` 对方、`D` 两者 | `A` 基础版本、`B` 我方、`C` 对方、`D` 两者 |
| 两方冲突的选择 | `A` 本地、`B` 远程、`C` 两者 | `A` 本地、`B` 远程、`C` 两者 |
| 为当前冲突选择第一、第二或第三个来源 | `Cmd+1`, `Cmd+2`, `Cmd+3` | `Ctrl+1`, `Ctrl+2`, `Ctrl+3` |
| 为所有冲突选择第一、第二或第三个来源 | `Cmd+Shift+1`, `Cmd+Shift+2`, `Cmd+Shift+3` | `Ctrl+Shift+1`, `Ctrl+Shift+2`, `Ctrl+Shift+3` |
| 将当前冲突重新设为未解决 | `U` | `U` |
| 上一个 / 下一个未解决的冲突 | `Shift+F2`, `Shift+F3` | `Shift+F2`, `Shift+F3` |
| 第一处 / 最后一处差别（冲突解决器） | `Cmd+Home`, `Cmd+End` | `Ctrl+Home`, `Ctrl+End` |
| 手动对齐所选的行（冲突解决器） | `Cmd+Y` | `Ctrl+Y` |
| 清除所有手动对齐 | `Cmd+Shift+Y` | `Ctrl+Shift+Y` |

搜索支持 Match Case、Whole Word 和 Regex。搜索打开时，`F2` / `F3` 会在匹配项之间移动，而不是在更改之间移动。在渲染后的 Markdown 预览中，搜索涵盖渲染后的文本，并会展开包含当前匹配项的折叠部分。

在有焦点的差异中，`Up` / `Down` 每次框出一个更改块，越过第一个或最后一个更改块后会继续进入上一个或下一个文件。`Option+Up` / `Alt+Up` 和 `Option+Down` / `Alt+Down` 会直接跳到相邻的文件。在提交、比较、工作区和状态列表中，`Up` / `Down`、`PageUp` / `PageDown` 和 `Home` / `End` 会选择文件，并停在第一个或最后一个文件上。

`S` 和 `U` 作用于所选的行；没有选择时，则作用于框出的更改块。在未暂存的差异中，`U` 会直接从工作区丢弃这些行，不会询问。在 Global Settings 中配置编辑器后，即可使用外部编辑器快捷键。

数字快捷键按照解决器的列选择：三方合并时为基础版本、我方和对方；两方合并时为本地、远程和两者。解决结果编辑器有焦点时，它们同样有效。

文件编辑器打开时，无论焦点在哪里，`Cmd+S` / `Ctrl+S` 都会保存；在编辑器之外，该快捷键会暂存当前文件。在编辑器或搜索框中输入时，单个的冲突选择字母不会选择来源。解决结果编辑器有焦点时，`Shift+F2` / `Shift+F3` 仍会在未解决的冲突之间移动。在该编辑器中，第一处/最后一处差别的快捷键仍然用于移动光标。

内联/拆分切换和 `Space` 暂存适用于原始文件差异。要使用原始差异控件，请从渲染预览返回源码模式。

在有焦点的已暂存或未暂存文件列表中，`Space` 也会作用于其中选中的单个文件，并前进到下一个文件。焦点仍留在列表中，因此再按一次 `Space` 会作用于下一个文件。`Up` / `Down`、`PageUp` / `PageDown` 和 `Home` / `End` 会逐个经过列表中的文件，并在差异中逐一打开。在这些列表中，`Cmd+A` / `Ctrl+A` 选择所有文件，`Cmd+S` / `Ctrl+S` 暂存所选文件，`Cmd+U` / `Ctrl+U` 则在已暂存列表中取消暂存所选文件，或在未暂存列表中经确认后丢弃它们。

## 图片和图表预览

这些快捷键适用于图片有焦点时，包括图片差异和图片冲突预览。

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 放大 / 缩小 | `+`, `-` | `+`, `-` |
| 适应窗口 | `0` 或双击 | `0` 或双击 |
| 实际大小 (100%) | `1` | `1` |
| 围绕指针缩放 | `Cmd` + 滚动 | `Ctrl` + 滚动 |
| 平移 | 拖动或滚动 | 拖动或滚动 |
| 将焦点移到 Swipe 分隔线或 Transparency 滑块 | `Tab` | `Tab` |
| 移动分隔线或滑块 | `Left`, `Right` | `Left`, `Right` |
| 将分隔线或滑块移到任一端 | `Home`, `End` | `Home`, `End` |

在 Mermaid 图表上，`Cmd` + 滚动 / `Ctrl` + 滚动会缩放图表，双击则使其回到 100%。在 Windows 和 Linux 的其他位置，`Ctrl` + 滚动会更改界面比例；在 macOS 上，`Cmd` + 滚动不会。请参阅[预览图片和 Markdown](/getting-started/reviewing-changes/#preview-images-and-markdown)。

## 右键菜单

| 操作 | 所有平台 |
| --- | --- |
| 移动所选位置 | `Up`, `Down`, `Tab`, `Shift+Tab` |
| 第一个 / 最后一个可用项目 | `Home`, `End` |
| 打开子菜单 | `Right`, `Enter`, `Space` |
| 返回上级菜单 | `Left`, `Escape` |
| 执行所选项目或第一个可用项目 | `Enter`, `Space` |
| 关闭菜单 | `Escape` |
| 执行带标签的条目 | 条目旁边显示的单字母快捷键 |

在历史菜单中，`Right` 还会展开分支组或标签组，`Left` 会将其折叠。提交菜单接受 `B` 和 `I`，分别用于普通变基和交互式变基，还接受 `M` 和 `N`，分别用于默认合并和不快进的合并，无需打开其子菜单。

## 独立差异窗口

| 操作 | Mac | Windows/Linux |
| --- | --- | --- |
| 关闭 | `Cmd+W`, `Ctrl+W`, `Escape`, `Q` | `Ctrl+W`, `Escape`, `Q` |
| 上一处更改 | `F2`, `Shift+F7` | `F2`, `Shift+F7` |
| 下一处更改 | `F3`, `F7` | `F3`, `F7` |
