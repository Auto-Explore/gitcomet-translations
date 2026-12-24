# Video “GitComet in 44 Seconds”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-intro = 44 秒了解 GitComet
    .search-title = 44 秒了解 GitComet：快速 Git GUI 导览
    .search-description = 用 44 秒浏览 GitComet，一款快速的开源 Git GUI：以标签页打开多个仓库，找到某个提交，审阅它的差异，并做一个目的明确的提交。
    .description = 以标签页打开仓库和工作区，找到某个提交，审阅它的更改，并做一个目的明确的提交。这段简短的导览演示了在 GitComet 中的日常 Git 工作流。
    .feature = 了解 GitComet 的功能
    .step-1 = 按 Ctrl+N 打开新窗口。把多个仓库文件夹拖放到欢迎界面上，即可以标签页的形式打开它们。
    .step-2 = 从侧边栏打开仓库和链接的工作区。用 Ctrl+Tab 在标签页之间切换。
    .step-3 = 按 Ctrl+F 在日志中查找提交，然后选择一个提交来审阅它的更改。
    .step-4 = 用 Alt+Down 跳到下一处更改，用 F4 跳到下一个文件。
    .step-5 = 按 Space 暂存一个文件并继续。写好提交说明，然后按 Ctrl+Enter 提交已暂存的更改。

# Video “Worktrees, Files and Branches”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-worktrees = 工作区、文件和分支
    .search-title = 在 Git GUI 中使用 Git 工作区、文件和分支
    .search-description = 在日志中查看另一个 Git 工作区的未提交更改，复制和重命名文件，并创建分支，全程无需离开 GitComet。
    .description = 在日志中查看另一个工作区的未提交更改，在侧边栏中复制并重命名一个文件，然后创建并检出一个分支，全程无需离开 GitComet。
    .feature = 了解日常工作流
    .step-1 = 在日志中选择 Worktree changes，即可查看链接的工作区中未提交的文件，无需打开另一个标签页。
    .step-2 = 用 Alt+Down 逐一查看差异中的更改。
    .step-3 = 打开 Files 侧边栏，选择一个文件，按 Ctrl+D 复制它。直接在原位重命名副本。
    .step-4 = 按 Ctrl+P 打开命令面板，选择创建分支的命令。
    .step-5 = 在选中 Checkout 的情况下输入新分支名，然后按 Enter 创建该分支并切换过去。

# Video “Travel Through Your History”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-history = 穿越你的历史
    .search-title = 还原一次 Git 合并并可视化浏览历史
    .search-description = 在 GitComet 中切换 Git 历史视图，在保留历史的同时还原一次错误的合并，并从较早的发布版本创建 hotfix 分支。
    .description = 选择一种历史视图，在保留历史的同时还原一次错误的合并，并从较早的发布版本创建 hotfix 分支。GitComet 还会直接在日志中显示另一个工作区的更改。
    .feature = 了解历史和对比
    .step-1 = 把历史模式改为 First-parent 可沿主线查看，改为 Merges only 可检查合并，改为 All branches 可查看更完整的图。
    .step-2 = 选中那次错误的合并，按 R 还原它。选择属于 main 的父提交作为要保留的主线。
    .step-3 = 确认还原。GitComet 会创建一个新提交来撤销该合并的更改，同时保持之前的历史不变。
    .step-4 = 右键点击较早发布版本的某个提交，选择 Create branch from this commit。为 hotfix 分支命名并检出它。
    .step-5 = 在日志中选择另一个工作区的更改，无需切换标签页即可查看其中进行到一半的工作。

# Video “Merge Conflicts, Solved”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-merge = 合并冲突，迎刃而解
    .search-title = 可视化解决 Git 合并冲突
    .search-description = GitComet 会替你解决毫无歧义的 Git 合并冲突，其余的由你选择一边或保留两边，然后再提交。
    .description = 解决一次有两个冲突文件的 Git 合并。GitComet 处理毫无歧义的冲突，其余的由你选择一边或保留双方更改，然后提交结果。
    .feature = 了解合并工具
    .step-1 = 把功能分支合并到 main。GitComet 会显示仍有冲突的文件。
    .step-2 = 打开第一个文件。其中毫无歧义的冲突已经解决；检查输出，然后保存并暂存它。
    .step-3 = 打开剩下的冲突文件。对照解决后的输出，查看基础版本、本地和远程版本。
    .step-4 = 按 C 为当前冲突采用远程一边。按 Shift+F3 跳到下一个冲突，然后按 D 保留两边。
    .step-5 = 检查合并后的结果，保存并暂存该文件，然后提交这次合并。

