### Large repositories page: https://gitcomet.dev/git-gui-for-large-repositories/

# Large repositories page: the browser title, the description for search engines and the page's name in the breadcrumb.
large-repositories-page = Git GUI for large repositories and monorepos | GitComet
    .description = See GitComet load Chromium history, filter commits and review large diffs. Compare startup, status and memory on your own monorepo.
    .breadcrumb = Large repositories

# Large repositories page: the page heading.
large-repositories-heading = A Git GUI for large repositories and monorepos

# Large repositories page: the introduction under the heading.
large-repositories-intro = GitComet loads history in pages so you can start browsing the latest commits while background work continues. Filter the graph to one branch, author or file and review just the changes you need.

# Large repositories page: a button.
large-repositories-watch-history-search = Watch history search

# Large repositories page: the small label above the section heading.
# $date: a date, such as 2026-11-30.
large-repositories-chromium-kicker = Chromium · { $date }

# Large repositories page: the section heading.
# $seconds: a measured time in seconds, such as 1.05.
large-repositories-chromium-title = { $seconds } s to history and status on Linux

# Large repositories page: the introduction.
# $version: a version, such as v0.3.4.
# $commits: how many commits, already formatted.
# $files: how many files, already formatted.
# $count: how many runs were measured.
# $seconds: a measured time in seconds, such as 1.05.
# $residentGiB: an amount of memory, such as 1.05.
large-repositories-chromium-lead = GitComet { $version } opened a Chromium checkout with { $commits } commits and { $files } tracked entries. The median across { $count } warm-cache launches was { $seconds } s, with median resident memory of { $residentGiB } GiB at readiness. <a class="feature-inline-link" href="/compare/#benchmark">See the hardware, raw samples and benchmark script</a>.

# Large repositories page: the caption of a screenshot.
large-repositories-chromium-filtering-commit-graph-caption = Filtering the commit graph by author in a sample repository.

## On your machine

# Large repositories page, On your machine section: the small label above the section heading.
large-repositories-evaluate-kicker = On your machine

# Large repositories page, On your machine section: the section heading.
large-repositories-evaluate-title = Test the parts of your workflow that take time

# Large repositories page, On your machine section: the introduction.
large-repositories-evaluate-lead = Use the same checkout and branch in each Git client. Start with a clean working tree, then repeat with your usual local changes. Record the first launch separately from repeat launches.

# Large repositories page, On your machine section: a card, its title and its text.
large-repositories-evaluate-find-older-commit = Find an older commit
    .body = Pick a change you remember. Search by summary or SHA prefix. Then <a href="https://docs.gitcomet.dev/getting-started/git-concepts/history-and-head/#filter-and-inspect-history">filter history by file</a> to follow the change back to its author.

# Large repositories page, On your machine section: a card, its title and its text.
large-repositories-evaluate-refresh-working-tree = Refresh the working tree
    .body = Edit one tracked file and return to the client. Check when it appears as modified. Repeat after a typical build so generated files and untracked paths are part of the test.

# Large repositories page, On your machine section: a card, its title and its text.
large-repositories-evaluate-review-large-diff = Review a large diff
    .body = Choose the same multi-file commit in each client. Open its largest text file, switch between files and compare the <a href="/features/#review">diff views</a>. A fast first history page tells you little about this step.

# Large repositories page, On your machine section: a card, its title and its text.
large-repositories-evaluate-separate-work-progress = Separate work in progress
    .body = Open a second branch in a <a href="https://docs.gitcomet.dev/getting-started/git-concepts/worktree/#linked-worktrees">linked worktree</a> for a review. Your unfinished edits stay in the first working tree.

# Large repositories page, On your machine section: a card, its title and its text.
large-repositories-evaluate-check-memory-over-time = Check memory over time
    .body = Note process memory when the history first appears, after background work settles and after opening several large diffs. Use the same memory measure in both clients.

# Large repositories page, On your machine section: a card, its title and its text.
large-repositories-evaluate-include-large-assets = Include large assets
    .body = If your repository uses <a href="/features/#repository">Git LFS or git-annex</a>, check which files are already local. Measure the first remote transfer separately from viewing a local copy.

## Questions

# Large repositories page, Questions section: the heading above the questions.
large-repositories-questions-title = Questions about large Git repositories

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
large-repositories-question-does-gitcomet-need-entire = Does GitComet need the entire history before I can start browsing?
    .answer = No. GitComet loads history in pages. The first page can be ready while background work continues. Finding an old commit or opening a large diff is a separate operation.

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
large-repositories-question-can-i-narrow-monorepo = Can I narrow a monorepo to just my team's changes?
    .answer = Filter the history by branch, author or file, or search for a summary or SHA prefix. Filters change the view and leave your checkout and branch history intact.

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
large-repositories-question-does-free-client-support = Does the free client support Git LFS and git-annex?
    .answer = Yes. Install the respective command-line tool to use Git LFS downloads, locks and tracking or git-annex transfers and special remotes in the free client.
