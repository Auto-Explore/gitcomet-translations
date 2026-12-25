### Comparison page: https://gitcomet.dev/compare/

# Comparison page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
compare-page = GitComet compared to other Git GUI clients
    .description = Compare GitComet with GitHub Desktop, GitKraken, Sourcetree and KDiff3. See Linux benchmarks and repeat the Chromium test on your own machine.
    .og-title = GitComet vs other Git clients
    .og-description = Compare supported workflows, review tools and measured performance on a large Git repository.
    .breadcrumb = Compare

# Comparison page: the page heading.
compare-heading = GitComet next to the other Git clients

# Comparison page: the introduction under the heading.
compare-intro = Compare desktop platforms, Git workflows and pull request tools. See how we measured GitComet on Chromium and how to repeat the test.

# Comparison page: the small label above the section heading.
# $date: a date, such as 2026-11-30.
compare-benchmark-kicker = Chromium benchmark · { $date }

# Comparison page: the section heading.
compare-benchmark-title = How long does GitComet take to open Chromium?

# Comparison page: the introduction.
# $version: a version, such as v0.3.4.
# $seconds: a measured time in seconds, such as 1.05.
# $count: how many runs were measured.
# $commits: how many commits, already formatted.
# $files: how many files, already formatted.
compare-benchmark-lead = GitComet { $version } loaded history and working tree status in a median <strong>{ $seconds } s</strong> across { $count } launches on Linux. The checkout contained { $commits } commits and { $files } tracked entries.

# Comparison page: a card, its title and its text.
compare-benchmark-what-we-timed = What we timed
    .body = From starting the GitComet process to its active_repo_ready signal. The repository is open, status and the first history page are ready, and foreground operations have finished. Background indexing may still be running.

# Comparison page: a card, its title and its text.
# $range: the shortest and longest time with its unit.
# $residentGiB: an amount of memory, such as 1.05.
compare-benchmark-what-we-measured = What we measured
    .body = Launch times ranged from { $range }. Median resident memory at readiness was { $residentGiB } GiB. This Linux RSS reading includes resident file mappings and shared pages. Peak and private memory can differ.

# Comparison page: a card, its title and its text.
# $cpu: the name of a processor.
# $memoryGiB: a number, such as 125.7.
# $kernel: a version number.
# $git: a version number.
compare-benchmark-test-machine = Test machine
    .body = { $cpu }, { $memoryGiB } GiB visible RAM, Linux { $kernel }, Git { $git }. We used a 1600 × 1000 Xvfb display and a fresh GitComet profile for each launch.

# Comparison page: a note.
compare-benchmark-note = We ran two batches of five launches, each after one uncounted warm-up. We kept the operating system file cache warm. A first launch after a reboot, another GPU or a busy working tree can change the result. See <a class="feature-inline-link" href="/git-gui-for-large-repositories/">how to evaluate your own repository</a>.

# Comparison page: text.
# $count: how many runs were measured.
compare-benchmark-repeat-benchmark-inspect-all = Repeat the benchmark and inspect all { $count } runs

# Comparison page: text.
# $commit: the full id of a commit, in an address.
# $short: the first characters of that id.
# $version: a version, such as v0.3.4.
compare-benchmark-start-full-local-clone = Start with a full local clone of <a href="https://chromium.googlesource.com/chromium/src/+/{ $commit }">Chromium at { $short }</a>. Install GitComet { $version }, Git, Node.js and Xvfb on Linux. Download <a href="/benchmarks/benchmark-chromium.mjs" download>benchmark-chromium.mjs</a> into an empty working directory. Substitute your local clone path in the first command. Keep that clone intact while the test checkout shares its Git objects.

# Comparison page: text.
# $version: a version, such as v0.3.4.
compare-benchmark-run-last-command-twice = Run the last command twice. The script starts the released desktop client with update checks disabled and reads its <a href="https://github.com/Auto-Explore/GitComet/blob/{ $version }/crates/gitcomet-ui-gpui/src/startup_probe.rs">startup probe</a>. It exits each run when the active repository is ready. We take the median of the ten elapsed times and, separately, the ten RSS readings.

# Comparison page: a name for screen readers.
compare-benchmark-chromium-launch-measurements-label = Chromium launch measurements

# Comparison page: the caption of a table of measurements.
# $version: a version, such as v0.3.4.
# $date: a date, such as 2026-11-30.
compare-benchmark-caption = GitComet { $version } on { $date }

# Comparison page: a column heading, for a number.
compare-benchmark-batch = Batch

# Comparison page: a column heading, for a number.
compare-benchmark-run = Run

# Comparison page: a column heading.
compare-benchmark-ready-ms = Ready (ms)

# Comparison page: a column heading. RSS is resident set size, a measure of memory.
compare-benchmark-rss-kib = RSS (KiB)

# Comparison page: the small label above the section heading.
# $date: a year and month, such as 2026-04.
compare-archive-kicker = Archive · { $date }

# Comparison page: the section heading.
compare-archive-title = An earlier test of ten Linux Git clients

# Comparison page: the introduction.
compare-archive-lead = In April 2026 we timed when history became browsable on the same Chromium clone for each client. GitComet and GitFiend tied at about one second. Three clients crashed. These measurements used different versions, a different endpoint and a different memory measure from the test above.

## Side by side

# Comparison page, Side by side section: the small label above the section heading.
compare-per-client-kicker = Side by side

# Comparison page, Side by side section: the section heading.
compare-per-client-title = Compared to a specific client

# Comparison page, Side by side section: a card, its title and its text.
compare-per-client-gitcomet-vs-github-desktop = GitComet vs GitHub Desktop
    .body = Which app to use for Linux, partial commits, checking out pull requests and reviewing across code hosts.

# Comparison page, Side by side section: a card, its title and its text.
compare-per-client-gitcomet-vs-gitkraken = GitComet vs GitKraken
    .body = The best-known cross-platform Git GUI. Where the two differ on speed, licensing and what the free tier covers.

# Comparison page, Side by side section: a card, its title and its text.
compare-per-client-gitcomet-vs-sourcetree = GitComet vs Sourcetree
    .body = The long-standing free client from Atlassian — and the one that has never had a Linux build.

# Comparison page, Side by side section: a card, its title and its text.
compare-per-client-gitcomet-vs-kdiff3 = GitComet vs KDiff3
    .body = For the merge tool specifically. GitComet accepts KDiff3's own arguments, so it can replace it without changing your scripts.

# Comparison page: the section heading.
compare-try-title = Run the test yourself.

# Comparison page: text.
compare-try-point-at-largest-repository = Point it at the largest repository you have. That is the only benchmark that matters to you.
