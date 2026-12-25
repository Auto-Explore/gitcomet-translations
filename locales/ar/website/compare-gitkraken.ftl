# GitKraken comparison: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
compare-gitkraken-page = مقارنة GitComet وGitKraken | مقارنة واجهات Git الرسومية مفتوحة المصدر
    .description = مقارنة GitComet المجاني وPro مع GitKraken Desktop من حيث المستودعات الخاصة ومراجعة طلبات السحب وJira وأدوات merge والأداء على Linux.
    .og-title = مقارنة GitComet وGitKraken
    .og-description = زمن الفتح والذاكرة كما قيسا على مستودع Chromium، والفرق بين الاثنين في الترخيص والأسعار ودعم المنصات.
    .breadcrumb = GitComet وGitKraken

# GitKraken comparison: the small label above the heading.
# origin: ai
compare-gitkraken-kicker = مقارنة

# GitKraken comparison: the page heading.
# origin: ai
compare-gitkraken-heading = مقارنة GitComet وGitKraken

# GitKraken comparison: the introduction under the heading.
# origin: ai
compare-gitkraken-intro = عميل GitComet المجاني مناسب للعمل المحلي على المستودعات الخاصة، وGitComet Pro مناسب للمراجعة على ست منصات. ولمن يدير مشكلات Jira إلى جانب الـ commits، ترد أدناه مقارنة بتكاملات GitKraken.

# GitKraken comparison, Measured section: the small label above the section heading.
# origin: ai
compare-gitkraken-speed-kicker = قياسات

# GitKraken comparison, Measured section: the section heading.
# origin: ai
compare-gitkraken-speed-title = GitComet وGitKraken على مستودع Chromium

# GitKraken comparison, Measured section: the introduction.
# origin: ai
compare-gitkraken-speed-lead = في اختبارنا على Linux في أبريل 2026، أصبح سجل Chromium قابلًا للتصفّح بعد نحو ثانية واحدة في GitComet v0.1.6 وبعد 25 ثانية في GitKraken v11.10.0. وفُتح GitFiend أيضًا في نحو ثانية واحدة.

# GitKraken comparison, Measured section: a note.
# $version: a version, such as v0.3.4.
# origin: ai
compare-gitkraken-speed-note = هذه نتائج مؤرشفة. يقيس <a class="feature-inline-link" href="/compare/#benchmark">اختبارنا الجديد لـ GitComet { $version }</a> الزمن حتى ظهور السجل وحالة شجرة العمل، ويتضمن كل القراءات مع سكربت.

# GitKraken comparison, Differences section: the small label above the section heading.
# origin: ai
compare-gitkraken-differences-kicker = الفروق

# GitKraken comparison, Differences section: the section heading.
# origin: ai
compare-gitkraken-differences-title = كيف يختلف بناء كل منهما

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-licensing = الترخيص
    .body = النسخة مفتوحة المصدر من GitComet مرخّصة بموجب AGPL-3.0، وهي مجانية للاستخدام الشخصي والتجاري ودون حساب. أما GitKraken فبرنامج احتكاري له فئة مجانية وخطط مدفوعة.

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-local-git-connected-features = Git المحلي والميزات المتصلة
    .body = تستخدم النسخة المجانية من GitComet المستودع المحلي ومستودعات Git البعيدة. ويضيف <a href="/pro/">GitComet Pro</a> اتصالات مباشرة بالمنصات لطلبات السحب والمشكلات وتشغيلات مسارات العمل.

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-implementation = التنفيذ
    .body = يستخدم GitComet لغة Rust ومكتبة gitoxide وواجهة تُرسم عبر GPU. ولتقييم الأداء، يمكن تجربة <a href="/git-gui-for-large-repositories/">السجل والحالة والفروق على مستودع فعلي</a>.

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-as-merge-tool = كأداة merge
    .body = يُسجَّل GitComet في دور <code>git mergetool</code> و<code>git difftool</code> بأمر واحد، ويقبل معاملات KDiff3 وMeld، فيعمل خارج نافذته أيضًا. <a href="/merge-tool/">كيف يعمل ذلك</a>.

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-platforms = المنصات
    .body = يعمل كلاهما على Linux وmacOS وWindows. ويوفّر GitComet كذلك نسخ ARM64 أصلية للأنظمة الثلاثة، مع خيارات تثبيت تشمل apt وAUR وGentoo GURU وNixpkgs وHomebrew وAppImage وFedora RPM وMicrosoft Store.

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-release-history = سجل الإصدارات
    .body = يوضح <a href="/changelog/">سجل تغييرات النسخة المجانية</a> و<a href="/pro/changelog/">سجل تغييرات Pro</a> الإصدار الذي يتضمن الميزات المطلوبة.

