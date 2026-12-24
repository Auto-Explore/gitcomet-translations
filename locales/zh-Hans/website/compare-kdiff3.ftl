# KDiff3 comparison: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
compare-kdiff3-page = 可作为 git mergetool 的 KDiff3 替代品 | GitComet
    .description = GitComet 接受 KDiff3 自己的命令行参数，因此无需更改任何脚本或 Git 配置，就能取代它作为你的 git mergetool 和 difftool。
    .og-title = GitComet 与 KDiff3 对比
    .og-description = 手动对齐行、三方合并和辅助解决冲突，并兼容 KDiff3 的参数，让现有配置继续可用。
    .breadcrumb = GitComet 与 KDiff3

# KDiff3 comparison: the small label above the heading.
# origin: ai
compare-kdiff3-kicker = 对比

# KDiff3 comparison: the page heading.
# origin: ai
compare-kdiff3-heading = GitComet 与 KDiff3 对比

# KDiff3 comparison: the introduction under the heading.
# origin: ai
compare-kdiff3-intro = 二十年来，KDiff3 一直是可靠的三方合并工具，它的手动对齐行功能至今仍是其他工具悄悄缺失的。GitComet 保留了这项功能，接受 KDiff3 自己的参数，并在你动手之前就解决显而易见的冲突。

# KDiff3 comparison: text.
# origin: ai
compare-kdiff3-swap = 换上它

# KDiff3 comparison: text.
# origin: ai
compare-kdiff3-how-resolution-works = 冲突解决的工作原理

# KDiff3 comparison, Swap section: the small label above the section heading.
# origin: ai
compare-kdiff3-swap-kicker = 替换

# KDiff3 comparison, Swap section: the section heading.
# origin: ai
compare-kdiff3-swap-title = 其他一切都无需更改

# KDiff3 comparison, Swap section: the introduction.
# origin: ai
compare-kdiff3-swap-lead = GitComet 接受 KDiff3 和 Meld 的调用形式：标签参数 <code>--L1</code>、<code>--L2</code> 和 <code>--L3</code>，<code>-o</code> 和 <code>--output</code>，以及按位置传入的路径。当背后的程序换成 GitComet 时，调用 KDiff3 的脚本和 Git 配置仍可继续使用。

# KDiff3 comparison, Swap section: the title above a block of commands, and what its Copy button copies.
# origin: ai
compare-kdiff3-swap-register-git = 在 Git 中注册
    .copy = mergetool 设置命令

# KDiff3 comparison, Swap section: a note.
# origin: ai
compare-kdiff3-swap-note = 这会同时写入无界面和图形界面两个条目，并把 <code>guiDefault</code> 设为 <code>auto</code>：有显示环境时 Git 打开窗口，没有时改用算法。该命令是幂等的，会备份它替换的所有值，而 <code>gitcomet uninstall</code> 会恢复你之前的配置。

# KDiff3 comparison, Kept section: the small label above the section heading.
# origin: ai
compare-kdiff3-kept-kicker = 保留

# KDiff3 comparison, Kept section: the section heading.
# origin: ai
compare-kdiff3-kept-title = 从 KDiff3 延续下来的功能

# KDiff3 comparison, Kept section: a link.
# origin: ai
compare-kdiff3-kept-watch-gitcomet-resolve-merge = 观看 GitComet 解决一次合并，附文字讲解。

# KDiff3 comparison, Kept section: a card, its title and its text.
# origin: ai
compare-kdiff3-kept-manual-line-alignment = 手动对齐行
    .body = <kbd>Ctrl</kbd>+<kbd>Y</kbd> 会对齐你选中的行，用于自动对齐误判大规模移动的情况。<kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Y</kbd> 会清除对齐。这就是 KDiff3 的手动差异对齐，也是人们至今仍会选用 KDiff3 的原因。

# KDiff3 comparison, Kept section: a card, its title and its text.
# origin: ai
compare-kdiff3-kept-three-columns-overview = 三栏加概览
    .body = 基础版本、本地和远程并排显示，边缘的概览栏显示尚未解决的内容在哪里，这正是 KDiff3 确立的布局。

