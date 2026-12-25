# Features page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
features-page = 功能 | 适用于 Linux、macOS 和 Windows 的 GitComet Git GUI
    .description = 逐行暂存、提交图、交互式变基、Git Flow、辅助解决冲突、blame 和内置编辑器，尽在一款本地优先的 Git GUI。
    .og-title = GitComet 功能
    .og-description = 逐行暂存、交互式变基、辅助解决冲突、blame、永久链接、内嵌终端和内置编辑器，尽在一款本地优先的 Git GUI。
    .breadcrumb = 功能

# Features page: the page heading.
# origin: ai
features-heading = Git 工作流的每个环节，都在一处

# Features page: the introduction under the heading.
# origin: ai
features-intro = GitComet 是一款用 Rust 编写的桌面 Git 客户端。它通过 <a class="feature-inline-link" href="https://github.com/GitoxideLabs/gitoxide" target="_blank" rel="noreferrer noopener">gitoxide</a> 直接读取仓库，用 GPU 渲染界面，浏览和编辑仓库都在你自己的电脑上完成。获取、拉取和推送使用你配置的远程仓库。

# Features page: a note.
# origin: ai
features-note = 直接从眼前的更改着手：右键点击提交可以拣选，右键点击分支可以比较，右键点击选中的差异行可以暂存。文件、储藏和工作区也各有自己的操作。

# Features page: a button shown on phones instead of the download button.
# origin: ai
features-watch-demos = 观看演示

# Features page, Review section: the small label above the section heading.
# origin: ai
features-review-kicker = 审阅

# Features page, Review section: the section heading.
# origin: ai
features-review-title = 真正读得懂的差异

# Features page, Review section: the introduction.
# origin: ai
features-review-lead = 使用 Git 客户端时，大部分时间都在阅读更改。GitComet 把差异当作主视图，而不是一个预览窗格。

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-inline-side-by-side = 内联和并排
    .body = 用 <kbd>Alt</kbd>+<kbd>I</kbd> 和 <kbd>Alt</kbd>+<kbd>S</kbd> 切换布局，用方向键逐个浏览已更改的文件。滚动同步可以设为纵向、横向、双向或关闭。如果文件大部分没有改动，可以只显示更改的行。

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-every-file-one-view = 所有文件集中在一个视图
    .body = 开启 Scroll through all files，即可在一个滚动视图中读完整个提交或比较，不必逐个打开文件。每个文件都有自己的布局和上下文控件。

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-diff-beside-history = 差异就在历史旁边
    .body = 把差异放在提交图的上方、下方或旁边，放在窗口的任意一侧，或者放在第二台显示器上的单独窗口中。每个工作空间都会记住自己的布局。

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-syntax-highlighting = 语法高亮
    .body = 在差异视图和编辑器视图中，为编程语言、配置文件和标记语言提供语法高亮，注释还可以按你的喜好显示为斜体。

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-more-than-plain-text = 不只是纯文本
    .body = 渲染 Markdown，支持常见 HTML 和离线 Mermaid 图表。可以用并排、滑动或透明度方式比较一张图片的两个版本。用 git-crypt 或 transcrypt 加密的文件会像 <code>git diff</code> 那样显示可读的差异。

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-find-place-long-diff = 在很长的差异中快速定位
    .body = 差异旁边的标记地图显示更改在整个文件中的位置，点击即可跳转。搜索差异时可以区分大小写、全字匹配或使用正则表达式，也可以忽略字母大小写的更改。

# Features page, Review section: a card, its title and its text.
# origin: ai
features-review-own-diff-tool = 使用你自己的差异工具
    .body = 右键点击文件，即可用 Git 配置中的外部工具（例如 Meld 或 KDiff3）打开它的差异或冲突。GitComet 比较的是临时副本，因此你的工作区保持不变。

# Features page, Review section: the caption of a screenshot.
# origin: ai
features-review-side-by-side-caption = 带有语法高亮和单词级高亮的并排差异。

# Features page, Staging section: the small label above the section heading.
# origin: ai
features-staging-kicker = 暂存

# Features page, Staging section: the section heading.
# origin: ai
features-staging-title = 只提交你想提交的内容

