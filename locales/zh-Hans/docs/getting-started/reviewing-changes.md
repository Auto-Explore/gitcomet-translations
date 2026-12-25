---
title: "审阅更改"
reviewedVersion: "0.4.0"
description: "在 GitComet 中审阅差异、暂存单独的行和补丁块、比较修订版本、编辑文件，并用 blame 追踪更改。"
section: Getting Started
sectionTitle: "快速上手"
sectionOrder: 3
order: 2
origin: ai
---

选择已更改的文件即可打开它的差异。未暂存的差异比较工作区与暂存区；已暂存的差异比较暂存区与当前提交。

## 查找提交

当历史列表处于活动状态时，按 `Cmd+F` 或 `Ctrl+F`。搜索会在整个历史中匹配提交摘要或作者，包括尚未加载的行。至少包含四个十六进制字符的纯文本查询还会匹配提交 SHA 的开头。使用 **Match Case**、**Whole Word** 或 **Regex** 可以细化搜索；只有在 Regex 关闭时才会匹配 SHA 前缀。

在查找栏中使用 `Enter` / `Shift+Enter`，或使用 `F3` / `F2`，在匹配项之间移动。按 `Escape` 关闭查找栏。要直接跳转到已知的 SHA、分支、标签或 `HEAD~3` 之类的修订版本，请使用 `Cmd+G` 或 `Ctrl+G`。

在 macOS 上按 `Option+Shift+Up` / `Option+Shift+Down`，或在 Windows 和 Linux 上按 `Alt+Shift+Up` / `Alt+Shift+Down`，可选择上一个或下一个提交。**Commit details** 标题中的 ↑ 和 ↓ 按钮作用相同。已打开的提交差异会跟随所选内容，并显示另一个提交中的同一文件。

## 排列已更改的文件

布局按钮会在 **Flat list**、**Tree** 和 **Groups** 之间循环切换；右键点击它可以直接选择。Groups 会按更改类型把文件归入可折叠的标题下。**Sort** 菜单包含 **Edits: Repeated first**，它会把删除行和添加行相同的文件排在一起。未跟踪的文件没有逐行差异，因此不能使用该排序方式。

Global Settings → **Change tracking** 可设置已更改文件的默认布局和排序方式。更改默认值会取代在各个列表中所做的选择。

## 阅读和搜索差异

使用 `Option+I` / `Alt+I` 查看内联差异，或使用 `Option+S` / `Alt+S` 查看并排差异。Global Settings → **Diff** 控制默认的差异引擎、布局、空白字符和字母大小写的比较、可见空白字符、自动换行、行号、注释样式以及滚动同步。差异工具栏中的齿轮菜单可为当前打开的差异更改同样的选项。

按 `Cmd+F` 或 `Ctrl+F` 进行搜索。搜索框支持 **Match Case**、**Whole Word** 和 **Regex**，按 `Shift+Enter` 可插入换行符，进行多行搜索。搜索打开时，`F2` 和 `F3` 在匹配项之间移动；否则在更改之间移动。

`Option+W` / `Alt+W` 切换是否显示空白字符；这与比较内容时忽略空白是两回事。

**Ignore case** 默认关闭，开启后会把仅字母大小写不同的行显示为未更改。如果折叠的补丁块中没有其他更改，会显示 **Only letter case differs.**，并提供 **Show changes**。显示 Difftastic 结果时不能使用该选项，它也与搜索中的 **Match Case** 无关。

**Render comments as italic** 默认关闭，开启后，在 GitComet 高亮显示代码的所有地方，代码注释都会以斜体显示。

标记地图是差异旁边的窄列。它显示整个文件中更改所在的位置，并框出你正在查看的部分；点击即可跳转。在齿轮菜单中取消 **Show marker map** 可将其关闭。

点击差异工具栏中的文件路径可执行文件操作，点击旁边的复制图标可复制绝对路径。

### 滚动浏览所有文件

差异工具栏中的 **∞** 按钮可在一次显示一个文件和 **Scroll through all files** 之间切换；后者在一个滚动视图中显示所选提交、比较或更改列表的每个文件。GitComet 会记住你的选择。每个文件都有自己的上下文和布局控件；在差异工具栏中选择 **Full** 或 **Collapsed**，或 **Inline** 或 **Split**，则会应用于每个文件。

### 放置差异面板

默认情况下，差异会取代历史的位置。要让两者都可见，请打开差异工具栏中的齿轮菜单，然后选择 **Panel position**：

