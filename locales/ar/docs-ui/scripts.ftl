# The button that opens and closes the menu on phones, for screen readers.
# origin: ai
script-menu =
    .open = فتح قائمة التنقل
    .close = إغلاق قائمة التنقل

# The button that switches between the light and the dark theme, for screen readers.
# origin: ai
script-theme =
    .light = الانتقال إلى الوضع الفاتح
    .dark = الانتقال إلى الوضع الداكن

# The search window while it loads, before anything is typed, and when it does not work.
# origin: ai
script-search =
    .loading = جارٍ تحميل فهرس التوثيق...
    .browse = تصفّح التوثيق
    .nothing-yet = لا توجد صفحات توثيق متاحة بعد.
    .failed = البحث غير متاح مؤقتًا.
    .section = التوثيق

# How many pages the search found. `.one` is for a single result and `.many` for more; when the word changes with the number in other ways, write it so that it does not, for example "Results: 3".
# $count: a number, such as 3.
# $query: what the reader typed.
# origin: ai
script-search-results =
    .none = لا نتائج عن «{ $query }».
    .one = عدد النتائج عن «{ $query }»: { $count }.
    .many = عدد النتائج عن «{ $query }»: { $count }.

# The link beside a heading, for screen readers.
# $heading: the heading.
# origin: ai
script-heading-link = رابط إلى { $heading }

# The button that copies a code example, and what it says afterwards.
# origin: ai
script-copy = نسخ
    .label = نسخ الشيفرة
    .copied = تم النسخ
    .failed = تعذّر النسخ. يمكن تحديد الشيفرة لنسخها.

# A code example, for screen readers.
# $language: the name of its language, such as bash.
# origin: ai
script-code = شيفرة { $language }

# A wide table, for screen readers.
# $number: its place among the tables of the page, such as 2.
# origin: ai
script-table = الجدول { $number }، التمرير أفقيًا يعرض مزيدًا من الأعمدة
