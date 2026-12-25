---
title: "差异与合并工具"
description: "将 GitComet 作为独立的 Git difftool 或 mergetool 使用，可以无界面运行，也可以使用图形界面。设置 Git 集成、比较文件，并以交互方式解决冲突。"
section: Diff and Merge Tools
sectionTitle: "差异与合并工具"
sectionOrder: 4
order: 1
origin: ai
---

## 用作 Git difftool / mergetool

GitComet 可以作为独立的差异与合并工具，由 `git difftool` 和 `git mergetool` 调用。

它同时支持用于命令行工作流的**无界面**模式和打开交互式窗口的**图形界面**模式。你也可以直接在仓库浏览器中解决冲突。

## 交互式冲突解决

1. 在仓库中选择有冲突的文件，或在完成下面的设置后运行 `git mergetool --gui`。
2. 审阅已对齐的输入和可编辑的输出。在三方视图中，**Base** 是共同祖先，**Ours** 是本地输入，**Theirs** 是传入的输入。变基期间请仔细查看窗格标签：Git 的 ours/theirs 角色取决于变基操作。
3. 文件打开时，GitComet 会自动解决相同的编辑和其他高可信度的情况。状态摘要会报告总数、自动解决和未解决的冲突块数量。
4. 使用 `Shift+F2` 和 `Shift+F3` 逐个查看未解决的冲突。选择其中一个输入、两者都保留，或编辑结果。**Both** 会先放我方内容，再放对方内容，因此请检查合并后的顺序。
5. 在仓库浏览器中，选择 **Save & stage** 可写入已解决的文件，并在 Git 中将其标记为已解决。**Save** 只写入结果而不暂存。独立的 mergetool 使用 **Save & close** 写入合并结果并结束。
6. 解决所有有冲突的文件后，继续被中断的合并、变基或拣选。

只要输出中仍有未解决的冲突，保存操作就保持禁用。键盘上的选择取决于视图：

| 视图 | 选择键 | 数字快捷键 |
| --- | --- | --- |
| 三方 | `A` Base、`B` Ours、`C` Theirs、`D` Both | `Cmd+1` / `Ctrl+1` Base、`Cmd+2` / `Ctrl+2` Ours、`Cmd+3` / `Ctrl+3` Theirs |
| 两方 | `A` Local、`B` Remote、`C` Both | `Cmd+1` / `Ctrl+1` Local、`Cmd+2` / `Ctrl+2` Remote、`Cmd+3` / `Ctrl+3` Both |

数字快捷键与 KDiff3 一致，在编辑结果时同样有效。加上 `Shift`，例如 `Cmd+Shift+2` / `Ctrl+Shift+2`，可将该输入应用于文件中的所有冲突。`U` 会将当前冲突重新设为未解决。大段移动需要手动对齐时，请选择对应的源码行，然后按 `Cmd+Y` / `Ctrl+Y`。使用 `Cmd+Shift+Y` / `Ctrl+Shift+Y` 清除手动对齐。有关导航和焦点规则，请参阅[键盘快捷键](/keyboard-shortcuts/)。

解决器旁边的窄列是标记地图：它显示冲突和更改在整个文件中的位置，点击即可跳转。