# Video “Rewrite History, Cleanly”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-rebase = 干净利落地改写历史
    .search-title = Git 交互式变基：压缩、重排、改写说明
    .search-description = 在 GitComet 中用交互式变基整理分支：自动压缩 fixup 提交，拖动提交来重新排序，并改写含糊的提交说明。
    .description = 用 GitComet 的交互式变基编辑器整理分支。把 fixup 提交并入它们的目标提交，重新排列其余提交，并替换一条含糊的提交说明，然后完成变基。
    .feature = 了解历史改写
    .step-1 = 从提交操作菜单为功能分支打开交互式变基。
    .step-2 = 用 autosquash 把 fixup 提交并入它们所修正的提交。在编辑器中检查得到的顺序。
    .step-3 = 把提交拖动成你希望它们在分支历史中出现的顺序。
    .step-4 = 对含糊的提交说明选择 Reword，然后继续变基。出现提示时输入一条清楚的说明并保存。
    .step-5 = 查看完成后的分支历史，确认提交的顺序和说明都符合预期。

# Video “Stage Only What Matters”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-staging = 只暂存重要的内容
    .search-title = 在 Git 中暂存单独的行（部分暂存）
    .search-description = 在 GitComet 中只暂存文件里你想要的行，丢弃一行调试代码，就地修正一个错字，然后分别提交每处更改。
    .description = 把一个文件中的多处编辑变成目的明确的提交。选中并只暂存那处修复，丢弃一行调试代码，直接在 GitComet 中改掉剩下的错字，然后提交其余内容。
    .feature = 了解行级暂存
    .step-1 = 在差异中选中属于这处修复的更改行，并只暂存这些行。
    .step-2 = 丢弃遗留的调试代码行，同时保留其他需要的编辑。
    .step-3 = 为已暂存的修复写一条说明，然后按 Ctrl+Enter 单独提交它。
    .step-4 = 按 Alt+E 就地编辑剩下的错字。按 Ctrl+S 保存文件并返回差异视图。
    .step-5 = 按 Space 暂存剩余的更改，然后单独提交。现在历史中有两个目的明确的提交。

# Video “Pick the Fix, Leave the Rest”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-cherry-pick = 只挑修复，其余留下
    .search-title = 在 GUI 中进行 Git 拣选和压缩提交
    .search-description = 在 GitComet 中把功能分支上的一处修复拣选到 main，然后在推送前把两个未推送的提交压缩成一个。
    .description = 把功能分支上的一处修复带到 main，而不合并该分支的其余部分。然后在推送前把两个未推送的提交压缩成一个提交。
    .feature = 了解拣选和压缩
    .step-1 = 将 main 标记为对比对象，然后用功能分支与它对比，找出你需要的修复。
    .step-2 = 在检出 main 的情况下，右键点击该修复提交并选择 Cherry-pick。只有这个提交的更改会进入 main。
    .step-3 = 检查 main 上的新提交和另一个未推送的提交。
    .step-4 = 按住 Shift 选中这两个提交，打开它们的操作菜单，选择 Squash 2 commits。
    .step-5 = 检查合并后的说明并完成压缩。选中的更改现在是一个提交，可以推送了。

# Video “Make It Yours”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-themes = 打造你自己的样子
    .search-title = Git GUI 的主题、文字大小和工作空间
    .search-description = 更改文字大小，在 31 款内置主题之间切换，并为每个 GitComet 工作空间设置自己的外观。更改会在你工作时即时生效。
    .description = 调整文字大小，在 GitComet 的内置主题之间切换，并打开另一个有自己外观的工作空间。主题更改会在你工作时立即生效。
    .feature = 了解主题和个性化
    .step-1 = 按 Ctrl+, 打开 Settings，选择 Appearance。
    .step-2 = 调整界面文字大小，让应用读起来更舒适。
    .step-3 = 从本视频中展示的 31 款内置主题中选择。选择主题时，应用会随之更新。
    .step-4 = 按 Ctrl+Shift+R 打开仓库和工作空间切换器，然后选择另一个工作空间。
    .step-5 = 可以看到每个工作空间都保留自己的主题，让两个工作环境更容易区分。

