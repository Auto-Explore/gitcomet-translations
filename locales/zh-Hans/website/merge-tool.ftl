# Merge tool page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
merge-tool-page = Git 合并工具和差异工具 | GitComet
    .description = 一款三方合并工具：显而易见的冲突替你解决，并可作为 git mergetool 和 git difftool 直接替代 KDiff3 和 Meld。
    .og-title = GitComet 合并工具
    .og-description = 辅助的三方冲突解决、手动对齐行，以及可直接替换的 git mergetool 和 difftool，还能在 CI 中以无界面方式运行。
    .breadcrumb = 合并工具

# Merge tool page: the page heading.
# origin: ai
merge-tool-heading = 为真正需要你的冲突打造的 Git 合并工具

# Merge tool page: the introduction under the heading.
# origin: ai
merge-tool-intro = 空白变了位置；一方有更改而另一方没有；同样的编辑出现了两次。GitComet 在打开文件的那一刻就会解决这些冲突，只把真正需要决定的留给你。

# Merge tool page: text.
# origin: ai
merge-tool-use-as-mergetool = 把它用作你的 mergetool

# Merge tool page: text.
# origin: ai
merge-tool-how-resolution-works = 冲突解决的工作原理

# Merge tool page: a name for screen readers.
# origin: ai
merge-tool-shot-merge-conflict-demonstration-label = 合并冲突演示

# Merge tool page, Resolution section: the small label above the section heading.
# origin: ai
merge-tool-resolver-kicker = 解决冲突

# Merge tool page, Resolution section: the section heading.
# origin: ai
merge-tool-resolver-title = 是辅助，而不是全自动

# Merge tool page, Resolution section: the introduction.
# origin: ai
merge-tool-resolver-lead = 打开有冲突的文件时，GitComet 会对它应用一小组规则。每条规则只在结果毫无歧义时才生效，因此它做出的选择与你自己会做的一样。

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-identical-sides = 两边相同
    .body = 两个分支做了同样的更改，没有什么需要选择。

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-only-one-side-changed = 只有一边更改
    .body = 一个分支仍与共同祖先一致，另一个分支有改动。无论来自哪一边，答案就是那处改动。

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-split-into-smaller-chunks = 拆分为更小的块
    .body = 把一个大冲突拆成行级的小块，其中不再冲突的部分会自动合并。

# Merge tool page, Resolution section: a note.
# origin: ai
merge-tool-resolver-note = 其余的一切都保持未解决状态，等你来决定。

# Merge tool page, Controls section: the small label above the section heading.
# origin: ai
merge-tool-controls-kicker = 操作

# Merge tool page, Controls section: the section heading.
# origin: ai
merge-tool-controls-title = 其余的由你决定

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-three-columns-output = 三栏加输出
    .body = 基础版本、本地和远程并排显示，解决后的结果在下方可编辑的窗格中。各行彼此对齐，所以三栏中对比的是同一行。一键即可切换到双方视图。

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-pick-side-both = 选一边，或两边都要
    .body = 按 <kbd>A</kbd>、<kbd>B</kbd>、<kbd>C</kbd> 和 <kbd>D</kbd> 分别采用基础版本、我方 (ours)、对方 (theirs) 或两者。可以把一种选择一次应用到所有剩余冲突，也可以用本次会话自己的撤销历史撤回单个决定。

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-jump-what-unresolved = 跳到尚未解决的地方
    .body = <kbd>Shift</kbd>+<kbd>F2</kbd> 和 <kbd>Shift</kbd>+<kbd>F3</kbd> 会跳过所有已经处理好的内容。侧边的概览栏显示剩余工作在哪里。

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-align-lines-by-hand = 手动对齐行
    .body = 当自动对齐误判了一次大规模移动时，选中属于一起的行，然后按 <kbd>Ctrl</kbd>+<kbd>Y</kbd>，与 KDiff3 提供的手动差异对齐相同。用 <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Y</kbd> 清除所有对齐。

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-split-join-conflicts = 拆分和合并冲突
    .body = 如果工具把不相关的编辑放到了一起，可以把一个冲突拆成两个；如果相邻的冲突应当一起决定，也可以把它们连起来。

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-not-just-text = 不只是文本
    .body = 二进制冲突、保留还是删除的冲突，以及没有共同祖先的 add/add 冲突，都有专为该决定设计的视图，而不是满屏的标记。

# Merge tool page, Setup section: the small label above the section heading.
# origin: ai
merge-tool-setup-kicker = 设置

# Merge tool page, Setup section: the section heading.
# origin: ai
merge-tool-setup-title = 直接替代 KDiff3 和 Meld

