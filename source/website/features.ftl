### Features page: https://gitcomet.dev/features/

# Features page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
features-page = Features | GitComet Git GUI for Linux, macOS, and Windows
    .description = Line-level staging, a rendered commit graph, interactive rebase, Git Flow, assisted conflict resolution, blame and a built-in editor — in one local-first Git GUI.
    .og-title = GitComet features
    .og-description = Line-level staging, interactive rebase, assisted conflict resolution, blame, permalinks, an embedded terminal, and a built-in editor — in one local-first Git GUI.
    .breadcrumb = Features

# Features page: the page heading.
features-heading = Every part of your Git workflow, together

# Features page: the introduction under the heading.
features-intro = GitComet is a desktop Git client written in Rust. It reads your repository directly with <a class="feature-inline-link" href="https://github.com/GitoxideLabs/gitoxide" target="_blank" rel="noreferrer noopener">gitoxide</a>, renders through the GPU, and keeps repository browsing and editing on your own machine. Fetch, pull and push use the remotes you configure.

# Features page: a note.
features-note = Work from the change in front of you: right-click a commit to cherry-pick it, a branch to compare it, or selected diff lines to stage them. Files, stashes and worktrees have their own actions too.

# Features page: a button shown on phones instead of the download button.
features-watch-demos = Watch the demos

## Review

# Features page, Review section: the small label above the section heading.
features-review-kicker = Review

# Features page, Review section: the section heading.
features-review-title = Diffs you can actually read

# Features page, Review section: the introduction.
features-review-lead = Most of the time you spend in a Git client is spent reading changes. GitComet treats the diff as the main view rather than a preview pane.

# Features page, Review section: a card, its title and its text.
features-review-inline-side-by-side = Inline and side-by-side
    .body = Switch layouts with <kbd>Alt</kbd>+<kbd>I</kbd> and <kbd>Alt</kbd>+<kbd>S</kbd>, and step through the changed files with the arrow keys. Scroll sync can be vertical, horizontal, both, or off. Collapse to changed lines only when a file is mostly untouched.

# Features page, Review section: a card, its title and its text.
features-review-every-file-one-view = Every file in one view
    .body = Turn on Scroll through all files to read a whole commit or comparison in one scrolling view instead of opening its files one by one. Each file keeps its own layout and context controls.

# Features page, Review section: a card, its title and its text.
features-review-diff-beside-history = The diff beside the history
    .body = Place the diff above, below or beside the commit graph, at either edge of the window, or in a window of its own on a second display. Each workspace remembers its layout.

# Features page, Review section: a card, its title and its text.
features-review-syntax-highlighting = Syntax highlighting
    .body = Syntax highlighting for programming, configuration and markup languages, in the diff and in the editor views, with comments in italics if you prefer.

# Features page, Review section: a card, its title and its text.
features-review-more-than-plain-text = More than plain text
    .body = Rendered Markdown with common HTML and offline Mermaid diagrams. Compare two versions of an image side by side, by swipe or by transparency. Files encrypted with git-crypt or transcrypt show a readable diff, as <code>git diff</code> does.

# Features page, Review section: a card, its title and its text.
features-review-find-place-long-diff = Find your place in a long diff
    .body = A marker map beside the diff shows where the changes are in the whole file and jumps there on a click. Search a diff with case, whole-word, and regular expression matching, or ignore changes in letter case.

# Features page, Review section: a card, its title and its text.
features-review-own-diff-tool = Your own diff tool
    .body = Right-click a file to open its diff, or a conflict, in the external tool from your Git configuration, such as Meld or KDiff3. GitComet compares temporary copies, so your checkout stays as it is.

# Features page, Review section: the caption of a screenshot.
features-review-side-by-side-caption = Side-by-side diff with syntax and word-level highlighting.

## Staging

# Features page, Staging section: the small label above the section heading.
features-staging-kicker = Staging

# Features page, Staging section: the section heading.
features-staging-title = Commit exactly what you meant to

# Features page, Staging section: the introduction.
features-staging-lead = A commit is easier to review when it contains one idea. GitComet lets you split work apart without rewriting the file.

# Features page, Staging section: a card, its title and its text.
features-staging-file-hunk-single-line = File, hunk, or single line
    .body = Keep a fix separate from the rest of your edits. Right-click a changed line or a selection to stage or unstage just those lines, or choose a whole hunk. The diff gutter works too; <kbd>Space</kbd> stages the current file and jumps to the next one.

# Features page, Staging section: a card, its title and its text.
features-staging-discard-care = Discard with care
    .body = Discard a single hunk instead of the whole file, amend the previous commit, and get a warning before staging a file that still contains conflict markers.

