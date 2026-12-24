# The button that opens and closes the menu on phones, for screen readers.
# origin: ai
script-menu =
    .open = नेविगेशन मेन्यू खोलें
    .close = नेविगेशन मेन्यू बंद करें

# The button that switches between the light and the dark theme, for screen readers.
# origin: ai
script-theme =
    .light = लाइट मोड पर जाएँ
    .dark = डार्क मोड पर जाएँ

# The search window while it loads, before anything is typed, and when it does not work.
# origin: ai
script-search =
    .loading = Documentation का index लोड हो रहा है...
    .browse = Docs देखें
    .nothing-yet = अभी कोई documentation पेज उपलब्ध नहीं है।
    .failed = खोज अभी उपलब्ध नहीं है।
    .section = Docs

# How many pages the search found. `.one` is for a single result and `.many` for more; when the word changes with the number in other ways, write it so that it does not, for example "Results: 3".
# $count: a number, such as 3.
# $query: what the reader typed.
# origin: ai
script-search-results =
    .none = "{ $query }" के लिए कोई नतीजा नहीं मिला।
    .one = "{ $query }" के लिए { $count } नतीजा।
    .many = "{ $query }" के लिए { $count } नतीजे।

# The link beside a heading, for screen readers.
# $heading: the heading.
# origin: ai
script-heading-link = { $heading } का लिंक

# The button that copies a code example, and what it says afterwards.
# origin: ai
script-copy = कॉपी करें
    .label = कोड कॉपी करें
    .copied = कॉपी हो गया
    .failed = कॉपी नहीं हो सका। कोड चुनकर उसे कॉपी करें।

# A code example, for screen readers.
# $language: the name of its language, such as bash.
# origin: ai
script-code = { $language } कोड

# A wide table, for screen readers.
# $number: its place among the tables of the page, such as 2.
# origin: ai
script-table = तालिका { $number }, और कॉलम देखने के लिए आड़ा स्क्रॉल करें