# Features page, Staging section: the introduction.
# origin: ai
features-staging-lead = 一个提交只包含一个想法时，更容易评审。GitComet 让你无需改写文件就能把工作拆开。

# Features page, Staging section: a card, its title and its text.
# origin: ai
features-staging-file-hunk-single-line = 按文件、补丁块或单行
    .body = 把一处修复和其他编辑分开。右键点击某个更改的行或选中的内容，即可只暂存或取消暂存这些行，也可以选择整个补丁块。差异左侧的边栏同样可用；按 <kbd>Space</kbd> 暂存当前文件并跳到下一个文件。

# Features page, Staging section: a card, its title and its text.
# origin: ai
features-staging-discard-care = 谨慎丢弃
    .body = 可以只丢弃一个补丁块而不是整个文件，可以修补上一个提交；如果要暂存的文件仍含有冲突标记，还会先收到警告。

# Features page, Staging section: a card, its title and its text.
# origin: ai
features-staging-commit-message-fits = 合适的提交说明
    .body = 标题和正文分别在不同的字段中填写。列数提示和底色会标出过长的行，正文会在输入时自动在 72 列处换行。Author 行显示 Git 将为该提交记录的作者。

# Features page, Staging section: a card, its title and its text.
# origin: ai
features-staging-ignore-without-leaving = 不离开窗口就能忽略文件
    .body = 不让生成的文件进入你的提交。右键点击未跟踪的文件，即可把它的完整名称、文件夹或扩展名加入 <code>.gitignore</code>。

# Features page, History section: the small label above the section heading.
# origin: ai
features-history-kicker = 历史

# Features page, History section: the section heading.
# origin: ai
features-history-title = 仓库再大，历史依然流畅

# Features page, History section: the introduction.
# origin: ai
features-history-lead = GitComet 一边继续读取提交图，一边先绘制第一页历史。了解<a class="feature-inline-link" href="/git-gui-for-large-repositories/">如何使用大型仓库</a>，并<a class="feature-inline-link" href="/compare/#benchmark">自行重复 Chromium 基准测试</a>。

# Features page, History section: a card, its title and its text.
# origin: ai
features-history-rendered-commit-graph = 绘制的提交图
    .body = 在自定义画布上绘制的分支图，专为拥有数万个提交的仓库优化。尚未推送的提交用虚线和空心圆点表示。你可以选择要显示的列，并突出显示所选提交的提交链。

# Features page, History section: a card, its title and its text.
# origin: ai
features-history-filter-down-change-want = 一路筛选到你要找的更改
    .body = 按提交标题、作者或 SHA 前缀搜索整个历史，支持区分大小写、全字匹配和正则表达式。可以只看选中的分支或远程仓库、在提交图中隐藏远程仓库，并按作者或文件筛选。工具和内部记录用的引用默认隐藏，可在 Settings 中控制。了解如何<a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/history-and-head/#filter-and-inspect-history" target="_blank" rel="noreferrer noopener">筛选历史</a>。

# Features page, History section: a card, its title and its text.
# origin: ai
features-history-compare-anything = 比较任何内容
    .body = 右键点击提交、分支或标签，即可将其与你的工作区比较，或者标记它以便与另一个版本比较。与工作区的比较会随着你的编辑更新。还可以浏览任意提交时整个仓库的样子。

# Features page, Rewriting section: the small label above the section heading.
# origin: ai
features-rewriting-kicker = 改写历史

# Features page, Rewriting section: the section heading.
# origin: ai
features-rewriting-title = 无需手写变基待办列表，也能整理分支

# Features page, Rewriting section: the introduction.
# origin: ai
features-rewriting-lead = 改写历史正是图形界面体现价值的地方：这些操作说起来容易，在终端里却很容易出错。

# Features page, Rewriting section: a card, its title and its text.
# origin: ai
features-rewriting-interactive-rebase = 交互式变基
    .body = 从提交的右键菜单开始交互式变基。拖动提交来调整顺序，然后选择 pick、reword、squash、fixup 或 drop。Autosquash 会像 Git 一样归并 <code>fixup!</code> 和 <code>squash!</code> 提交。