# Merge tool page, Setup section: the introduction.
# origin: ai
merge-tool-setup-lead = 一条命令就能把 GitComet 同时注册为你的 <code>git mergetool</code> 和 <code>git difftool</code>。它会写入一个无界面条目和一个图形界面条目，并把 <code>guiDefault</code> 设为 <code>auto</code>：有显示环境时 Git 使用窗口，没有时使用算法。

# Merge tool page, Setup section: the title above a block of commands, and what its Copy button copies.
# origin: ai
merge-tool-setup-configure-git = 配置 Git
    .copy = mergetool 设置命令

# Merge tool page, Setup section: a note.
# origin: ai
merge-tool-setup-note = 加上 <code>--local</code> 可只配置当前仓库，加上 <code>--dry-run</code> 可只打印命令而不执行。设置是幂等的，并会备份它替换的所有值。

# Merge tool page, Setup section: the title above a block of commands, and what its Copy button copies.
# origin: ai
merge-tool-setup-undo = 撤销设置
    .copy = mergetool 卸载命令

# Merge tool page, Setup section: a note.
# origin: ai
merge-tool-setup-note-2 = 卸载会恢复你之前的配置，并且不会动你自己更改过的任何设置。

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-existing-scripts-keep-working = 现有脚本继续可用
    .body = GitComet 接受 KDiff3 和 Meld 的参数形式：标签参数 <code>--L1</code>、<code>--L2</code> 和 <code>--L3</code>，<code>-o</code> 和 <code>--output</code>，以及按位置传入的路径。

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-works-without-display = 没有显示环境也能工作
    .body = <code>gitcomet mergetool --auto</code> 会解决它能安全解决的内容；文件完全干净时以 0 退出，仍有标记时以 1 退出。可用于脚本或 CI 作业。

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-configurable-match-team = 可按团队习惯配置
    .body = 冲突标记可采用 <code>merge</code>、<code>diff3</code> 或 <code>zdiff3</code> 样式，差异算法可选 Myers 或 histogram，标记长度也由你决定。

# Merge tool page, Correctness section: the small label above the section heading.
# origin: ai
merge-tool-correctness-kicker = 正确性

# Merge tool page, Correctness section: the section heading.
# origin: ai
merge-tool-correctness-title = 合并工具必须正确

# Merge tool page, Correctness section: the introduction.
# origin: ai
merge-tool-correctness-lead = 只有值得信任，辅助解决才有意义。GitComet 的合并引擎用 212 个不同的合并用例进行测试，其中大部分移植自 <a class="feature-inline-link" href="https://github.com/libgit2/libgit2" target="_blank" rel="noreferrer noopener">libgit2</a> 自己的合并测试集。

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-parity-git = 与 Git 结果一致
    .body = 每次更改时，持续集成都会用 Git 自己的合并测试套件检验 GitComet 的合并输出。

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-end-end-tool-tests = 端到端工具测试
    .body = 另有一个作业通过真实的 <code>git mergetool</code> 和 <code>git difftool</code> 调用来驱动 GitComet。

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-regression-corpus = 回归测试集
    .body = 每个拉取请求都会运行整套测试样例，因此昨天正确的解决结果今天依然正确。

# Merge tool page, FAQ section: the section heading.
# origin: ai
merge-tool-faq-title = 关于将它用作合并工具的问题

# Merge tool page: the section heading.
# origin: ai
merge-tool-try-title = 把它设为你的 mergetool。

# Merge tool page: text.
# origin: ai
merge-tool-try-then-find-out-next = 然后在下一次冲突时看看，有多少其实根本不需要你过目。

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-can-i-use-gitcomet = 我可以把 GitComet 用作 git mergetool 吗？
    .answer = 可以。运行 gitcomet setup 会把 GitComet 同时注册为无界面和图形界面的 mergetool 与 difftool，并将 guiDefault 设为 auto：有显示环境时 Git 选择图形版本，否则选择无界面版本。该命令是幂等的，gitcomet uninstall 会恢复你之前的配置。

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-gitcomet-drop-replacement-kdiff3 = GitComet 可以直接替代 KDiff3 或 Meld 吗？
    .answer = 可以。GitComet 接受 KDiff3 和 Meld 的调用形式，包括标签参数 L1、L2 和 L3、输出参数以及位置参数，因此现有的脚本和 Git 配置可以继续使用。

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-does-merge-tool-resolve = 合并工具会自动解决冲突吗？
    .answer = 打开有冲突的文件时，GitComet 会应用一小组保守的规则：两边相同、相对于共同祖先只有一边更改，以及仅空白不同。它还可以把一个大冲突拆成更小的行级块，使其能够干净地合并。凡是它没有把握的，都会留给你决定。

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-can-gitcomet-merge-without = 没有图形会话时，GitComet 也能合并吗？
    .answer = 可以。mergetool 命令有 --auto 模式，会解决它能解决的内容；文件完全解决时以状态 0 退出，仍有冲突标记时以 1 退出，因此可用于脚本和 CI。