# Features page, Staging section: a card, its title and its text.
features-staging-commit-message-fits = A commit message that fits
    .body = Write the summary and the description in separate fields. A column readout and a tint show when a line runs long, and the description wraps at 72 columns as you type. The Author line shows who Git will record for the commit.

# Features page, Staging section: a card, its title and its text.
features-staging-ignore-without-leaving = Ignore without leaving
    .body = Keep generated files out of your commits. Right-click an untracked file to add its exact name, folder or extension to <code>.gitignore</code>.

## History

# Features page, History section: the small label above the section heading.
features-history-kicker = History

# Features page, History section: the section heading.
features-history-title = History that stays fast when the repository is not small

# Features page, History section: the introduction.
features-history-lead = GitComet draws the first page of history while it continues reading the graph. See <a class="feature-inline-link" href="/git-gui-for-large-repositories/">how to work with large repositories</a> and <a class="feature-inline-link" href="/compare/#benchmark">repeat the Chromium benchmark</a>.

# Features page, History section: a card, its title and its text.
features-history-rendered-commit-graph = Rendered commit graph
    .body = A lane graph drawn on a custom canvas, tuned for repositories with tens of thousands of commits. Commits you have not pushed yet have dashed lanes and hollow dots. Choose which columns you want and highlight the selected commit's chain.

# Features page, History section: a card, its title and its text.
features-history-filter-down-change-want = Filter down to the change you want
    .body = Search across the whole history by commit summary, author or SHA prefix, with case, whole-word and regex options. Focus on selected branches or remotes, hide remotes from the graph, and filter by author or file. Tool and bookkeeping refs are hidden by default, with controls in Settings. See how to <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/history-and-head/#filter-and-inspect-history" target="_blank" rel="noreferrer noopener">filter history</a>.

# Features page, History section: a card, its title and its text.
features-history-compare-anything = Compare anything
    .body = Right-click a commit, branch or tag to compare it with your working tree, or mark it for comparison with another revision. The working-tree comparison updates as you edit. Browse the whole repository as it was at any commit.

## Rewriting

# Features page, Rewriting section: the small label above the section heading.
features-rewriting-kicker = Rewriting

# Features page, Rewriting section: the section heading.
features-rewriting-title = Clean up a branch without writing a rebase todo by hand

# Features page, Rewriting section: the introduction.
features-rewriting-lead = History rewriting is where a GUI earns its place: the operations are easy to describe and easy to get wrong in a terminal.

# Features page, Rewriting section: a card, its title and its text.
features-rewriting-interactive-rebase = Interactive rebase
    .body = Start an interactive rebase from a commit's right-click menu. Drag commits to reorder them, then pick, reword, squash, fixup, or drop. Autosquash groups <code>fixup!</code> and <code>squash!</code> commits the same way Git does.

# Features page, Rewriting section: a card, its title and its text.
features-rewriting-edit-commit-message = Edit a commit message
    .body = Click the pencil in commit details to edit its message, then choose Update commit. GitComet asks for confirmation when the commit is already on the upstream. Learn how to <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/reviewing-changes/#edit-a-commit-message" target="_blank" rel="noreferrer noopener">edit a commit message</a> and when rewriting is available.

# Features page, Rewriting section: a card, its title and its text.
features-rewriting-cherry-pick-squash = Cherry-pick and squash
    .body = Bring one change onto your current branch without merging the whole branch: right-click its commit and choose Cherry-pick. Select multiple commits for an interactive cherry-pick, or squash a contiguous range with a live message preview.

# Features page, Rewriting section: a card, its title and its text.
features-rewriting-get-back-out-again = Get back out again
    .body = Reset soft, mixed, or hard, and abort an in-progress merge, rebase, or cherry-pick. GitComet shows which sequencer state the repository is in.

## Repository

# Features page, Repository section: the small label above the section heading.
features-repository-kicker = Repository

# Features page, Repository section: the section heading.
features-repository-title = The rest of Git, not just the parts that are easy to draw

# Features page, Repository section: a card, its title and its text.
features-repository-branches-remotes-tags = Branches, remotes, and tags
    .body = Compare a branch before bringing it into your work. Right-click it in the sidebar to compare, merge, squash or rebase. Fast-forward or push a branch without checking it out. Manage upstreams and remote URLs, prune merged branches, and create lightweight or annotated tags.

# Features page, Repository section: a card, its title and its text.
features-repository-git-flow = Git Flow
    .body = Start, finish and update feature, release and hotfix branches, with nothing to install. GitComet works on repositories set up by git-flow AVH, git-flow-next or Sourcetree, previews conflicts before a command runs, and offers Undo after a finish. See the <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/branch/#git-flow" target="_blank" rel="noreferrer noopener">Git Flow guide</a>.