# Features page, Rewriting section: a card, its title and its text.
# origin: ai
features-rewriting-edit-commit-message = 编辑提交说明
    .body = 点击提交详情中的铅笔图标编辑提交说明，然后选择 Update commit。如果该提交已经在上游，GitComet 会先请你确认。了解如何<a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/reviewing-changes/#edit-a-commit-message" target="_blank" rel="noreferrer noopener">编辑提交说明</a>以及何时可以改写。

# Features page, Rewriting section: a card, its title and its text.
# origin: ai
features-rewriting-cherry-pick-squash = 拣选和压缩
    .body = 不合并整个分支，也能把其中一处更改带到当前分支：右键点击该提交并选择 Cherry-pick。选中多个提交可进行交互式拣选，或者在实时预览提交说明的同时压缩一段连续的提交。

# Features page, Rewriting section: a card, its title and its text.
# origin: ai
features-rewriting-get-back-out-again = 随时可以撤回
    .body = 可以进行软重置、混合重置或硬重置，也可以中止正在进行的合并、变基或拣选。GitComet 会显示仓库正处于哪种操作状态。

# Features page, Repository section: the small label above the section heading.
# origin: ai
features-repository-kicker = 仓库

# Features page, Repository section: the section heading.
# origin: ai
features-repository-title = 支持 Git 的其余部分，而不只是容易画出来的部分

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-branches-remotes-tags = 分支、远程仓库和标签
    .body = 在把分支并入你的工作之前先比较它。在侧边栏中右键点击分支，即可比较、合并、压缩或变基。无需检出就能快进或推送分支。还可以管理上游和远程仓库地址、清理已合并的分支，以及创建轻量标签或附注标签。

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-git-flow = Git Flow
    .body = 无需安装任何东西，即可开始、完成和更新 feature、release 和 hotfix 分支。GitComet 支持由 git-flow AVH、git-flow-next 或 Sourcetree 设置的仓库，会在命令运行前预览冲突，并在完成后提供 Undo。参阅 <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/branch/#git-flow" target="_blank" rel="noreferrer noopener">Git Flow 指南</a>。

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-worktrees = 工作区
    .body = 从分支的右键菜单直接在新的工作区中打开它。同一仓库的多个已打开工作区归在同一个标签页组中，侧边栏可按活动、分支或文件夹排序。移除工作区时会保留它的分支，除非你选择将其删除。参阅<a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/worktree/#linked-worktrees" target="_blank" rel="noreferrer noopener">链接工作区指南</a>。

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-submodules = 子模组
    .body = 子模组会显示差异摘要和内联差异，任何子模组命令在运行前都会请你确认信任。检出、拉取或合并之后，每个子模组都会移动到父仓库记录的提交。如果推送会发布一个在子模组远程仓库中不存在的子模组提交，推送会停止。了解 GitComet 如何<a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/submodules/#keep-submodules-in-step-with-the-parent" target="_blank" rel="noreferrer noopener">让子模组保持同步</a>。

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-stashes-patches = 储藏和补丁
    .body = 把未完成的工作先放到一边：可以是全部内容，也可以只是你勾选的文件、补丁块和行。右键点击已保存的储藏，即可应用、弹出或删除。还可以把一个或一系列提交导出为补丁文件，或者把补丁应用到索引或工作区。

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-push-pull-way-want = 按你的方式推送和拉取
    .body = 拉取时可以选择合并、变基、仅快进或尽可能快进，来源可以是上游，也可以是其他远程分支。用 Push up to here 只推送分支的一部分，用 force-with-lease 方式强制推送，并查看你领先或落后上游多少个提交。

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-commit-amend-skip-hooks = 提交、修补和跳过钩子
    .body = 在提交说明框中选择 Commit 或 Commit &amp; Push；勾选 Amend 可替换上一个提交；勾选 Skip hooks 可在当前窗口中跳过 <code>pre-commit</code>、<code>commit-msg</code> 和 <code>pre-push</code>。Git LFS 内容仍会在推送前上传。了解<a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/#amend-and-skip-hooks" target="_blank" rel="noreferrer noopener">修补提交和跳过钩子</a>。

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-automatic-fetch = 自动获取
    .body = 在 Global Settings → Remotes 中启用后台获取，让已打开的仓库保持最新。每个标签页都会显示有多少提交等待拉取或推送，Pull 菜单会显示获取状态。何时整合这些更改由你决定。参阅<a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/fetch-pull-and-push/#automatic-fetch" target="_blank" rel="noreferrer noopener">自动获取的设置和状态</a>。

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-bare-repositories = 裸仓库
    .body = 在裸仓库中浏览已提交的文件和历史、获取和推送，以及管理链接的工作区。Git Bare 徽章会说明哪些操作需要工作区。了解<a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/repository/#bare-repositories" target="_blank" rel="noreferrer noopener">裸仓库的支持和转换</a>。

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-clone-progress-can-cancel = 克隆进度可见，随时可取消
    .body = 克隆时会实时显示进度，并且可以中止。凭据、SSH 密码短语和主机验证的提示会显示在应用中，而不是隐藏的终端里。

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-git-lfs-git-annex = Git LFS 和 git-annex
    .body = 在差异中查看大文件的状态和内容。可以下载、跟踪和锁定 LFS 文件，也可以在仓库和特殊远程仓库之间获取、复制和移动 git-annex 内容。安装 <code>git-lfs</code> 或 <code>git-annex</code> 即可使用它们的命令。参阅 <a class="feature-inline-link" href="https://github.com/Auto-Explore/GitComet/blob/main/docs/git-lfs.md" target="_blank" rel="noreferrer noopener">LFS 指南</a>和 <a class="feature-inline-link" href="https://github.com/Auto-Explore/GitComet/blob/main/docs/git-annex.md" target="_blank" rel="noreferrer noopener">git-annex 指南</a>。

