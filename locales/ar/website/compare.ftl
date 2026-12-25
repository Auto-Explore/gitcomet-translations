# Comparison page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
compare-page = مقارنة GitComet بعملاء Git الرسوميين الآخرين
    .description = مقارنة GitComet مع GitHub Desktop وGitKraken وSourcetree وKDiff3. مع قياسات الأداء على Linux وطريقة إعادة اختبار Chromium على أي جهاز.
    .og-title = GitComet وعملاء Git الآخرون
    .og-description = مقارنة مسارات العمل المدعومة وأدوات المراجعة والأداء المقاس على مستودع Git كبير.
    .breadcrumb = مقارنة

# Comparison page: the page heading.
# origin: ai
compare-heading = GitComet إلى جانب عملاء Git الآخرين

# Comparison page: the introduction under the heading.
# origin: ai
compare-intro = مقارنة بين أنظمة سطح المكتب ومسارات عمل Git وأدوات طلبات السحب، مع شرح لكيفية قياس أداء GitComet على Chromium وكيفية إعادة الاختبار.

# Comparison page: the small label above the section heading.
# $date: a date, such as 2026-11-30.
# origin: ai
compare-benchmark-kicker = قياس الأداء على Chromium · { $date }

# Comparison page: the section heading.
# origin: ai
compare-benchmark-title = كم يستغرق GitComet لفتح Chromium؟

# Comparison page: the introduction.
# $version: a version, such as v0.3.4.
# $seconds: a measured time in seconds, such as 1.05.
# $count: how many runs were measured.
# $commits: how many commits, already formatted.
# $files: how many files, already formatted.
# origin: ai
compare-benchmark-lead = حمّل GitComet { $version } السجل وحالة شجرة العمل في زمن وسيط قدره <strong>{ $seconds } ثانية</strong> (عدد مرات التشغيل على Linux: { $count }). احتوت النسخة المحلية على { $commits } من الـ commits و{ $files } من المدخلات المتتبَّعة.

# Comparison page: a card, its title and its text.
# origin: ai
compare-benchmark-what-we-timed = ما الذي قيس زمنه
    .body = من بدء عملية GitComet إلى إشارة active_repo_ready. عندها يكون المستودع مفتوحًا، والحالة والصفحة الأولى من السجل جاهزتين، وعمليات الواجهة منتهية. وقد تستمر الفهرسة في الخلفية.

# Comparison page: a card, its title and its text.
# $range: the shortest and longest time with its unit.
# $residentGiB: an amount of memory, such as 1.05.
# origin: ai
compare-benchmark-what-we-measured = ما الذي قيس
    .body = تراوح زمن التشغيل بين { $range }. وكان وسيط الذاكرة المقيمة عند الجاهزية { $residentGiB } GiB. تشمل قراءة RSS هذه في Linux تعيينات الملفات المقيمة والصفحات المشتركة. وقد تختلف ذروة الذاكرة والذاكرة الخاصة.

# Comparison page: a card, its title and its text.
# $cpu: the name of a processor.
# $memoryGiB: a number, such as 125.7.
# $kernel: a version number.
# $git: a version number.
# origin: ai
compare-benchmark-test-machine = جهاز الاختبار
    .body = { $cpu }، وذاكرة مرئية قدرها { $memoryGiB } GiB، وLinux { $kernel }، وGit { $git }. استُخدمت شاشة Xvfb بأبعاد 1600 × 1000 وملف تعريف جديد لـ GitComet في كل تشغيل.

# Comparison page: a note.
# origin: ai
compare-benchmark-note = أُجريت دفعتان من خمس مرات تشغيل، سبق كلًّا منهما تشغيل تمهيدي غير محسوب. وبقيت ذاكرة الملفات المؤقتة في نظام التشغيل ممتلئة. وقد تتغيّر النتيجة عند أول تشغيل بعد إعادة الإقلاع، أو مع بطاقة رسومية أخرى، أو مع شجرة عمل كثيرة التغييرات. للمزيد: <a class="feature-inline-link" href="/git-gui-for-large-repositories/">كيفية تقييم أي مستودع</a>.

# Comparison page: text.
# $count: how many runs were measured.
# origin: ai
compare-benchmark-repeat-benchmark-inspect-all = إعادة قياس الأداء والاطّلاع على كل مرات التشغيل ({ $count })