- **Full screen** 用差异取代历史。
- **Split above**、**Split below**、**Split left** 和 **Split right** 把差异放在历史旁边。
- **Left edge** 和 **Right edge** 把它放在侧边栏或详细信息面板的外侧。
- **External window** 在单独的窗口中打开差异，例如在第二个显示器上。

拖动分隔条可调整面板大小。每个工作空间都会记住它的位置和大小。关闭外部窗口会关闭差异。该窗口打开时，在已更改的文件上按 `Enter` 会把键盘焦点移到差异，按 `Escape` 则返回主窗口。

## 在文件和更改之间移动

当焦点位于差异中时，方向键会在打开的文件的更改之间移动：

| 按键 | 在有焦点的差异中 |
| --- | --- |
| `Up` / `Down` | 框出上一个或下一个更改块。越过第一个或最后一个更改块后，会打开上一个或下一个文件。 |
| `PageUp` / `PageDown` | 将差异滚动一页。 |
| `Home` / `End` | 框出文件中的第一个或最后一个更改块。 |
| `Option+Up` / `Option+Down`（在 Windows 和 Linux 上为 `Alt+Up` / `Alt+Down`） | 打开差异来源列表（例如提交、比较或状态列表）中的上一个或下一个文件。 |
| `F1` / `F4` | 打开上一个或下一个工作副本文件。 |
| `Escape` | 将焦点返回到文件列表。它会先关闭搜索或离开文件编辑器。 |

当焦点位于文件列表中时，`Up` / `Down`、`PageUp` / `PageDown` 和 `Home` / `End` 会选择文件，并在差异中逐一打开，到第一个或最后一个文件为止。`Enter` 将焦点移入差异，或展开和折叠文件夹或组；`Left` 和 `Right` 也可以折叠和展开它们。`Cmd+F` 或 `Ctrl+F` 筛选有焦点的列表，`Shift+F10` 打开所选文件的菜单。`Escape` 返回历史图。