# GitKraken comparison, Differences section: a card, its title and its text.
# origin: ai
compare-gitkraken-differences-large-files = الملفات الكبيرة
    .body = يدعم GitComet تنزيل ملفات Git LFS وقفلها وتتبّعها، إضافة إلى نقل المحتوى والمستودعات البعيدة الخاصة في git-annex. هذه الميزات جزء من النسخة مفتوحة المصدر وتستخدم <code>git-lfs</code> أو <code>git-annex</code> المثبّت على الجهاز. <a href="/features/#repository">ميزات المستودع</a>.

# GitKraken comparison, Connected workflows section: the small label above the section heading.
# origin: ai
compare-gitkraken-choose-kicker = مسارات العمل المتصلة

# GitKraken comparison, Connected workflows section: the section heading.
# origin: ai
compare-gitkraken-choose-title = أي عميل يناسب مسار المراجعة والعمل على المشكلات؟

# GitKraken comparison, Connected workflows section: a card, its title and its text.
# origin: ai
compare-gitkraken-choose-review-pull-requests = مراجعة طلبات السحب
    .body = يدعم كل من <a href="https://help.gitkraken.com/gitkraken-desktop/pull-requests/">GitKraken Desktop</a> و<a href="/pro/#review">GitComet Pro</a> طلبات السحب. يتصل GitComet Pro بـ GitHub وGitLab وAzure DevOps وBitbucket وGitea وForgejo. وترد الحدود الخاصة بكل خادم في <a href="/pro/self-hosted-pull-request-review/">دليل المراجعة المستضافة ذاتيًا</a>.

# GitKraken comparison, Connected workflows section: a card, its title and its text.
# origin: ai
compare-gitkraken-choose-work-issues = العمل على المشكلات
    .body = يقدّم GitKraken <a href="https://help.gitkraken.com/gitkraken-desktop/jira/">تكاملًا مع Jira</a>. وفي GitComet Pro، يتيح <a href="https://docs.gitcomet.dev/gitcomet-pro/explore/#issues">Explore</a> إنشاء المشكلات والتعليق عليها وتحديثها على GitHub وGitLab وGitea وForgejo.

# GitKraken comparison, Connected workflows section: a note.
# origin: ai
compare-gitkraken-choose-note = <a class="feature-inline-link" href="/pro/#pricing">مقارنة تراخيص GitComet Pro</a> أو <a class="feature-inline-link" href="/download/">تنزيل العميل المحلي المجاني</a>.

# GitKraken comparison, FAQ section: the section heading.
# origin: ai
compare-gitkraken-faq-title = أسئلة عن الانتقال من GitKraken

# GitKraken comparison: the section heading.
# origin: ai
compare-gitkraken-try-title = تجربته على المستودع البطيء.

# GitKraken comparison: text.
# origin: ai
compare-gitkraken-try-installing-takes-minute-does = يستغرق التثبيت دقيقة، ولا يمسّ إعدادات Git إلا عند طلب ذلك.

# GitKraken comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-gitkraken-question-gitcomet-free-alternative-gitkraken = هل GitComet بديل مجاني لـ GitKraken؟
    .answer = نعم. النسخة مفتوحة المصدر من GitComet مجانية للاستخدام الشخصي والتجاري بموجب AGPL-3.0، دون حاجة إلى حساب ودون قيود على المستودعات الخاصة. تضيف نسخة GitComet Pro المدفوعة مراجعة طلبات السحب والتكامل مع المنصات، لكن العميل الأساسي مجاني.

# GitKraken comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-gitkraken-question-gitcomet-faster-than-gitkraken = هل GitComet أسرع من GitKraken؟
    .answer = في مقارنتنا على Linux في أبريل 2026، أصبح سجل Chromium قابلًا للتصفّح في نحو ثانية واحدة في GitComet v0.1.6 وفي 25 ثانية في GitKraken v11.10.0. تنطبق هذه النتيجة على هذين الإصدارين وعلى تلك النسخة المحلية.

# GitKraken comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-gitkraken-question-can-i-review-pull = هل يمكن مراجعة طلبات السحب والعمل على المشكلات في GitComet؟
    .answer = نعم، في GitComet Pro. فهو يتصل بـ GitHub وGitLab وAzure DevOps وBitbucket وGitea وForgejo لأجل المراجعة. ويدعم Pro أيضًا مشكلات المستودعات على GitHub وGitLab وGitea وForgejo. أما النسخة المجانية فتتولى العمل المحلي مع Git.

# GitKraken comparison, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
compare-gitkraken-question-does-gitcomet-run-same = هل يعمل GitComet على الأنظمة نفسها التي يعمل عليها GitKraken؟
    .answer = يعمل كلاهما على Linux وmacOS وWindows. ويوفّر GitComet كذلك نسخ ARM64 أصلية للأنظمة الثلاثة، ويُوزَّع عبر apt وAUR وGentoo GURU وNixpkgs وHomebrew وAppImage وحزم Fedora RPM وMicrosoft Store وGitHub Releases.