# Video “Borrow Changes, Commit Later”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-apply-changes = 先借用更改，稍后再提交
    .search-title = 从另一个 Git 分支复制文件，无需提交
    .search-description = 从另一个 Git 分支带来选定的文件，而不带来它的提交。GitComet 会暂存它们，让你在提交前先审阅。
    .description = 应用另一个分支中选定的文件，而不带来它的提交。GitComet 会把选中的更改暂存到你当前的分支上，让你在创建提交前先审阅。
    .feature = 了解仓库操作
    .step-1 = 在检出 main 的情况下，把功能分支与 main 对比，查看哪些文件不同。
    .step-2 = 按住 Ctrl 点击你想带过来的已更改文件，其他文件保持未选中。
    .step-3 = 选择 Apply changes。当询问是否提交已应用的更改时，选择 No。
    .step-4 = 回到工作区。选中的更改已暂存在 main 上，并没有创建新的提交。
    .step-5 = 审阅已暂存的差异，按需调整更改，准备好后再提交。

# Video “Diffs You Can Actually Read”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-diffs = 真正看得懂的差异
    .search-title = Git 中的 Markdown、Mermaid 和图片差异
    .search-description = 在 GitComet 中并排审阅渲染后的 Markdown、Mermaid 图、表格和图片更改，也可以切换回源文本。
    .description = 在 GitComet 中审阅渲染后的 Markdown、Mermaid 图、表格和图片更改。并排对比前后版本，需要查看确切编辑时再切换回源文本。
    .feature = 了解差异和预览工具
    .step-1 = 在差异中打开一个已更改的 Markdown 文档。预览会渲染该文档，包括表格和 Mermaid 图。
    .step-2 = 按 Alt+S 并排对比渲染后的前后版本。
    .step-3 = 切换到源文本，查看 Markdown 和图表语法的确切更改。
    .step-4 = 打开已更改的 SVG 图片，并排直观地对比两个版本。

# Video “Diff the Code, Not the Lines”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-difftastic = 对比代码，而不是对比行
    .search-title = Git GUI 内置的 Difftastic 结构化差异
    .search-description = GitComet 内置 Difftastic 结构化差异：看到的是更改的词元而不是整行，并能识别仅格式不同的更改。无需额外安装。
    .description = 用 GitComet 0.3.1 内置的 Difftastic 对比代码结构。查看被包裹的组件中更改了哪些词元，在重新排版的 HTML 中找出一处编辑，并识别仅格式不同的更改。拆分视图和内联视图均可使用，无需额外安装。
    .feature = 了解 GitComet 中的 Difftastic
    .step-1 = 在逐行差异中打开已更改的 TSX 组件。新的包裹层和缩进变化使组件的大部分都被标记为已更改。
    .step-2 = 打开差异查看器的齿轮菜单，在 Diff engine 下选择 Difftastic。现在高亮集中在更改的词元上，未更改的代码依然清晰可读。
    .step-3 = 打开重新排版的 HTML 文件。在一片换行变化中，Difftastic 突出显示了密码最小长度从 8 改为 12。
    .step-4 = 打开重新排版的价格格式化函数。GitComet 报告“No syntactic changes; text differs”，并可用 Show line changes 查看文本编辑。
    .step-5 = 按 Ctrl+, 打开 Settings，选择 Diff，在 Diff engine 下选择 Difftastic，把它设为默认。它在拆分视图和内联视图中都能使用。

