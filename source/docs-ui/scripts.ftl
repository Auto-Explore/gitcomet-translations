### Words that scripts show while a page is open. Plain text without HTML, and no selection by number:
### the browser receives each one as a finished sentence with places for its variables.

# The button that opens and closes the menu on phones, for screen readers.
script-menu =
    .open = Open navigation menu
    .close = Close navigation menu

# The button that switches between the light and the dark theme, for screen readers.
script-theme =
    .light = Switch to light mode
    .dark = Switch to dark mode

# The search window while it loads, before anything is typed, and when it does not work.
script-search =
    .loading = Loading documentation index...
    .browse = Browse docs
    .nothing-yet = No documentation pages are available yet.
    .failed = Search is temporarily unavailable.
    .section = Docs

# How many pages the search found. `.one` is for a single result and `.many` for more; when the word changes with the number in other ways, write it so that it does not, for example "Results: 3".
# $count: a number, such as 3.
# $query: what the reader typed.
script-search-results =
    .none = No results for "{ $query }".
    .one = { $count } result for "{ $query }".
    .many = { $count } results for "{ $query }".

# The link beside a heading, for screen readers.
# $heading: the heading.
script-heading-link = Link to { $heading }

# The button that copies a code example, and what it says afterwards.
script-copy = Copy
    .label = Copy code
    .copied = Copied
    .failed = Unable to copy. Select the code to copy it.

# A code example, for screen readers.
# $language: the name of its language, such as bash.
script-code = { $language } code

# A wide table, for screen readers.
# $number: its place among the tables of the page, such as 2.
script-table = Table { $number }, scroll horizontally for more columns