# Features page, Repository section: a card, its title and its text.
# origin: ai
features-repository-blame-reads-like-history = 像历史一样易读的 blame
    .body = 为任意版本的任意文件标注每一行的来源。各行按改动的新旧程度着色，未提交的行会标明已暂存或未暂存，从任何一行都可以跳转到引入它的提交。

# Features page, Repository section: the caption of a screenshot.
# origin: ai
features-repository-blame-shaded-by-caption = blame 视图，按每一行最近一次改动的时间着色。

# Features page, Workflow section: the small label above the section heading.
# origin: ai
features-workflow-kicker = 工作流

# Features page, Workflow section: the section heading.
# origin: ai
features-workflow-title = 更少的理由离开这个窗口

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-edit-files-place = 就地编辑文件
    .body = 内置编辑器带有语法高亮和可选的自动保存。按 <kbd>Alt</kbd>+<kbd>E</kbd>，改掉刚在差异中发现的错字，保存，然后暂存。

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-embedded-terminal = 内嵌终端
    .body = 面板中就有真正的 shell，用来运行任何图形界面都不该试图取代的命令。如果你更喜欢外部终端和代码编辑器，一个快捷键即可打开。

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-command-palette = 命令面板
    .body = <kbd>Ctrl</kbd>+<kbd>P</kbd> 可按名称找到 100 多个命令。后退和前进沿着每个窗口的同一条时间线移动，跨越仓库标签页和视图。还有固定的仓库、最近使用的仓库，以及启动时恢复会话。

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-keyboard-first = 键盘优先
    .body = 不用鼠标就能获取、推送、拉取、全部暂存、切换分支，或者开关侧边栏和终端；用 <kbd>F6</kbd> 可在提交图、文件列表和差异之间移动。按 <kbd>Ctrl</kbd>+<kbd>/</kbd> 可查看所有快捷键的速查表。参阅<a class="feature-inline-link" href="https://docs.gitcomet.dev/keyboard-shortcuts/" target="_blank" rel="noreferrer noopener">键盘快捷键参考</a>。

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-workspaces-windows = 工作空间和窗口
    .body = 把仓库分组保存为工作空间，在窗口之间移动仓库标签页，并为每个工作空间设置自己的主题。可以给仓库起一个显示名称，而不必重命名文件夹。仓库偏好设置会在各个链接的工作区之间保持同步。

