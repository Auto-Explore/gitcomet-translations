### The documentation site's own text: everything around the pages.
### Messages may contain inline HTML tags. Keep every tag and its attributes as they are.

# The name of the site. It ends the title of every page in search results and browser tabs.
ui-name = GitComet Docs
    .description = Documentation for GitComet, the fast open source Git GUI for Linux, macOS, and Windows.

# What the picture shows that social networks display for a link to the documentation.
ui-social-image = GitComet product preview
    .pro = GitComet Pro Documentation in gold beside the pull request review interface. Setup, review, forges and single sign-on.

## The banner and the header at the top of every page.

# The announcement above the header: a small badge, a sentence and a button. Phones show the short button.
ui-banner = GitComet Pro is out now
    .badge = New
    .button = Explore GitComet Pro
    .button-short = Explore

# The first link on the page. Keyboard users jump over the header with it.
ui-skip = Skip to content

# The logo. After the name GitComet, the word that says that this is the documentation, and what the link does.
ui-brand = Docs
    .label = GitComet docs home

# What screen readers call the main menu.
ui-menu = Primary

# The buttons in the header. `.theme` is what screen readers say before the page has loaded.
ui-header = Search
    .theme = Switch color theme
    .theme-phone = Theme mode
    .download = Download
    .homepage = Homepage

# Phones and tablets: the two buttons below the header that open the list of pages and the list of headings.
ui-phone =
    .pages = Browse docs
    .headings = On this page

# The button that lists the languages of this page, for screen readers. The name of the current language follows.
ui-languages = Language

## Around a page.

# What screen readers call the switch between the documentation of GitComet and of GitComet Pro.
ui-product = Product

# What screen readers call the list of pages, for GitComet and for GitComet Pro.
ui-pages = Documentation
    .pro = GitComet Pro documentation

# The button that opens and closes a group of pages in the list, for screen readers.
# $title: the name of the group, such as Installation.
ui-pages-toggle = Toggle { $title } section

# Below the list of GitComet Pro pages: a link to its release notes.
ui-pro-changelog = Pro changelog

# What screen readers call the path from the home page to this page.
ui-breadcrumb = Breadcrumb

# Below the title of a page: the version it was last checked against.
# $version: a version number, such as 0.4.0.
ui-reviewed = Reviewed against GitComet { $version }
    .pro = Reviewed against GitComet Pro { $version }

# The heading of the list of headings on the page.
ui-headings = On this page

## The note at the top of every translated page. It never appears on English pages.

# What screen readers call the note.
ui-translated-label = About this translation

# How the page was made: by AI only, by AI and then changed by people, or by AI and then reviewed by a person who speaks the language.
ui-translated = This page was translated from English using AI and may contain mistakes.
    .edited = This page was translated from English using AI and improved by people. It may contain mistakes.
    .reviewed = This page was translated from English using AI and reviewed by a person.

# After the note, when the English page changed after it was translated.
ui-translated-behind = The English page has changed since this translation.

# The links in the note: the same page in English, a form that reports a mistake, and the file with the text on GitHub.
ui-translated-links =
    .original = English original
    .report = Report a translation issue
    .edit = Edit on GitHub

# A small label after a link on a translated page, when the linked page exists only in English. Write the name of the English language.
ui-in-english = English

## The search window.

# The heading of the search window with a small line above it, and what screen readers call its parts.
ui-search = Search
    .above = Documentation
    .close = Close search
    .field = Search documentation
    .keys = Search keyboard shortcuts

# The empty search field.
ui-search-hint = Search installation, shortcuts, themes...

# What the keys do: move through the results with the arrows, open one with Enter, close the window with Esc. `.enter` is what screen readers call the Enter key.
ui-search-keys =
    .move = move
    .open = open
    .close = close
    .enter = Enter

# Below the search field before anything is typed.
ui-search-start = Browse the docs or start typing to filter results.

## The footer and the cookie window.

# The company behind GitComet, the copyright line and the badge that leads to the Microsoft Store.
ui-footer = GitComet is developed by AutoExplore, a company dedicated to building tools that help software teams to deliver high-quality software faster.
    .copyright = Copyright &copy; 2026 AutoExplore Oy.<br />All rights reserved.
    .store = Get GitComet from Microsoft Store
    .store-badge = Get it from Microsoft Store
    .links = Footer links

# The headings above the groups of links.
ui-footer-headings =
    .product = Product
    .community = Community
    .legal = Legal

# Links to pages of gitcomet.dev, in the footer.
ui-footer-product =
    .features = Features
    .merge-tool = Merge tool
    .changelog = Changelog
    .compare = Compare
    .editions = Editions

# Links about GitComet Pro, in the footer.
ui-footer-pro =
    .docs = Pro docs
    .pricing = Pricing
    .licence = Pro licence

# Links to places where people meet, in the footer. OSS means open source software.
ui-footer-community =
    .discussions = Discussions
    .sponsor = Sponsor OSS
    .press = Press kit

# Links to legal pages in English, in the footer.
ui-footer-legal =
    .terms = Terms of Service
    .privacy = Privacy Policy
    .security = Security
    .subprocessors = Subprocessors
    .accessibility = Accessibility
    .license = License

# The last line of the page: a sentence about cookies, a link and a button.
ui-cookies = We use cookies to analyze site traffic.
    .policy = Read our privacy policy
    .settings = Cookie settings

# After the name GitComet at the end of the page.
ui-footer-documentation = Documentation

# The cookie window: a question with two buttons, and what screen readers call it. It starts with the sentence about cookies above.
# $url: the address of the cookie policy.
ui-cookies-question = <a href="{ $url }" class="cookie-link">Read our cookie policy</a> for more details.
    .label = Cookie preferences
    .reject = Reject
    .accept = Accept