# Comparison page: text.
# $commit: the full id of a commit, in an address.
# $short: the first characters of that id.
# $version: a version, such as v0.3.4.
# origin: ai
compare-benchmark-start-full-local-clone = البداية بنسخة clone محلية كاملة من <a href="https://chromium.googlesource.com/chromium/src/+/{ $commit }">Chromium عند { $short }</a>. يُثبَّت GitComet { $version } وGit وNode.js وXvfb على Linux. ويُنزَّل <a href="/benchmarks/benchmark-chromium.mjs" download>benchmark-chromium.mjs</a> في مجلد عمل فارغ. ويوضع مسار النسخة المحلية في الأمر الأول. ويجب إبقاء تلك النسخة كما هي ما دامت نسخة الاختبار تشاركها كائنات Git.

# Comparison page: text.
# $version: a version, such as v0.3.4.
# origin: ai
compare-benchmark-run-last-command-twice = يُشغَّل الأمر الأخير مرتين. يبدأ السكربت عميل سطح المكتب المنشور مع إيقاف التحقق من التحديثات، ويقرأ <a href="https://github.com/Auto-Explore/GitComet/blob/{ $version }/crates/gitcomet-ui-gpui/src/startup_probe.rs">مجسّ بدء التشغيل</a> فيه. وينتهي كل تشغيل عندما يصبح المستودع النشط جاهزًا. ثم يُؤخذ وسيط الأزمنة العشرة، وعلى حدة وسيط قراءات RSS العشر.

# Comparison page: a name for screen readers.
# origin: ai
compare-benchmark-chromium-launch-measurements-label = قياسات تشغيل Chromium

# Comparison page: the caption of a table of measurements.
# $version: a version, such as v0.3.4.
# $date: a date, such as 2026-11-30.
# origin: ai
compare-benchmark-caption = GitComet { $version }، { $date }

# Comparison page: a column heading, for a number.
# origin: ai
compare-benchmark-batch = الدفعة

# Comparison page: a column heading, for a number.
# origin: ai
compare-benchmark-run = التشغيل

# Comparison page: a column heading.
# origin: ai
compare-benchmark-ready-ms = الجاهزية (ms)

# Comparison page: a column heading. RSS is resident set size, a measure of memory.
# origin: ai
compare-benchmark-rss-kib = RSS (KiB)

# Comparison page: the small label above the section heading.
# $date: a year and month, such as 2026-04.
# origin: ai
compare-archive-kicker = أرشيف · { $date }

# Comparison page: the section heading.
# origin: ai
compare-archive-title = اختبار سابق لعشرة عملاء Git على Linux

# Comparison page: the introduction.
# origin: ai
compare-archive-lead = في أبريل 2026 قيس الزمن اللازم حتى يصبح السجل قابلًا للتصفّح على نسخة Chromium نفسها في كل عميل. تعادل GitComet وGitFiend بنحو ثانية واحدة. وتعطّلت ثلاثة عملاء. استخدمت هذه القياسات إصدارات مختلفة، ونقطة نهاية مختلفة، ومقياسًا مختلفًا للذاكرة عن الاختبار أعلاه.

# Comparison page, Side by side section: the small label above the section heading.
# origin: ai
compare-per-client-kicker = جنبًا إلى جنب

# Comparison page, Side by side section: the section heading.
# origin: ai
compare-per-client-title = مقارنة بعميل محدّد

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-github-desktop = GitComet وGitHub Desktop
    .body = أي تطبيق يناسب Linux، والـ commits الجزئية، وجلب طلبات السحب محليًا، والمراجعة عبر عدة منصات.

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-gitkraken = GitComet وGitKraken
    .body = أشهر واجهة رسومية لـ Git متعددة المنصات. أين يختلف الاثنان في السرعة والترخيص وما تغطيه الفئة المجانية.

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-sourcetree = GitComet وSourcetree
    .body = العميل المجاني العريق من Atlassian، وهو الذي لم تصدر له نسخة Linux قط.

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-kdiff3 = GitComet وKDiff3
    .body = عن أداة merge تحديدًا. يقبل GitComet معاملات KDiff3 نفسها، فيمكنه أن يحلّ محلّه دون تغيير السكربتات.

# Comparison page: the section heading.
# origin: ai
compare-try-title = إجراء الاختبار بشكل مستقل.

# Comparison page: text.
# origin: ai
compare-try-point-at-largest-repository = يكفي تجربته على أكبر مستودع متاح. هذا هو قياس الأداء الوحيد المهم فعلًا.