在历史列表中，`Enter` 将焦点移到所选提交的文件。`F6` 和 `Shift+F6` 在侧边栏、主窗格（历史或差异）和可见的文件列表之间向前和向后移动焦点。冲突解决器有自己的导航方式；请参阅[键盘快捷键](/keyboard-shortcuts/#diff-conflict)。

新增和删除的文件会在一侧显示整个现有文件，包括图片预览。这类更改不会出现空白的对侧窗格。

## 使用 Difftastic 进行语法感知的差异比较

GitComet 有两种差异引擎。默认的 **Line by line** 比较更改的行和单词。**Difftastic** 会解析两个版本，只高亮显示更改的标记，因此重新格式化或重新换行的代码产生的干扰更少。在 Global Settings → **Diff** → **Diff engine** 中选择默认引擎。要切换单个差异查看器，请打开其工具栏中的齿轮菜单，然后选择 **Use default**、**Line by line** 或 **Difftastic**；该选择会保持到查看器关闭为止。

Difftastic 可用于拆分布局和内联布局，未更改的区域可以折叠或完整显示。当两个版本仅格式不同时，折叠视图会报告 **No syntactic changes; text differs**，并提供 **Show full text** 和 **Show line changes**。显示 Difftastic 结果时，不能忽略空白；你保存的空白设置会保留。

如果 Difftastic 无法比较某个文件，例如语言不受支持、解析出错、源文件超过 1 MB 或比较耗时超过五秒，查看器会显示逐行差异和原因。图片、二进制和冲突视图不受影响。

部分暂存仍然可用：选择整行，或使用更改块边栏中的操作来暂存、取消暂存或丢弃。不支持标记级别的选择。有关详细信息，请参阅 [Difftastic 指南](https://github.com/Auto-Explore/GitComet/blob/main/docs/difftastic.md)。

## 只暂存属于该提交的内容

GitComet 支持在三个层级上暂存和取消暂存：

| 范围 | 使用方法 |
| --- | --- |
| 整个文件 | 使用文件的暂存或取消暂存操作，或在未暂存的差异中按 `Cmd+S` / `Ctrl+S`，在已暂存的差异中按 `Cmd+U` / `Ctrl+U`。在原始的工作区差异中，`Space` 还会前进到相邻的文件。 |
| 补丁块 | 使用差异边栏中更改块的操作，或用 `Up` / `Down` 框出该块，然后按 `S` 暂存它。 |
| 单独的行 | 使用边栏中的行暂存控件，或选择行后按 `S`。在已暂存的差异中，`U` 取消暂存所选内容；在未暂存的差异中，`U` 丢弃所选内容。 |

部分暂存之后，请审阅已暂存的差异。同一个文件可能同时出现在已暂存和未暂存列表中，因为该文件中选入下一次提交的只是部分更改。

丢弃补丁块会移除工作区中的那些编辑。取消暂存会把编辑保留在磁盘上，并将它们从下一次提交中移除。暂存仍含有冲突标记的内容之前，GitComet 会要求确认。在未暂存的差异或列表中，`Cmd+U` / `Ctrl+U` 会在确认后丢弃整个文件。在有焦点的文件列表中，`Delete` 的作用与 `Cmd+U` / `Ctrl+U` 相同：在已暂存列表中取消暂存所选文件，在未暂存列表中询问是否丢弃它们。在 macOS 上，也可以使用 `Backspace`。

要从磁盘中删除已更改的文件，请右键点击它并选择 **Delete file**，然后选择 **Move to Trash**。该文件已暂存的内容会保持已暂存状态。

当暂存、取消暂存或丢弃使打开的文件在其列表中不再有更改时，差异会打开该列表中的下一个文件；如果已到末尾，则打开上一个文件。要改为停留在该文件上，请关闭 Global Settings → **Change tracking** → **Automatically open the next file when the current one has no changes left**。关闭该设置后，丢弃整个文件会关闭其差异。无论如何设置，`Space` 和 Stage/Unstage 按钮都会移到下一个文件。

## 在其他工具中打开差异

右键点击已提交、已暂存、未暂存或正在比较的文件，然后选择 **View diff in external tool**。GitComet 会把两个版本的临时副本交给该工具，并保持你的本地仓库不变。有冲突的文件在 **Resolve conflicts** 旁边提供 **Open in external merge tool**。

GitComet 使用你的 Git 配置中的工具：差异使用 `diff.guitool`，其次是 `diff.tool`；合并使用 `merge.tool` 或 `merge.guitool`。要使用其他工具，请在 Global Settings → **Diff** → **External diff command** 中输入命令，例如 `meld $1 $2`，或在 **External merge command** 中输入命令，例如 `kdiff3 $1 $2 $3 -o $4`。

## 加密文件和经过过滤的文件

对于 Git 以其他形式存储的文件，例如用 git-crypt 或 transcrypt 加密的文件，如果其差异驱动程序有 `textconv` 命令，就会像 `git diff` 一样显示可读的差异。这些文件只能整个暂存、取消暂存和丢弃，并且不能使用 **Blame**。在锁定的 git-crypt 仓库中，这些文件显示为二进制文件。请参阅[过滤文件指南](https://github.com/Auto-Explore/GitComet/blob/main/docs/filtered-files.md)。

## 审阅大文件

Git LFS 和 git-annex 文件在已更改文件列表和提交详细信息中带有状态标签。它们的差异卡片显示对象信息，以及实际内容在本地是否可用。安装 `git-lfs` 或 `git-annex` 即可启用它们的命令；Global Settings → **Executables** 显示 GitComet 是否能找到它们。

对于 LFS 文件，差异卡片中的 **Download content** 会获取所显示的修订版本，而不更改工作文件。已更改文件那一行的下载操作会下载并检出该文件。LFS 文件只能整个暂存和取消暂存；由于 Git 存储的是指向完整内容的指针，因此不能使用行和补丁块操作。[LFS 指南](https://github.com/Auto-Explore/GitComet/blob/main/docs/git-lfs.md)介绍了跟踪、锁定和传输。

对于 annex 管理的文件，使用 **Get content** 取得内容，使用 **Where is it?** 查看记录的位置。git-annex 侧边栏和文件菜单提供复制、移动、丢弃和 special remote 操作。有关副本数量保护、调整后的分支和同步设置，请参阅 [git-annex 指南](https://github.com/Auto-Explore/GitComet/blob/main/docs/git-annex.md)。

## 比较提交、分支和标签

1. 右键点击第一个提交、分支或标签，打开 **Compare**，然后选择 **Mark … for comparison**。
2. 右键点击第二项，打开 **Compare**，然后选择 **Compare with …**。
3. 选择已更改的文件以查看其差异。

完成后，在同一菜单中选择 **Clear comparison mark**。要把修订版本与当前文件进行比较，请在该处选择 **Compare with working tree**。工作区文件发生变化时，该比较会刷新。

要把所选的文件更改带到当前分支上，请在提交或符合条件的比较中选择文件，右键点击并选择 **Apply change** 或 **Apply changes**。确认时会询问是否立即提交：**Yes** 会应用并提交；**No** 只应用而不创建提交，让你可以先检查结果。这会应用所选的更改，而不是用整个历史快照替换每个文件。

## 编辑提交说明

选择一个提交，然后点击 **Commit details** 中提交说明旁边的铅笔图标。编辑 **Summary** 和 **Description**，它们的用法与[提交框](/getting-started/#write-the-commit-message)中相同，然后选择 **Update commit**，或按 `Cmd+Enter` / `Ctrl+Enter`。**Cancel** 或 `Escape` 会丢弃对说明的编辑。

无法编辑时，铅笔图标的提示会说明原因。较早的提交必须位于当前分支已加载的线性历史中，并且之后没有合并阻碍改写；请先提交或储藏已跟踪的更改。合并提交和根提交只有在它们是 HEAD 时才能编辑。

更新说明会改写该提交，也可能改写其后代提交。当 GitComet 发现该提交已在配置的上游上时，会在更新前要求确认。请就已发布历史的更改与协作者协调；推送改写后的分支可能需要带租约的强制推送。如果还需要重新排序、压缩或丢弃提交，请使用[交互式变基编辑器](/getting-started/git-concepts/rebase/)。

## 编辑工作区文件

按 `Option+E` / `Alt+E` 进入或离开内置编辑器，或右键点击文本差异并选择 **Edit file**。文件路径旁边的圆点表示有未保存的编辑。编辑器提供语法高亮；编辑器打开时，无论焦点在哪里，`Cmd+S` / `Ctrl+S` 都会保存。你可以在 Global Settings → **File editing** 中启用 **Auto-save edits**。

保存会更改磁盘上的文件。请在提交之前单独审阅并暂存这些编辑。在编辑器之外，同一快捷键会暂存当前文件。

使用 `Cmd+Shift+E` / `Ctrl+Shift+E` 可在你配置的外部代码编辑器中打开当前仓库。`Cmd+Shift+L` / `Ctrl+Shift+L` 会在 GitComet 的 **Files** 侧边栏中定位已打开的文件。

## 管理文件和文档

**Files** 侧边栏支持 New File、New Folder、Cut、Copy、Paste、Duplicate、Rename、Trash 和永久删除。文件操作会更改工作区，但不会暂存更改。当焦点位于资源管理器中时，使用 `F2` 重命名，使用 `Cmd+Z` / `Ctrl+Z` 撤销支持的文件操作。永久删除需要确认且无法撤销；文件操作的撤销历史在应用重启后不会保留。

底部栏的 **Documents** 按钮会打开最近使用和未保存文件的选择器，其中有 **Open File** 和 **Save All** 操作。你可以打开和编辑仓库之外的文档。属于某个仓库的文件会转到该仓库的标签页。有关剪贴板、拖放和恢复行为，请参阅[文件管理指南](https://github.com/Auto-Explore/GitComet/blob/main/docs/file-management.md)。

在 Documents 中输入绝对路径或以 `~/` 开头的路径，即可直接打开文件。选择器会在窗口和会话之间记住最多 50 个最近使用的路径；移除最近使用的条目不会删除文件。切换标签页或关闭查看器时，未保存的缓冲区仍然可用，但请在退出应用之前保存它们。

Files 侧边栏默认显示隐藏文件、隐藏被忽略的文件，并排除 `.git`。通过其可见性控件可以更改显示的内容。在资源管理器中拖动文件默认是移动；在 macOS 上按住 `Option`，或在 Windows/Linux 上按住 `Ctrl`，则为复制。从其他应用拖入文件默认是复制；按住 `Shift` 则为移动。名称冲突时，GitComet 会提供两者都保留、替换或跳过等选择。

## 预览图片和 Markdown

GitComet 会渲染图片、SVG、Markdown 和 Mermaid 图表，既适用于单个文件，也适用于差异。要使用原始差异导航和暂存控件，请返回源码模式。

### 图片

图片文件、图片差异和图片冲突预览支持缩放和平移。底部栏提供 **Fit**、**Actual size**、从 1% 到 6400% 的缩放级别，以及采样菜单。拖动或滚动可平移，按住 `Cmd` 或 `Ctrl` 并滚动可围绕指针缩放，双击可适应窗口。在 100% 时，无论界面缩放比例如何，一个图片像素都对应屏幕上的一个物理像素。

**Auto** 采样模式在 300% 以下平滑图片，从 300% 起显示清晰的像素；**Smooth** 和 **Pixels** 在所有缩放级别下使用同一种方式。该选择适用于所有窗口，重启后仍会保留。SVG 始终以矢量方式渲染，没有采样菜单。

当两个修订版本都有图片时，底部栏会提供三种比较视图：

| 视图 | 显示内容 |
| --- | --- |
| **Side by side** | 新旧图片显示在各自的窗格中。这是默认视图。两个窗格同步缩放和平移；关闭 **Linked zoom & pan** 可让每张图片使用各自的控件。 |
| **Swipe** | 旧图片在分隔线左侧，新图片在右侧。拖动分隔线，或按 `Left` / `Right`。 |
| **Transparency** | 两张图片的混合。拖动滑块，或按 `Left` / `Right`，可更改新图片的显示程度。 |

`Tab` 将焦点移到分隔线或滑块，`Home` 和 `End` 将其移到两端，双击则使其回到 50%。**Transparency grid** 会在透明像素后面绘制棋盘格。GitComet 会记住视图和网格设置。

对于动画 GIF 或 WebP，**Pause to inspect** 会定格当前帧，并以完整细节显示。

### Markdown

Markdown 预览还会渲染常见的 HTML，例如标题、强调、链接、列表、引用、代码、表格和图片。`<details>` 部分默认关闭，除非它带有 `open` 属性；点击其标题，或将焦点移到标题并按 `Enter` 或 `Space`，即可切换。差异预览会展开显示每个部分。

拖动可选择文本，双击可选择单词，三击可选择一行，然后用 `Cmd+C` / `Ctrl+C` 复制。点击链接可打开其菜单，`Cmd` 点击或 `Ctrl` 点击可直接打开链接。`Cmd+F` / `Ctrl+F` 会搜索渲染后的文本，并展开包含当前匹配项的折叠部分。

### Mermaid 图表

Markdown 预览会渲染 Mermaid 图表，GitComet 还可以预览独立的 `.mmd` 和 `.mermaid` 文件。在 Markdown 中，请使用标记为 `mermaid` 或 `mmd` 的围栏代码块：

````markdown
```mermaid
flowchart LR
    Review --> Stage --> Commit
```
````

图表在本地渲染，不需要浏览器或网络服务。按住 `Cmd` 或 `Ctrl` 并滚动可在 50% 到 400% 之间缩放，双击可回到 100%。拖动图表，或使用图表超出边框时出现的滚动条，即可平移。在 Markdown 中，普通滚动仍会滚动文档。

Markdown 预览中的每个图表都有 **Preview | Code** 切换，可显示其源码。高度超过 320 px 的图表带有 **Collapse diagram** 栏，**Show full diagram** 会将其重新展开。GitComet 会在本次会话的剩余时间内记住这两项选择。

原生渲染器支持 23 种图表，包括流程图、时序图和 GitGraph。它支持 mermaid.js 语法和配置的一个子集：不受支持的配置会产生诊断信息，格式错误的输入会显示其源码和错误。图表源码的大小上限为 1 MiB。

差异和编辑器为许多编程、配置和标记语言提供语法高亮。支持的语言会随版本增加；新增内容请参阅[更新日志](https://gitcomet.dev/changelog/)。

## 用 blame 追踪某一行

对打开的文件使用 **Blame / Annotate**，可查看每一行由哪个提交引入。GitComet 会根据新旧程度为标注着色，并区分已暂存和未暂存的本地更改。选择标注可转到关联的提交，或使用[文件历史](#file-history)查看随时间发生的更改。

## 文件历史

**File history** 会在左侧边栏中打开 **History** 标签页，位于 Branches 和 Files 旁边。可以通过以下方式打开：在差异中按 `Ctrl+H`（在 macOS 上也是如此）、差异或文件右键菜单中的 **File history**、差异中的 **Working tree** 修订版本徽标，或命令面板（可在其中选择任意已跟踪的文件）。

该标签页列出更改过该文件的提交，并会跟踪重命名。选择提交，或在标签页的筛选器中使用 `Up` / `Down`，即可在主差异中显示它。标签页标题中的 **Diff / File** 开关用于在该提交的更改和该提交时的整个文件之间切换。可按 SHA、摘要或作者筛选；`Escape` 清除筛选器，**×** 按钮关闭标签页。行的右键菜单可以打开该修订版本或其父版本、显示文件的更改、在主历史中定位该提交，或复制其 SHA。重命名过的文件会以它在该提交中的名称打开。

完整的按键参考请参阅[键盘快捷键](/keyboard-shortcuts/)。对于有冲突的文件，请继续阅读[交互式冲突解决](/diff-and-merge-tools/#interactive-conflict-resolution)。