要在其他合并工具中解决文件，请右键点击有冲突的文件，然后选择 **Open in external merge tool**。有关 GitComet 如何选择工具，请参阅[在其他工具中打开差异](/getting-started/reviewing-changes/#open-a-diff-in-another-tool)。

要在仓库浏览器中放弃合并，请选择仓库操作栏中 **MERGING** 旁边的 **Abort merge** 并确认。这会丢弃该合并的冲突解决工作。有关取消正在进行的合并或撤回已完成的合并，请参阅[中止或撤销合并](/getting-started/undoing-a-merge/)。

## 设置 / 卸载

将 GitComet 与 Git 集成的推荐方式，是让 GitComet 替你配置工具条目。

使用已安装的 `gitcomet` 命令；如果你是手动安装的 AppImage、便携式压缩包或 macOS 磁盘映像，请使用可执行文件的完整路径。

```bash
# Configure Git globally to use GitComet for both difftool and mergetool
gitcomet setup

# Remove GitComet integration safely
gitcomet uninstall
```

使用 `--local` 只针对当前仓库，而不更改全局 Git 配置。

使用 `--dry-run` 可在应用更改之前打印命令。

`setup` 会用 `guiDefault=auto` 注册无界面和图形界面两种版本，因此有显示器时 Git 会选择图形界面，否则回退到无界面。

`setup` 和 `uninstall` 设计为可以重复运行而结果不变。

`uninstall` 移除的是 Git 集成，而不是应用。设置时会在必要时备份共用的 Git 设置；卸载时，只有这些设置仍为安装程序写入的值才会恢复备份，你之后更改过的设置会保留。

设置完成后，在仓库中运行这些命令：

```bash
# Review unstaged changes in a window
git difftool --gui

# Review staged changes in a window
git difftool --gui --cached

# Resolve files left conflicted by a merge, rebase, or cherry-pick
git mergetool --gui
```

## Difftool 模式

当需要 GitComet 比较文件的两个版本时，使用 difftool 模式。

```bash
gitcomet difftool --local <path> --remote <path> [--path <display_name>] [--label-left <label>] [--label-right <label>]
```

当 Git 将 GitComet 作为 difftool 调用时，GitComet 还可以从环境变量中读取 `LOCAL` 和 `REMOTE` 作为后备。

不带 `--gui` 直接调用 difftool 时，会将差异打印到标准输出。要在窗口中比较任意文件：

```bash
gitcomet difftool --gui --local before.txt --remote after.txt
```

该窗口支持两种差异引擎：使用差异工具栏中的齿轮菜单可切换到 [Difftastic](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic)。目录、二进制文件和非 UTF-8 文件、符号链接以及过大的文件仍使用补丁视图。

## Mergetool 模式

当需要 GitComet 帮助解决合并冲突并写入合并后的输出文件时，使用 mergetool 模式。

```bash
gitcomet mergetool --local <path> --remote <path> --merged <path> [--base <path>] [--label-local <label>] [--label-remote <label>] [--label-base <label>]
```

由 Git 调用时，GitComet 还会从环境变量中读取 `LOCAL`、`REMOTE`、`MERGED` 和 `BASE`。

对于双方都新增同一文件的冲突 (add/add)，`--base` 是可选的。

加上 `--gui` 会打开交互式合并窗口，而不是在命令行中解决。如果窗口无法写入合并后的文件，它会保持打开，并提供 **Retry** 和 **Save As…**。输出文件不能是符号链接。

### 合并选项

| 选项 | 作用 |
| --- | --- |
| `--conflict-style <STYLE>` | `merge`（默认）、`diff3` 或 `zdiff3` |
| `--diff-algorithm <ALGORITHM>` | `myers`（默认）或 `histogram` |
| `--marker-size <N>` | 冲突标记的宽度。必须大于 0。默认为 `7` |

明确指定的参数优先。没有这些参数时，GitComet 会先从 Git 配置中读取 `merge.conflictstyle` 和 `diff.algorithm`，然后才使用上面的默认值。

## 自动解决

`gitcomet mergetool --auto` 会尝试在不打开窗口的情况下解决所有冲突。在最初的三方合并之后，它会运行一组启发式检查：

- **两边相同的检测**：双方做了同样的更改，因此任一边都正确
- **单边更改的检测**：一边仍与基础版本一致，另一边有变化
- **仅空白差异的规范化**：两边只有空白字符不同
- **拆分为子块**：将较大的冲突块拆成按行划分的小块，这些小块通常可以各自顺利合并

如果所有冲突都已解决，GitComet 会写入没有冲突的输出并**以 0 退出**。如果仍有冲突，它会写入冲突标记并**以 1 退出**，这正是 `git mergetool` 所预期的约定。因此该参数可用于脚本和 CI，因为在那里退出状态就是全部答案。

请与 `--conflict-style diff3` 或 `zdiff3` 一起使用。启发式检查会将每一边与共同祖先进行比较，因此如果文件中没有基础内容，可供它们使用的信息就少得多。

`--auto-merge` 可作为与 Meld 兼容的别名使用。

交互式窗口会在文件打开时应用高可信度的规则，并把仅有空白差异的部分留给你决定。命令行的 `--auto` 模式还会启用空白规范化，这可能会隐藏有意义的缩进更改。提交之前请审阅它的输出，对缩进敏感的语言尤其如此。

### 退出状态

| 代码 | 含义 |
| --- | --- |
| `0` | 操作已成功完成；对于合并，已写入解决后的输出。 |
| `1` | 仍有合并冲突，或者交互式合并在没有完成结果的情况下被取消。 |
| `2` | 参数、输入/输出或内部错误导致操作无法完成。 |

## 兼容性

GitComet 支持 KDiff3 和 Meld 风格的调用形式，包括：

- `--L1`、`--L2` 和 `--L3`
- `-o`、`--output` 和 `--out`
- `--base`
- 位置参数

因此，GitComet 适合在现有的 difftool 和 mergetool 设置中直接替换原有工具。

## 另请参阅

- [GitComet 合并工具](https://gitcomet.dev/merge-tool/)：辅助冲突解决的工作方式，以及三方视图提供的功能。
- [GitComet 与 KDiff3 对比](https://gitcomet.dev/compare/kdiff3/)：参数级别的兼容性，以及哪些内容可以沿用。