# Video “Don’t Miss What’s New, Fetch Automatically”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-auto-fetch = 自动获取，不错过任何新内容
    .search-title = 为每个打开的仓库自动 git fetch
    .search-description = 开启自动获取后，GitComet 会在后台获取每个打开的仓库，新提交会显示在各个标签页上。
    .description = 开启自动获取后，GitComet 会在后台获取每个打开的仓库，新提交会显示在各个标签页上。GitComet 0.3.3 还能让你修正较早的提交说明、隐藏远程仓库、让历史聚焦于某个分支，以及在工作区中打开分支。
    .feature = 了解仓库操作
    .step-1 = 按 Ctrl+, 打开 Settings，选择 Remotes，并开启 Automatically fetch repositories。设置两次获取之间等待多少分钟。
    .step-2 = GitComet 会在后台获取每个打开的仓库，但不会拉取。每个仓库标签页显示传入提交的数量，侧边栏显示 main 落后和领先多少。
    .step-3 = 选择三个提交之前的那个提交，点击 Commit details 中的铅笔图标。修正说明中的错字，按 Ctrl+Enter 更新该提交。
    .step-4 = 右键点击侧边栏中的一个远程仓库，选择 Hide from history graph。它的分支将不再出现在历史中。
    .step-5 = 右键点击一个分支并选择 Focus，只显示它的历史。Stop focus 会恢复完整的图。
    .step-6 = 右键点击一个分支并选择 Open in new worktree，然后按 Enter 添加它。对于已在某个工作区中检出的分支，选择 Open worktree 可直接跳到它的标签页。

# Video “Keep Your Hands on the Keyboard”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-keyboard = 双手不离键盘
    .search-title = Git 键盘快捷键：审阅、暂存和推送
    .search-description = 在 GitComet 0.3.4 中用键盘快捷键审阅提交、逐块暂存更改，并提交和推送。在可搜索的速查表中找到任何快捷键。
    .description = 在 GitComet 0.3.4 中，不碰鼠标就能审阅提交、逐块暂存工作并推送。在可搜索的速查表中按操作或按键查找快捷键，丢弃一行遗留的调试代码，并一次完成提交和推送。
    .feature = 了解键盘工作流
    .step-1 = 按 Ctrl+/ 打开键盘快捷键速查表。按操作或按键搜索，然后按 Esc 关闭它。
    .step-2 = 在图中选择一个提交，按 Enter 打开它的文件。再按 Enter 打开差异，然后用 Down 逐一查看更改。
    .step-3 = 按 Esc 返回到图。按 Up 选择 Uncommitted changes，然后按 Enter 打开你工作中的更改。
    .step-4 = 按 S 暂存带轮廓线的更改块。继续浏览其余的块，暂存你想提交的更改。
    .step-5 = 按 U 丢弃遗留的调试代码行。下一个文件会自动打开；把其中不需要的更改也丢弃。
    .step-6 = 写好提交说明，按 Ctrl+Shift+Enter 一次完成提交和推送。回到图中，可以看到该提交已与 origin 同步。

# Video “Review Pull Requests Without a Browser”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-pro-review = 不用浏览器也能评审拉取请求
    .search-title = 在 Git GUI 中评审并合并拉取请求
    .search-description = 在 GitComet Pro 中评审拉取请求：将文件标记为已审阅，在某一行上评论，批准并合并，全程不用浏览器，还能查看你的编码智能体。
    .description = 在 GitComet Pro 中选取一个拉取请求，在 GitComet 的差异中阅读它，在某一行上评论，批准并合并，全程无需打开浏览器。然后在 History 中查看你的编码智能体，并用你自己的 AI 撰写提交说明。
    .feature = 了解 GitComet Pro 中的评审
    .step-1 = 打开 Explore 并选择 Pull requests。队列会列出等待你评审的拉取请求。选择一个来阅读它的描述和对话，然后选择 Review。
    .step-2 = 拉取请求中更改的文件会在 GitComet 的差异中打开。边读边按 R 将文件标记为已审阅；文件列表会显示已完成多少。
    .step-3 = 选择一行并按 C 发表评论。选择 Save as draft 可把评论保存在你的设备上，直到你完成评审；选择 Comment 则立即发布。
    .step-4 = 选择 Finish review。在所有文件都已审阅、还有一条草稿等待时，选择 Approve and finish。评审结论和草稿会一起发送到代码托管平台；完成评审绝不会触发合并。
    .step-5 = 打开该拉取请求的 Checks 标签页，确认检查已通过，然后直接在 GitComet 中合并它。
    .step-6 = 在 History 中，编码智能体会话显示在它们所涉及的提交旁边，并带有状态。右键点击一个会话，可以把它切换到前台、复制它的恢复命令，或在那里打开终端。
    .step-7 = 暂存一处更改，并使用提交说明框中的火花图标。它的工具提示会说明发送什么内容、由哪家服务商回答；在你开启之前，AI 一直处于关闭状态。

# How long a video is.
# $seconds: a whole number, such as 44.
# origin: ai
video-length = { $seconds } 秒