# Features page, Workflow section: a card, its title and its text.
# origin: ai
features-workflow-files-documents = 文件和文档
    .body = 在 Files 侧边栏中右键点击文件或文件夹，即可重命名、复制或移动，并支持剪贴板和撤销/重做。可以就地创建文件，还可以通过 Documents 按钮打开最近的文档，编辑仓库之外的文件。

# Features page, Workflow section: the caption of a screenshot.
# origin: ai
features-workflow-two-saved-workspaces-caption = 两个已保存的工作空间，各有自己的窗口和主题。

# Features page, Customization section: the small label above the section heading.
# origin: ai
features-customization-kicker = 自定义

# Features page, Customization section: the section heading.
# origin: ai
features-customization-title = 外观和行为，都由你决定

# Features page, Customization section: a card, its title and its text.
# origin: ai
features-customization-themes-including-own = 主题，也包括你自己的
    .body = 内置深色和浅色主题，还有跟随操作系统并实时切换的自动模式。在 Global Settings → Appearance 中选择主题，也可以为每个工作空间单独设置。可以用 JSON 主题包添加自定义主题。参阅<a class="feature-inline-link" href="https://docs.gitcomet.dev/themes/" target="_blank" rel="noreferrer noopener">主题指南</a>。

# Features page, Customization section: a card, its title and its text.
# origin: ai
features-customization-typography-scale = 字体和缩放
    .body = 从系统已安装的字体中分别选择界面字体和编辑器字体，开关连字，并缩放整个界面，而无需改动显示设置。

# Features page, Customization section: a card, its title and its text.
# origin: ai
features-customization-sidebar-order = 侧边栏顺序由你安排
    .body = 在 Global Settings → Sidebar 中显示、隐藏和重新排列侧边栏的各个部分。点击一行可查看其详情和操作，用不到的部分可以折叠起来。

# Features page, Customization section: a card, its title and its text.
# origin: ai
features-customization-links-back-forge = 指向代码托管平台的链接
    .body = 为 GitHub、GitLab、Bitbucket、Azure DevOps、Gitea、Codeberg、Forgejo 和 AWS CodeCommit 复制指向提交或文件的永久链接。提交说明中的提交哈希和网址都可以点击。

# Features page, Customization section: the name of an image carousel for screen readers and its caption.
# origin: ai
features-customization-gitcomet-theme-examples = GitComet 主题示例
    .caption = 同一个视图的四种内置主题：GitComet Dark、GitComet Light、Tokyo Night 和 Sunset Veil。每张图都可以放大到完整尺寸。

# Features page, Platform section: the small label above the section heading.
# origin: ai
features-platform-kicker = 平台

# Features page, Platform section: the section heading.
# origin: ai
features-platform-title = 三大平台原生支持，包括 ARM

# Features page, Platform section: a card, its title and its text.
# origin: ai
features-platform-windows = Windows
    .body = 经过签名的 MSI 安装程序和便携版，支持 x86-64 和 ARM64。也可从 Microsoft Store 获取。

# Features page, Platform section: a card, its title and its text.
# origin: ai
features-platform-macos = macOS
    .body = 适用于 Apple 芯片和 Intel 的公证磁盘映像，或使用 <code>brew install --cask gitcomet</code>。

# Features page, Platform section: a card, its title and its text.
# origin: ai
features-platform-linux = Linux
    .body = 提供 apt、AUR、Gentoo GURU、Nixpkgs、Homebrew、AppImage、.deb 和 Fedora RPM 软件包，支持 x86-64 和 ARM64。支持 Wayland（可自动改用 X11）和 WSLg。

# Features page, Platform section: a note.
# origin: ai
features-platform-note = GitComet 需要本地安装 Git 2.53 或更高版本。它采用 AGPL-3.0 许可证，整个代码工作空间完全禁止 <code>unsafe</code> Rust 代码。

# Features page: the section heading.
# origin: ai
features-try-title = 用你最大的仓库试一试。

# Features page: text.
# origin: ai
features-try-one-tells-whether-git = 一款 Git 客户端值不值得留下，看它的表现就知道了。
