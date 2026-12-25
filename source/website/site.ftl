### Shared by every page: the header, the footer, the player, the newsletter form and the cookie prompt

# The browser title and the description for search engines of a page that has none of its own.
site-page = GitComet | Fast Open Source Git GUI for Linux, macOS, and Windows
    .description = GitComet is a fast, open source Git GUI in Rust with powerful diff and merge tooling for Linux, macOS, and Windows.

# The description of the picture shown when a page is shared, and of the one for GitComet Pro. The words in the picture are English.
site-social-image =
    .free = GitComet 0.3.0 commit history beside the words Every change. In clear view.
    .pro = GitComet Pro pull request review beside the words Review every pull request from your desktop, with a gold PRO badge.

# For search engines: what GitComet needs.
site-requirements = Git 2.53 or newer

## Translated pages

# A note at the top of every translated page. English pages do not show it.
site-translated = This page was translated from English using AI and may contain mistakes.

# In that note: a link to the same page in English.
site-translated-original = English original

# In that note: a link to a form for reporting a mistake.
site-translated-report = Report a translation issue

# In that note: a link to the text of this page on GitHub, where anyone can suggest a better translation.
site-translated-edit = Edit on GitHub

# In that note: its name for screen readers.
site-translated-label = About this translation

# After a link to a page that exists only in English.
site-in-english = English

# The name of the language menu for screen readers.
site-languages = Languages

## Header

# A link for keyboard users, before everything else on the page.
site-skip = Skip to content

# The name of the logo link for screen readers.
site-brand = GitComet home
    .logo = GitComet logo

# The name of the main menu for screen readers.
site-menu = Main

# Main menu and footer.
site-features = Features

# Main menu and footer.
site-videos = Videos

# Main menu and footer: the page about resolving merge conflicts.
site-merge-tool = Merge tool

# Main menu and footer: the page that compares GitComet with other Git clients.
site-compare = Compare

# Main menu on phones: the installers for computers.
site-desktop-downloads = Desktop downloads

# Main menu and footer.
site-changelog = Changelog

# Main menu: the documentation.
site-docs = Docs

# Main menu: the account pages for GitComet Pro.
site-pro-portal = Pro portal

## Release banner, above the header

# A small label before the headline.
banner-badge = New

# The headline.
banner-headline = GitComet Pro is out now

# The link after the headline, and its short form on phones.
banner-link = Explore GitComet Pro
    .short = Explore

## Links and buttons used on several pages

# The breadcrumb's name for screen readers.
site-breadcrumb = Breadcrumb

# The first step of a breadcrumb: the home page.
site-home = Home

# The small label above a list of questions.
site-faq = FAQ

# A button: get the installer.
site-download = Download

# A button and a page heading: get the installer.
site-download-gitcomet = Download GitComet

# The same button once the site knows the reader's operating system.
site-download-for =
    .windows = Download for Windows
    .linux = Download for Linux
    .macos = Download for macOS

# A button.
site-view-on-github = View on GitHub

# A button.
site-see-all-features = See all features

# A button to the page that compares GitComet with other Git clients.
site-all-comparisons = All comparisons

# A button to the prices.
site-get-pro = Get GitComet Pro

# A button.
site-see-merge-tool = See the merge tool

# A button to the page about Git clients on Linux.
site-linux-clients = Git GUI clients on Linux

# A link to a video.
site-watch-on-youtube = Watch on YouTube ↗

## Video player

# In place of a video, in a browser that cannot play it.
# $url: the address of the video file.
player-unsupported = Your browser does not support embedded videos. <a href="{ $url }">Download this GitComet feature video</a>.

# The button that starts a video.
player-watch = Watch video

# The same button for screen readers.
# $name: the name of the video.
player-watch-label = Watch video: { $name }

# A link under a video, to its own page.
player-walkthrough = Watch with the written walkthrough

# The title of the written steps under a video.
player-steps = Steps shown in the video

## Pictures

# The name of a row of pictures for screen readers.
# $label: what the pictures show.
# $count: how many pictures there are.
pictures-label = { $label }, { $count } images

## Blocks of commands with a Copy button

# The block's name for screen readers.
# $what: what the block is, such as “Homebrew install command”.
commands-label = GitComet { $what }

# What the block is, when it has only a title.
# $title: the block's title, such as “Fedora RPM · x64”.
commands-default = { $title } commands

# The button.
commands-copy = Copy

# The button's name for screen readers.
# $what: what it copies, such as “Homebrew install command”.
commands-copy-label = Copy { $what }

## Benchmark table

# The table's name for screen readers.
benchmark-label = Benchmark results, scrollable