# Features page, Repository section: a card, its title and its text.
features-repository-worktrees = Worktrees
    .body = Open a branch straight into a new worktree from its context menu. Open worktrees of one repository share a tab group, and the sidebar sorts them by activity, branch or folder. Removing a worktree keeps its branch unless you choose to delete it. See the <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/worktree/#linked-worktrees" target="_blank" rel="noreferrer noopener">linked worktree guide</a>.

# Features page, Repository section: a card, its title and its text.
features-repository-submodules = Submodules
    .body = Submodules show a diff summary and inline diffs, and any submodule command asks for trust before it runs. After a checkout, pull or merge, each submodule moves to the commit its parent records. A push stops when it would publish a submodule commit that is missing from the submodule remote. Read how GitComet <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/submodules/#keep-submodules-in-step-with-the-parent" target="_blank" rel="noreferrer noopener">keeps submodules in step</a>.

# Features page, Repository section: a card, its title and its text.
features-repository-stashes-patches = Stashes and patches
    .body = Set unfinished work aside: everything, or only the files, hunks and lines you check. Right-click a saved stash to apply, pop or drop it. Export one commit or a series as a patch file, or apply a patch to the index or the working tree.

# Features page, Repository section: a card, its title and its text.
features-repository-push-pull-way-want = Push and pull the way you want
    .body = Pull as merge, rebase, fast-forward only, or fast-forward if possible, from the upstream or from another remote branch. Push only part of a branch with Push up to here, force push with lease, and see how far ahead or behind the upstream you are.

# Features page, Repository section: a card, its title and its text.
features-repository-commit-amend-skip-hooks = Commit, amend and skip hooks
    .body = Commit or Commit &amp; Push from the message box, tick Amend to replace the last commit, or tick Skip hooks to leave out <code>pre-commit</code>, <code>commit-msg</code> and <code>pre-push</code> for one window. Git LFS content is still uploaded before the push. Read about <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/#amend-and-skip-hooks" target="_blank" rel="noreferrer noopener">amending and skipping hooks</a>.

# Features page, Repository section: a card, its title and its text.
features-repository-automatic-fetch = Automatic fetch
    .body = Enable background fetching in Global Settings → Remotes to keep open repositories current. Every tab shows how many commits wait to be pulled or pushed; the Pull menu shows fetch status. You decide when to integrate the changes. See <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/fetch-pull-and-push/#automatic-fetch" target="_blank" rel="noreferrer noopener">automatic fetch settings and status</a>.

# Features page, Repository section: a card, its title and its text.
features-repository-bare-repositories = Bare repositories
    .body = Browse committed files and history, fetch and push, and manage linked worktrees in a bare repository. The Git Bare badge explains which actions need a working tree. Read about <a class="feature-inline-link" href="https://docs.gitcomet.dev/getting-started/git-concepts/repository/#bare-repositories" target="_blank" rel="noreferrer noopener">bare repository support and conversion</a>.

# Features page, Repository section: a card, its title and its text.
features-repository-clone-progress-can-cancel = Clone with progress you can cancel
    .body = Cloning reports live progress and can be aborted. Credential, SSH passphrase, and host-verification prompts appear in the app instead of a hidden terminal.

# Features page, Repository section: a card, its title and its text.
features-repository-git-lfs-git-annex = Git LFS and git-annex
    .body = See large-file status and content in diffs. Download, track and lock LFS files, or get, copy and move annexed content between repositories and special remotes. Install <code>git-lfs</code> or <code>git-annex</code> to use their commands. See the <a class="feature-inline-link" href="https://github.com/Auto-Explore/GitComet/blob/main/docs/git-lfs.md" target="_blank" rel="noreferrer noopener">LFS guide</a> and <a class="feature-inline-link" href="https://github.com/Auto-Explore/GitComet/blob/main/docs/git-annex.md" target="_blank" rel="noreferrer noopener">git-annex guide</a>.

# Features page, Repository section: a card, its title and its text.
features-repository-blame-reads-like-history = Blame that reads like history
    .body = Annotate any file at any revision. Lines are shaded by recency, uncommitted lines are marked as staged or unstaged, and any line jumps to the commit that introduced it.

# Features page, Repository section: the caption of a screenshot.
features-repository-blame-shaded-by-caption = Blame, shaded by how recently each line changed.

## Workflow

# Features page, Workflow section: the small label above the section heading.
features-workflow-kicker = Workflow

# Features page, Workflow section: the section heading.
features-workflow-title = Fewer reasons to leave the window

# Features page, Workflow section: a card, its title and its text.
features-workflow-edit-files-place = Edit files in place
    .body = A built-in editor with syntax highlighting and optional autosave. Press <kbd>Alt</kbd>+<kbd>E</kbd>, fix the typo you just spotted in the diff, save, and stage it.

