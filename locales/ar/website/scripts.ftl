# The button that opens and closes the menu on phones, for screen readers.
# origin: ai
script-menu =
    .open = فتح القائمة
    .close = إغلاق القائمة

# The button that switches between the light and the dark theme, for screen readers.
# origin: ai
script-theme =
    .light = التبديل إلى المظهر الفاتح
    .dark = التبديل إلى المظهر الداكن

# Home page, Community goal section: the heading while the goal is open and once it is reached, and a badge close to the goal and once it is reached.
# $goal: how many GitHub stars we hope for, such as 1,000.
# origin: ai
script-stars =
    .open = ساعدونا في الوصول إلى { $goal } نجمة على GitHub
    .reached = { $goal } نجمة والعدد في ازدياد. شكرًا لكم!
    .almost = اقتربنا من الهدف!
    .complete = تحقق الهدف!

# Newsletter form: what the form answers.
# origin: ai
script-newsletter =
    .invalid = يلزم إدخال عنوان بريد إلكتروني صالح للاشتراك.
    .failed = تعذّر الإرسال الآن. يُرجى المحاولة مرة أخرى.
    .subscribed = تم الاشتراك. شكرًا على متابعة GitComet!

# Newsletter form: what it answers to a comment.
# origin: ai
script-comment =
    .empty = يلزم إدخال تعليق أو سؤال قبل الإرسال.
    .sending = جارٍ الإرسال…
    .sent = شكرًا على مشاركة الملاحظات.
    .failed = تعذّر إرسال الملاحظات الآن. يُرجى المحاولة مرة أخرى.

# Installation section on phones: the button that shows and hides the installers.
# origin: ai
script-installers =
    .show = إظهار برامج التثبيت لسطح المكتب
    .hide = إخفاء برامج التثبيت لسطح المكتب

# Installation section on phones: the button that copies the link to the download page, and what it says afterwards.
# origin: ai
script-link =
    .copy = نسخ رابط التنزيل
    .copied = تم نسخ الرابط
    .failed = يُرجى نسخ gitcomet.dev/download/ يدويًا

# The button that closes a large video, for screen readers.
# origin: ai
script-video-close = إغلاق الفيديو

# A screenshot: the button that shows it larger, the large view and the button that closes it. Mostly for screen readers.
# $image: what the screenshot shows.
# origin: ai
script-image =
    .expand = تكبير إلى الحجم الكامل: { $image }
    .hint = النقر للتكبير
    .expanded = لقطة شاشة مكبّرة
    .expanded-image = لقطة شاشة مكبّرة: { $image }
    .close = إغلاق الصورة

# A row of pictures: its buttons and what screen readers say when the picture changes.
# $number: the number of a picture, such as 2.
# $count: how many pictures there are.
# $label: the name of a picture.
# origin: ai
script-pictures =
    .label = الصورة { $number }
    .previous = الصورة السابقة
    .next = الصورة التالية
    .show = عرض { $label }
    .position = { $number } من { $count }: { $label }

# The Copy button beside a block of commands, after it was used.
# $what: what it copies, such as “Homebrew install command”.
# origin: ai
script-copy =
    .copied = تم النسخ
    .copied-what = تم نسخ { $what }
    .retry = إعادة المحاولة
    .failed-what = تعذّر نسخ { $what }
