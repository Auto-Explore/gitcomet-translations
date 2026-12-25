# Large repositories page: the browser title, the description for search engines and the page's name in the breadcrumb.
# origin: ai
large-repositories-page = واجهة Git رسومية للمستودعات الكبيرة والمستودعات الأحادية | GitComet
    .description = كيف يحمّل GitComet سجل Chromium ويصفّي commits ويعرض الفروق الكبيرة. يمكن مقارنة زمن البدء وتحديث الحالة واستهلاك الذاكرة على مستودعك الأحادي.
    .breadcrumb = المستودعات الكبيرة

# Large repositories page: the page heading.
# origin: ai
large-repositories-heading = واجهة Git رسومية للمستودعات الكبيرة والأحادية

# Large repositories page: the introduction under the heading.
# origin: ai
large-repositories-intro = يحمّل GitComet السجل على صفحات، لذا يمكن البدء بتصفّح أحدث commits بينما يستمر العمل في الخلفية. يمكن تصفية الرسم البياني حسب branch أو مؤلف أو ملف ومراجعة التغييرات المطلوبة فقط.

# Large repositories page: a button.
# origin: ai
large-repositories-watch-history-search = مشاهدة البحث في السجل

# Large repositories page: the small label above the section heading.
# $date: a date, such as 2026-11-30.
# origin: ai
large-repositories-chromium-kicker = Chromium · { $date }

# Large repositories page: the section heading.
# $seconds: a measured time in seconds, such as 1.05.
# origin: ai
large-repositories-chromium-title = { $seconds } ثانية حتى ظهور السجل والحالة على Linux

# Large repositories page: the introduction.
# $version: a version, such as v0.3.4.
# $commits: how many commits, already formatted.
# $files: how many files, already formatted.
# $count: how many runs were measured.
# $seconds: a measured time in seconds, such as 1.05.
# $residentGiB: an amount of memory, such as 1.05.
# origin: ai
large-repositories-chromium-lead = فتح GitComet { $version } نسخة محلية من Chromium تضم { $commits } من commits و{ $files } من العناصر المتعقَّبة. بلغ الوسيط في عمليات التشغيل بذاكرة مؤقتة دافئة (العدد: { $count }) { $seconds } ثانية، وبلغ وسيط الذاكرة المقيمة عند الجاهزية { $residentGiB } GiB. <a class="feature-inline-link" href="/compare/#benchmark">عرض العتاد والعينات الخام وبرنامج القياس</a>.

# Large repositories page: the caption of a screenshot.
# origin: ai
large-repositories-chromium-filtering-commit-graph-caption = تصفية الرسم البياني حسب المؤلف في مستودع تجريبي.

# Large repositories page, On your machine section: the small label above the section heading.
# origin: ai
large-repositories-evaluate-kicker = على جهازك

# Large repositories page, On your machine section: the section heading.
# origin: ai
large-repositories-evaluate-title = اختبار أجزاء العمل التي تستغرق وقتًا

# Large repositories page, On your machine section: the introduction.
# origin: ai
large-repositories-evaluate-lead = يُستخدم المستودع المحلي نفسه والـ branch نفسه في كل عميل Git. تكون البداية بشجرة عمل نظيفة، ثم يُكرَّر الاختبار مع التغييرات المحلية المعتادة. ويُسجَّل التشغيل الأول منفصلًا عن مرات التشغيل اللاحقة.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-find-older-commit = العثور على commit أقدم
    .body = اختيار تغيير معروف والبحث عنه بالعنوان أو ببداية SHA، ثم <a href="https://docs.gitcomet.dev/getting-started/git-concepts/history-and-head/#filter-and-inspect-history">تصفية السجل حسب الملف</a> لتتبع التغيير حتى مؤلفه.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-refresh-working-tree = تحديث شجرة العمل
    .body = تعديل ملف متعقَّب واحد والعودة إلى العميل لمعرفة متى يظهر كملف معدَّل. ويُكرَّر ذلك بعد عملية بناء معتادة حتى يشمل الاختبار الملفات المولَّدة والمسارات غير المتعقَّبة.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-review-large-diff = مراجعة فروق كبيرة
    .body = اختيار commit نفسه متعدد الملفات في كل عميل، ثم فتح أكبر ملف نصي فيه والتنقل بين الملفات ومقارنة <a href="/features/#review">طرق عرض الفروق</a>. سرعة ظهور الصفحة الأولى من السجل لا تقول الكثير عن هذه الخطوة.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-separate-work-progress = فصل العمل الجاري
    .body = فتح branch ثانٍ في <a href="https://docs.gitcomet.dev/getting-started/git-concepts/worktree/#linked-worktrees">worktree مرتبط</a> لأجل المراجعة. تبقى التعديلات غير المكتملة في شجرة العمل الأولى.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-check-memory-over-time = متابعة الذاكرة مع الوقت
    .body = تسجيل ذاكرة العملية عند أول ظهور للسجل، وبعد انتهاء عمل الخلفية، وبعد فتح عدة فروق كبيرة. ويُستخدم مقياس الذاكرة نفسه في العميلين.

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-include-large-assets = تضمين الملفات الكبيرة
    .body = إذا كان المستودع يستخدم <a href="/features/#repository">Git LFS أو git-annex</a>، فيجب معرفة الملفات الموجودة محليًا بالفعل. ويُقاس أول نقل من الخادم منفصلًا عن عرض نسخة محلية.

# Large repositories page, Questions section: the heading above the questions.
# origin: ai
large-repositories-questions-title = أسئلة عن مستودعات Git الكبيرة

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-does-gitcomet-need-entire = هل يحتاج GitComet إلى السجل كاملًا قبل بدء التصفّح؟
    .answer = لا. يحمّل GitComet السجل على صفحات. قد تكون الصفحة الأولى جاهزة بينما يستمر العمل في الخلفية. أما العثور على commit قديم أو فتح فروق كبيرة فعملية منفصلة.

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-can-i-narrow-monorepo = هل يمكن حصر مستودع أحادي في تغييرات فريقي فقط؟
    .answer = يمكن تصفية السجل حسب الـ branch أو المؤلف أو الملف، أو البحث بالعنوان أو ببداية SHA. تغيّر المرشّحات العرض فقط ولا تمسّ شجرة العمل ولا سجل الـ branches.

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-does-free-client-support = هل يدعم العميل المجاني Git LFS وgit-annex؟
    .answer = نعم. يكفي تثبيت أداة سطر الأوامر المناسبة لاستخدام التنزيل والأقفال والتعقّب في Git LFS أو عمليات النقل والمستودعات البعيدة الخاصة في git-annex ضمن العميل المجاني.