# Features page, Workflow section: a card, its title and its text.
features-workflow-embedded-terminal = Embedded terminal
    .body = A real shell inside the panel for the commands no GUI should try to replace. Your external terminal and code editor are one shortcut away when you prefer them.

# Features page, Workflow section: a card, its title and its text.
features-workflow-command-palette = Command palette
    .body = <kbd>Ctrl</kbd>+<kbd>P</kbd> reaches more than 100 commands by name. Back and Forward follow one timeline per window, across repository tabs and views. Pinned and recent repositories, and session restore on launch.

# Features page, Workflow section: a card, its title and its text.
features-workflow-keyboard-first = Keyboard first
    .body = Fetch, push, pull, stage all, switch branch or toggle the sidebar and terminal without the mouse, and move between the graph, file list and diff with <kbd>F6</kbd>. Press <kbd>Ctrl</kbd>+<kbd>/</kbd> for a cheat sheet of every shortcut. See the <a class="feature-inline-link" href="https://docs.gitcomet.dev/keyboard-shortcuts/" target="_blank" rel="noreferrer noopener">keyboard shortcut reference</a>.

# Features page, Workflow section: a card, its title and its text.
features-workflow-workspaces-windows = Workspaces and windows
    .body = Group repositories into saved workspaces, move repository tabs between windows, and give each workspace its own theme. Give a repository a display name without renaming its folder. Repository preferences stay in sync across linked worktrees.

# Features page, Workflow section: a card, its title and its text.
features-workflow-files-documents = Files and documents
    .body = Right-click a file or folder in the Files sidebar to rename, copy or move it, with clipboard support and Undo/Redo. Create files in place, open recent documents and edit files outside a repository from the Documents button.

# Features page, Workflow section: the caption of a screenshot.
features-workflow-two-saved-workspaces-caption = Two saved workspaces, each with its own window and theme.

## Customization

# Features page, Customization section: the small label above the section heading.
features-customization-kicker = Customization

# Features page, Customization section: the section heading.
features-customization-title = Make it look and behave the way you want

# Features page, Customization section: a card, its title and its text.
features-customization-themes-including-own = Themes, including your own
    .body = Built-in dark and light themes, plus an automatic mode that follows your operating system and switches live. Choose a theme in Global Settings → Appearance or override it per workspace. Add custom themes as JSON bundles. See the <a class="feature-inline-link" href="https://docs.gitcomet.dev/themes/" target="_blank" rel="noreferrer noopener">theme guide</a>.

# Features page, Customization section: a card, its title and its text.
features-customization-typography-scale = Typography and scale
    .body = Pick your interface font and your editor font separately from the fonts installed on your system, toggle ligatures, and scale the whole interface without touching your display settings.

# Features page, Customization section: a card, its title and its text.
features-customization-sidebar-order = A sidebar in your order
    .body = Show, hide and reorder the sidebar's sections in Global Settings → Sidebar. Click a row for its details and actions, and fold the sections you are not using.

# Features page, Customization section: a card, its title and its text.
features-customization-links-back-forge = Links back to your forge
    .body = Copy a permalink to a commit or a file for GitHub, GitLab, Bitbucket, Azure DevOps, Gitea, Codeberg, Forgejo, and AWS CodeCommit. Commit hashes and URLs inside commit messages are clickable.

# Features page, Customization section: the name of an image carousel for screen readers and its caption.
features-customization-gitcomet-theme-examples = GitComet theme examples
    .caption = The same view in four built-in themes: GitComet Dark, GitComet Light, Tokyo Night and Sunset Veil. Any of them expands to full size.

## Platform

# Features page, Platform section: the small label above the section heading.
features-platform-kicker = Platform

# Features page, Platform section: the section heading.
features-platform-title = Native on all three, including ARM

# Features page, Platform section: a card, its title and its text.
features-platform-windows = Windows
    .body = A signed MSI installer and a portable build, on x86-64 and ARM64. Also on the Microsoft Store.

# Features page, Platform section: a card, its title and its text.
features-platform-macos = macOS
    .body = A notarized disk image on Apple silicon and Intel, or <code>brew install --cask gitcomet</code>.

# Features page, Platform section: a card, its title and its text.
features-platform-linux = Linux
    .body = apt, AUR, Gentoo GURU, Nixpkgs, Homebrew, AppImage, .deb and Fedora RPM packages, on x86-64 and ARM64. Wayland with an automatic X11 fallback, and WSLg.

# Features page, Platform section: a note.
features-platform-note = GitComet needs a local Git installation of 2.53 or newer. It is licensed under the AGPL-3.0, and the workspace forbids <code>unsafe</code> Rust code outright.

# Features page: the section heading.
features-try-title = Try it on your largest repository.

# Features page: text.
features-try-one-tells-whether-git = That is the one that tells you whether a Git client is worth keeping.
