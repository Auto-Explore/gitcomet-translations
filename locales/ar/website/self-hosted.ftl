# Self-hosted review page: the browser title, the description for search engines and the page's name in the breadcrumb.
# origin: ai
self-hosted-page = مراجعة طلبات السحب المستضافة ذاتيًا | GitComet Pro
    .description = مراجعة طلبات السحب من سطح المكتب على GitHub Enterprise Server وGitLab Self-Managed وAzure DevOps Server وBitbucket Data Center وGitea وForgejo.
    .breadcrumb = المراجعة المستضافة ذاتيًا

# Self-hosted review page: the page heading.
# origin: ai
self-hosted-heading = مراجعة طلبات السحب على خادم Git الخاص بالمؤسسة أو الفريق

# Self-hosted review page: the introduction under the heading.
# origin: ai
self-hosted-intro = يصل GitComet Pro الجهاز مباشرةً بستّ منصات Git مستضافة ذاتيًا. يمكن قراءة الفروق، والتعليق على سطر، وإرسال مراجعة. وعلى GitLab، يُفتح merge request في مساحة العمل نفسها.

# Self-hosted review page: a button.
# origin: ai
self-hosted-watch-review = مشاهدة مراجعة

# Self-hosted review page: a button.
# origin: ai
self-hosted-compare-pro-licences = مقارنة تراخيص Pro

# Self-hosted review page, Compatibility section: the small label above the section heading.
# origin: ai
self-hosted-hosts-kicker = التوافق

# Self-hosted review page, Compatibility section: the section heading.
# origin: ai
self-hosted-hosts-title = ما الخدمات المستضافة ذاتيًا التي يمكن ربطها؟

# Self-hosted review page, Compatibility section: the introduction.
# origin: ai
self-hosted-hosts-lead = يمكن التحقق من إصدار الخادم وإعدادات المشروع والأذونات في <a class="feature-inline-link" href="https://docs.gitcomet.dev/gitcomet-pro/forge-support-matrix/">جدول دعم المنصات</a>. تختلف الأحكام المتاحة والتعامل مع المسودات وعناصر التحكم في merge من منصة إلى أخرى.

# Self-hosted review page, Setup section: the small label above the section heading.
# origin: ai
self-hosted-connect-kicker = الإعداد

# Self-hosted review page, Setup section: the section heading.
# origin: ai
self-hosted-connect-title = من نسخة clone موجودة إلى أول مراجعة

# Self-hosted review page, Setup section: the introduction.
# origin: ai
self-hosted-connect-lead = <a class="feature-inline-link" href="/pro/#get-started">يُثبَّت عميل Pro المنفصل ويُفعَّل</a>. ثم تُفتح النسخة المحلية المعتادة على جهاز يستطيع الوصول إلى الخادم.

# Self-hosted review page, Setup section: a card, its title and its text.
# origin: ai
self-hosted-connect-connect-host = 1. ربط المنصة
    .body = في Global Settings، يُفتح Forge connections ويُختار Create connection. يُحدَّد نوع المنصة، ثم يُختار Use a token وتُتّبع خطوات <a href="https://docs.gitcomet.dev/gitcomet-pro/forge-connections/">دليل الرموز وعنوان الخادم</a> الخاصة بالخدمة.

# Self-hosted review page, Setup section: a card, its title and its text.
# origin: ai
self-hosted-connect-approve-one-repository = 2. الموافقة على مستودع واحد
    .body = يُفتح Repository access للاتصال ويُحدَّد المشروع. وفي <a href="https://docs.gitcomet.dev/gitcomet-pro/explore/">Explore</a>، تُفتح طلبات السحب الخاصة به. إذا كانت القائمة فارغة، فينبغي التحقق من الموافقة على المشروع ومن عوامل التصفية.

# Self-hosted review page, Setup section: a card, its title and its text.
# origin: ai
self-hosted-connect-submit-review = 3. إرسال المراجعة
    .body = يُفتح طلب ويُختار Review. تُعلَّم الملفات أثناء القراءة، وتُضاف التعليقات، ثم يُختار Finish review. بعدها <a href="https://docs.gitcomet.dev/gitcomet-pro/review/">يُرسَل الحكم المتاح</a>. تنفيذ merge خطوة منفصلة، وقبلها ينبغي التحقق من خط CI وقواعد الـ branch.

# Self-hosted review page, Setup section: a note.
# origin: ai
self-hosted-connect-note = إذا كان أحد الإجراءات مفقودًا، فينبغي التحقق من <a class="feature-inline-link" href="/pro/changelog/">إصدار العميل</a> وأذونات الرمز ودعم الخادم. وللمزيد: <a class="feature-inline-link" href="/pro/#privacy">كيف يتعامل Pro مع بيانات المراجعة</a>.

# Self-hosted review page, Questions section: the heading above the questions.
# origin: ai
self-hosted-questions-title = أسئلة عن المراجعات المستضافة ذاتيًا

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-does-my-self-hosted = هل يجب أن تكون خدمة Git المستضافة ذاتيًا متاحة للعموم؟
    .answer = لا. يرسل GitComet Pro الطلبات إلى المنصة مباشرةً من سطح المكتب. يكفي أن يستطيع الجهاز الوصول إلى الخادم، عبر VPN مثلًا. وتتولى خدمة حسابات GitComet المنفصلة تفعيل الترخيص والتحقق الدوري منه.

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-does-connecting-forge-give = هل يمنح ربط المنصة GitComet Pro الوصول إلى كل المستودعات؟
    .answer = لا. تجري الموافقة على كل مستودع على كل جهاز. وتظل المنصة تطبّق أذونات الحساب ونطاقات الرمز وقواعد المشروع. ويستمر fetch وpush في Git باستخدام طريقة مصادقة Git الحالية.

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-where-do-forge-tokens = إلى أين تذهب رموز المنصة وتعليقات المراجعة؟
    .answer = تُحفظ بيانات اعتماد المنصة في سلسلة مفاتيح نظام التشغيل. وتُرسَل التعليقات المنشورة والموافقات وعمليات merge مباشرةً إلى المنصة. وعند تفعيل ميزات الذكاء الاصطناعي الاختيارية، تُرسَل طلباتها إلى المزوّد المختار.

# Self-hosted review page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
self-hosted-question-gitcomet-pro-licence-required = هل يلزم ترخيص GitComet Pro للمراجعة؟
    .answer = نعم، لمراجعة طلبات السحب وإرسال المراجعات من GitComet. أما نسخة سطح المكتب المجانية فتتيح تصفّح الـ branches المحلية ومقارنة التغييرات وحلّ تعارضات merge.