# The table's caption.
# $repository: the name of a repository, such as Chromium.
# $platform: an operating system and its version.
# $hardware: a processor and an amount of memory.
# $date: a year and month, such as 2026-04.
benchmark-caption = Time and peak memory opening the { $repository } repository on { $platform }, { $hardware }. Measured { $date } at the versions shown.

# A column heading: the name of a Git client.
benchmark-client = Client

# A column heading.
benchmark-version = Version

# A column heading.
benchmark-time = Time to open

# A column heading.
benchmark-memory = Memory

# In the table, in place of a time or an amount of memory: the program crashed.
benchmark-crashed = crashed

# In the table: a program that needs a second program, which builds an index.
# $memory: an amount of memory, such as 2.5GB.
# $indexer: an amount of memory, such as 1.5GB.
benchmark-with-indexer = { $memory } + { $indexer } indexer

## Newsletter form

# The small label above the section heading.
newsletter-kicker = Newsletter

# The section heading.
newsletter-title = Stay in the GitComet loop

# The introduction.
newsletter-lead = Get GitComet newsletters, product updates and occasional campaigns in your inbox.

# The form's name for screen readers.
newsletter-gitcomet-newsletter-label = GitComet newsletter

# The label of a field.
newsletter-email-address = Email address

# An example inside that field while it is empty.
newsletter-example-com = you@example.com

# The button.
newsletter-subscribe = Subscribe

# The label of a second field, shown after someone subscribed.
newsletter-comments-feedback-questions-optional = Comments, feedback, or questions (optional)

# The button beside that second field.
newsletter-send-feedback = Send feedback

# Under the form. AutoExplore Oy is the company's name.
newsletter-by-subscribing-agree-receive = By subscribing, you agree to receive these emails from AutoExplore Oy. Unsubscribe anytime by <a class="feature-inline-link" href="mailto:gitcomet@gitcomet.dev?subject=Unsubscribe%20from%20GitComet%20emails">emailing us</a>. <a class="feature-inline-link" href="/privacy/#email-updates-and-support">Privacy policy</a>.

# In place of the form's answer when the browser runs no scripts.
newsletter-enable-javascript-subscribe-using = Enable JavaScript to subscribe using this form.

## Cookie prompt

# The prompt's name for screen readers.
cookies-label = Cookie preferences

# The question.
cookies-question = Allow analytics cookies?

# A link after the question, to the part of the privacy policy about cookies.
cookies-policy = Cookie policy

# A button.
cookies-reject = Reject

# A button.
cookies-accept = Accept

# A button that closes the prompt without an answer.
cookies-close = Close

## Footer

# The name of the footer's links for screen readers.
footer-links = Footer links

# Who makes GitComet.
footer-about = GitComet is developed by AutoExplore, a company dedicated to building tools that help software teams to deliver high-quality software faster.

# Beside a Finnish flag.
footer-made-in = Made in Finland

# Under the company's name.
footer-copyright = Copyright &copy; 2026 AutoExplore Oy.<br />All rights reserved.

# The Microsoft Store badge, and its link for screen readers. The badge itself is English.
footer-store = Get GitComet from Microsoft Store
    .badge = Get it from Microsoft Store

# A column of links.
footer-product = Product

# A column of links.
footer-community = Community

# A column of links.
footer-legal = Legal

# A link to the page about Git clients on Linux.
footer-linux = Git GUIs on Linux

# A link to the changelog of GitComet Pro.
footer-pro-changelog = Pro changelog

# A link to the account pages for GitComet Pro.
footer-pro-portal = GitComet Pro portal

# A link to the performance measurements.
footer-benchmarks = Benchmarks

# A link to the newsletter form.
footer-newsletter = Newsletter

# A link to the video channel.
footer-youtube = YouTube videos

# A link to the discussions on GitHub.
footer-discussions = Discussions

# A link to the page where people support the open source edition with money.
footer-sponsor = Sponsor OSS

# A link to the page about the launch of GitComet Pro.
footer-pro-launch = GitComet Pro launch

# A link to a discount page.
footer-pro-holidays = Pro holiday offer

# A link to pictures and texts for journalists.
footer-press = Press kit

# A link to a legal document.
footer-terms = Terms of Service

# A link to a legal document.
footer-privacy = Privacy Policy

# A link to a legal document.
footer-security = Security

# A link to a legal document: the companies that process data for us.
footer-subprocessors = Subprocessors

# A link to a legal document.
footer-accessibility = Accessibility

# A link to the licence of the open source edition.
footer-licence = License

# The bottom row.
footer-cookies = We use cookies to analyze site traffic. <a href="/privacy/" class="site-footer-link">Read our privacy policy</a>

# A button in the bottom row.
footer-cookie-settings = Cookie settings