# KDiff3 comparison, Kept section: a card, its title and its text.
# origin: ai
compare-kdiff3-kept-split-join-conflicts = 拆分和合并冲突
    .body = 如果不相关的编辑被放到了一起，可以把一个冲突拆成两个；如果相邻的冲突应当一起决定，也可以把它们连起来。

# KDiff3 comparison, Added section: the small label above the section heading.
# origin: ai
compare-kdiff3-added-kicker = 新增

# KDiff3 comparison, Added section: the section heading.
# origin: ai
compare-kdiff3-added-title = 有什么不同

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-starts-partly-done = 一打开就已完成一部分
    .body = 两边相同、只有一边更改以及仅空白不同的冲突，在文件打开时就会解决。大冲突还可以拆成行级的小块，使其干净地合并。其余的都留给你。

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-syntax-highlighting = 语法高亮
    .body = 支持编程、配置和标记语言，三个源栏和可编辑的解决结果中都有。

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-undo-across-session = 贯穿整个会话的撤销
    .body = 整个解决过程都有撤销和重做历史，而不仅仅是你当前所在的文本框。

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-not-just-text-conflicts = 不只是文本冲突
    .body = 二进制冲突、保留还是删除的冲突，以及没有共同祖先的 add/add 冲突，都有专为该决定设计的视图。

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-full-git-client-behind = 背后是一个完整的 Git 客户端
    .body = 如果你需要，它还是一款完整的 Git GUI：历史、暂存、变基、blame 样样俱全。<a href="/features/">看看它还能做什么</a>。

# KDiff3 comparison, Added section: a card, its title and its text.
# origin: ai
compare-kdiff3-added-tested-against-libgit2 = 用 libgit2 的用例测试
    .body = 合并引擎用 212 个不同的合并用例进行测试，其中大部分移植自 libgit2 自己的测试集。此外，每次更改都会用 Git 的合并测试套件检验结果是否一致。

# KDiff3 comparison, Added section: a note.
# origin: ai
compare-kdiff3-added-note = KDiff3 仍是自由软件，几乎到处都有软件包，而且二十年来的表现久经考验。如果它对你来说够用，就没有急着更换的理由。

# KDiff3 comparison, FAQ section: the section heading.
# origin: ai
compare-kdiff3-faq-title = 关于替换 KDiff3 的问题

# KDiff3 comparison: the section heading.
# origin: ai
compare-kdiff3-try-title = 让 Git 指向它，然后看看效果。

# KDiff3 comparison: text.
# origin: ai
compare-kdiff3-try-gitcomet-uninstall-puts-everything = <code>gitcomet uninstall</code> 会把一切恢复原样。

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-can-gitcomet-replace-kdiff3 = GitComet 可以取代 KDiff3 作为我的 git mergetool 吗？
    .answer = 可以。运行 gitcomet setup 会把它同时注册为你的 mergetool 和 difftool，包括图形和无界面两种形式，并根据是否有显示环境在两者之间选择。它还接受 KDiff3 的调用形式，包括标签参数 L1、L2 和 L3 以及输出参数，因此现有的脚本和 Git 配置无需改动即可继续使用。

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-does-gitcomet-have-kdiff3 = GitComet 有 KDiff3 那样的手动对齐吗？
    .answer = 有。选中属于一起的行，按 Ctrl-Y 手动对齐，与 KDiff3 提供的手动差异对齐相同。Ctrl-Shift-Y 会清除所有手动对齐。

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-what-does-gitcomet-add = 与 KDiff3 相比，GitComet 增加了什么？
    .answer = 它会在文件打开时解决毫无歧义的冲突，而不是把每一个都摆在你面前；支持编程、配置和标记语言的语法高亮；提供可编辑的解决结果窗格；并且在整个解决过程中都可以撤销和重做。

# KDiff3 comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-kdiff3-question-can-gitcomet-merge-without = 没有图形会话时，GitComet 也能合并吗？
    .answer = 可以。带 --auto 参数的 gitcomet mergetool 会解决它能安全解决的内容；文件完全干净时以 0 退出，仍有冲突标记时以 1 退出，因此可用于脚本和 CI。
