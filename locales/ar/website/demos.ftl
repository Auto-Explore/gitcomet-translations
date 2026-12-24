# Video “GitComet in 44 Seconds”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-intro = GitComet في 44 ثانية
    .search-title = GitComet في 44 ثانية: جولة في واجهة Git رسومية سريعة
    .search-description = جولة مدتها 44 ثانية في GitComet، وهو واجهة Git رسومية سريعة ومفتوحة المصدر: فتح المستودعات في علامات تبويب، والعثور على commit، ومراجعة فروقه، وإنشاء commit واضح الغرض.
    .description = فتح المستودعات وworktrees في علامات تبويب، والعثور على commit، ومراجعة تغييراته، وإنشاء commit واضح الغرض. تتبع هذه الجولة القصيرة مسار عمل يوميًا مع Git في GitComet.
    .feature = استكشاف ميزات GitComet
    .step-1 = يفتح Ctrl+N نافذة جديدة. وبإفلات عدة مجلدات مستودعات على شاشة الترحيب، تُفتح كلها في علامات تبويب.
    .step-2 = تُفتح المستودعات وworktrees المرتبطة من الشريط الجانبي. ويُستخدم Ctrl+Tab للتنقل بين علامات التبويب.
    .step-3 = يتيح Ctrl+F البحث عن commits في السجل، ثم يُحدَّد commit لمراجعة تغييراته.
    .step-4 = ينقل Alt+Down إلى التغيير التالي، وينقل F4 إلى الملف التالي.
    .step-5 = يضع Space الملف في stage وينتقل إلى ما بعده. ثم تُكتب رسالة commit ويُضغط Ctrl+Enter لتنفيذ commit للتغييرات الموجودة في stage.

# Video “Worktrees, Files and Branches”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-worktrees = Worktrees والملفات وbranches
    .search-title = Git worktrees والملفات وbranches في واجهة Git رسومية
    .search-description = عرض تغييرات worktree آخر التي لم يُنفَّذ لها commit من سجل Git، وتكرار الملفات وإعادة تسميتها، وإنشاء branch دون مغادرة GitComet.
    .description = فحص تغييرات worktree آخر التي لم يُنفَّذ لها commit من السجل، وتكرار ملف وإعادة تسميته في الشريط الجانبي، ثم إنشاء branch والانتقال إليه دون مغادرة GitComet.
    .feature = استكشاف مسار العمل اليومي
    .step-1 = يتيح اختيار Worktree changes في السجل فحص الملفات التي لم يُنفَّذ لها commit في worktree مرتبط دون فتح علامة تبويب أخرى.
    .step-2 = يُستخدم Alt+Down للتنقل بين التغييرات في عرض الفروق.
    .step-3 = يُفتح الشريط الجانبي Files ويُحدَّد ملف، ثم يُضغط Ctrl+D لتكراره. وتُعاد تسمية النسخة في مكانها.
    .step-4 = يفتح Ctrl+P لوحة الأوامر، ومنها يُختار أمر إنشاء branch.
    .step-5 = يُدخل اسم الـ branch الجديد مع بقاء Checkout محدَّدًا، ثم يُضغط Enter لإنشائه والانتقال إليه.

# Video “Travel Through Your History”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-history = التنقل عبر السجل
    .search-title = تنفيذ revert لعملية merge في Git وتصفّح السجل مرئيًا
    .search-description = التبديل بين طرق عرض سجل Git، وتنفيذ revert لعملية merge خاطئة مع الإبقاء على السجل، وإنشاء branch من نوع hotfix من إصدار سابق في GitComet.
    .description = اختيار طريقة عرض للسجل، وتنفيذ revert لعملية merge خاطئة مع الحفاظ على السجل، وإنشاء branch من نوع hotfix من إصدار سابق. ويعرض GitComet أيضًا تغييرات worktree آخر في السجل مباشرة.
    .feature = استكشاف السجل والمقارنات
    .step-1 = يتبع وضع First-parent الخط الرئيسي، ويعرض Merges only عمليات merge وحدها، ويعرض All branches الرسم البياني الأوسع.
    .step-2 = تُحدَّد عملية merge الخاطئة ويُضغط R لتنفيذ revert لها. ويُختار الأصل التابع لـ main ليكون الخط الرئيسي الذي يُحتفظ به.
    .step-3 = يُؤكَّد تنفيذ revert. ينشئ GitComet commit جديدًا يلغي تغييرات merge مع إبقاء السجل السابق كما هو.
    .step-4 = يُنقر بزر الفأرة الأيمن على commit من إصدار سابق ويُختار Create branch from this commit. ثم يُسمّى الـ branch الخاص بـ hotfix ويجري الانتقال إليه.
    .step-5 = يتيح تحديد تغييرات worktree آخر في السجل فحص العمل الجاري فيه دون تبديل علامات التبويب.

# Video “Merge Conflicts, Solved”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-merge = حلّ تعارضات merge
    .search-title = حلّ تعارضات merge في Git مرئيًا
    .search-description = يحلّ GitComet تعارضات merge الواضحة في Git تلقائيًا، ثم يتيح في الباقي اختيار أحد الجانبين أو الإبقاء على كليهما قبل تنفيذ commit.
    .description = حلّ عملية merge في Git فيها ملفان متعارضان. يتولى GitComet التعارضات الواضحة، ثم يتيح اختيار أحد الجانبين أو الإبقاء على التغييرين معًا قبل تنفيذ commit للنتيجة.
    .feature = استكشاف أداة merge
    .step-1 = يُنفَّذ merge للـ branch الخاص بالميزة في main. ويعرض GitComet الملفات التي ما زالت فيها تعارضات.
    .step-2 = يُفتح الملف الأول. تعارضاته الواضحة محلولة مسبقًا؛ تُراجَع النتيجة ثم يُحفظ الملف ويوضع في stage.
    .step-3 = يُفتح الملف المتعارض المتبقي. وتُراجَع نسخ الأصل والمحلي والبعيد إلى جانب النتيجة بعد الحل.
    .step-4 = يأخذ C الجانب البعيد في التعارض الحالي. وينقل Shift+F3 إلى التعارض التالي، ثم يُبقي D الجانبين معًا.
    .step-5 = تُراجَع النتيجة المجمّعة، ويُحفظ الملف ويوضع في stage، ثم يُنفَّذ commit لعملية merge.

# Video “Rewrite History, Cleanly”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-rebase = إعادة كتابة السجل بشكل نظيف
    .search-title = rebase تفاعلي في Git: squash وإعادة ترتيب وreword
    .search-description = تنظيف branch باستخدام rebase تفاعلي في GitComet: دمج commits من نوع fixup عبر autosquash، وسحب commits لإعادة ترتيبها، وإعادة صياغة الرسائل غير الواضحة.
    .description = تنظيف branch باستخدام محرر rebase التفاعلي في GitComet. تُضمّ commits من نوع fixup إلى الـ commits المقصودة، ويُعاد ترتيب الباقي، وتُستبدل رسالة commit غير واضحة قبل إتمام rebase.
    .feature = استكشاف إعادة كتابة السجل
    .step-1 = يُفتح rebase تفاعلي للـ branch الخاص بالميزة من قائمة إجراءات commit.
    .step-2 = يضمّ autosquash commits من نوع fixup إلى الـ commits التي تعدّلها. ويُراجَع التسلسل الناتج في المحرر.
    .step-3 = تُسحب الـ commits إلى الترتيب المطلوب ظهوره في سجل الـ branch.
    .step-4 = يُختار Reword لرسالة commit المبهمة ويُتابَع rebase. وعند ظهور الطلب، تُدخل رسالة وصفية وتُحفظ.
    .step-5 = يُراجَع سجل الـ branch بعد الانتهاء للتأكد من أن ترتيب الـ commits وأسماءها كما هو مقصود.

# Video “Stage Only What Matters”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-staging = تنفيذ stage للمهم فقط
    .search-title = تنفيذ stage لأسطر مفردة في Git (stage جزئي)
    .search-description = تنفيذ stage للأسطر المطلوبة فقط من ملف، وتجاهل سطر تصحيح، وإصلاح خطأ إملائي في مكانه، ثم تنفيذ commit لكل تغيير على حدة في GitComet.
    .description = تحويل عدة تعديلات في ملف واحد إلى commits واضحة الغرض. يُحدَّد الإصلاح وحده ويوضع في stage، ويُتجاهل سطر تصحيح، ويُصحَّح خطأ إملائي متبقٍّ مباشرة في GitComet قبل تنفيذ commit للباقي.
    .feature = استكشاف stage على مستوى السطر
    .step-1 = تُحدَّد في عرض الفروق الأسطر المتغيّرة التي تخص الإصلاح، ويُنفَّذ stage لها وحدها.
    .step-2 = يُتجاهل سطر التصحيح المتبقي مع الإبقاء على التعديلات الأخرى المقصودة.
    .step-3 = تُكتب رسالة للإصلاح الموجود في stage ويُضغط Ctrl+Enter لتنفيذ commit له وحده.
    .step-4 = يتيح Alt+E تصحيح الخطأ الإملائي المتبقي في مكانه. ويحفظ Ctrl+S الملف ويعود إلى عرض الفروق.
    .step-5 = يضع Space التغيير المتبقي في stage، ثم يُنفَّذ له commit منفصل. يحتوي السجل الآن على commit اثنين واضحي الغرض.

# Video “Pick the Fix, Leave the Rest”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-cherry-pick = أخذ الإصلاح وترك الباقي
    .search-title = تنفيذ cherry-pick وsquash لـ commits في Git من واجهة رسومية
    .search-description = تنفيذ cherry-pick لإصلاح واحد من branch ميزة إلى main في GitComet، ثم ضمّ commit اثنين لم يُنفَّذ لهما push في واحد عبر squash قبل push.
    .description = نقل إصلاح واحد من branch ميزة إلى main دون تنفيذ merge لبقية الـ branch. ثم ضمّ commit اثنين لم يُنفَّذ لهما push في commit واحد عبر squash قبل push.
    .feature = استكشاف cherry-pick وsquash
    .step-1 = يُعلَّم main للمقارنة، ثم يُقارَن به الـ branch الخاص بالميزة لتحديد الإصلاح المطلوب.
    .step-2 = أثناء العمل على main، يُنقر بزر الفأرة الأيمن على commit الإصلاح ويُختار Cherry-pick. لا تصل إلى main إلا تغييرات ذلك الـ commit.
    .step-3 = يُراجَع الـ commit الجديد والـ commit الآخر الذي لم يُنفَّذ له push على main.
    .step-4 = يُحدَّد الاثنان مع الضغط على Shift، وتُفتح قائمة إجراءاتهما ويُختار Squash 2 commits.
    .step-5 = تُراجَع الرسالة المجمّعة ويُتمَّم squash. أصبحت التغييرات المختارة commit واحدًا جاهزًا لـ push.

# Video “Make It Yours”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-themes = ملاءمة المظهر
    .search-title = المظاهر وحجم النص ومساحات العمل في واجهة Git رسومية
    .search-description = تغيير حجم النص، والتبديل بين 31 مظهرًا مدمجًا، وإعطاء كل مساحة عمل في GitComet شكلها الخاص. تُطبَّق التغييرات أثناء العمل.
    .description = ضبط حجم النص، والتبديل بين المظاهر المدمجة في GitComet، وفتح مساحة عمل أخرى لها مظهرها الخاص. تظهر تغييرات المظهر فورًا أثناء العمل.
    .feature = استكشاف المظاهر والتخصيص
    .step-1 = يفتح Ctrl+, نافذة Settings، ومنها يُختار Appearance.
    .step-2 = يُضبط حجم نص الواجهة بما يجعل قراءة التطبيق مريحة.
    .step-3 = يُختار مظهر من بين 31 مظهرًا مدمجًا معروضة في هذا التسجيل. ويتغيّر التطبيق فور اختيار المظهر.
    .step-4 = يفتح Ctrl+Shift+R مبدّل المستودعات ومساحات العمل، ومنه تُختار مساحة عمل أخرى.
    .step-5 = تحتفظ كل مساحة عمل بمظهرها، فيصبح التمييز بين سياقَي العمل أسهل.

# Video “Borrow Changes, Commit Later”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-apply-changes = استعارة التغييرات وتأجيل commit
    .search-title = نسخ ملفات من branch آخر في Git دون commit
    .search-description = جلب ملفات محددة من branch آخر في Git دون الـ commits الخاصة به. يضعها GitComet في stage لتمكن مراجعتها قبل تنفيذ commit.
    .description = تطبيق ملفات محددة من branch آخر دون جلب الـ commits الخاصة به. يضع GitComet التغييرات المختارة في stage على الـ branch الحالي لتمكن مراجعتها قبل إنشاء commit.
    .feature = استكشاف إجراءات المستودع
    .step-1 = أثناء العمل على main، يُقارَن الـ branch الخاص بالميزة بـ main لمعرفة الملفات المختلفة.
    .step-2 = يُنقر مع الضغط على Ctrl على الملفات المتغيّرة المطلوب جلبها، وتُترك الملفات الأخرى دون تحديد.
    .step-3 = يُختار Apply changes. وعند السؤال عمّا إذا كان ينبغي تنفيذ commit للتغييرات المطبَّقة، يُختار No.
    .step-4 = بالعودة إلى شجرة العمل، تكون التغييرات المحددة في stage على main، ولم يُنشأ أي commit جديد.
    .step-5 = تُراجَع الفروق الموجودة في stage، وتُعدَّل التغييرات عند الحاجة، ثم يُنفَّذ commit عند الجاهزية.

# Video “Diffs You Can Actually Read”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-diffs = فروق يمكن قراءتها فعلًا
    .search-title = فروق Markdown وMermaid والصور في Git
    .search-description = مراجعة Markdown بعد عرضه ومخططات Mermaid والجداول وتغييرات الصور جنبًا إلى جنب في GitComet، أو العودة إلى النص المصدري.
    .description = مراجعة Markdown بعد عرضه ومخططات Mermaid والجداول وتغييرات الصور في GitComet. تمكن مقارنة ما قبل وما بعد جنبًا إلى جنب، أو العودة إلى النص المصدري عند الحاجة إلى التعديل الدقيق.
    .feature = استكشاف أدوات الفروق والمعاينة
    .step-1 = يُفتح مستند Markdown متغيّر في عرض الفروق. وتعرض المعاينة المستند منسّقًا، بما فيه الجداول ومخططات Mermaid.
    .step-2 = يتيح Alt+S مقارنة النسختين المنسّقتين قبل التغيير وبعده جنبًا إلى جنب.
    .step-3 = يتيح الانتقال إلى النص المصدري فحص ما تغيّر بالضبط في Markdown وفي صياغة المخطط.
    .step-4 = تُفتح صورة SVG المتغيّرة لمقارنة النسختين بصريًا جنبًا إلى جنب.

# Video “Diff the Code, Not the Lines”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-difftastic = مقارنة الشيفرة، لا الأسطر
    .search-title = فروق Difftastic البنيوية مدمجة في واجهة Git رسومية
    .search-description = فروق Difftastic البنيوية مدمجة في GitComet: تظهر الرموز المتغيّرة لا الأسطر، ويسهل تمييز التغييرات التي تخص التنسيق وحده. دون تثبيت إضافي.
    .description = مقارنة بنية الشيفرة باستخدام Difftastic المدمج في GitComet 0.3.1. تظهر الرموز المتغيّرة في مكوّن أُضيف حوله غلاف، ويظهر تعديل داخل HTML أُعيد تنسيقه، وتُعرف التغييرات التي تخص التنسيق وحده. متاح في العرض المقسّم والعرض المضمّن دون تثبيت إضافي.
    .feature = استكشاف Difftastic في GitComet
    .step-1 = يُفتح مكوّن TSX المتغيّر في عرض الفروق سطرًا بسطر. يؤدي الغلاف الجديد وتغيّر المسافات البادئة إلى تعليم معظم المكوّن كأنه تغيّر.
    .step-2 = تُفتح قائمة الترس في عارض الفروق ويُختار Difftastic ضمن Diff engine. يتركّز الإبراز الآن على الرموز المتغيّرة، وتبقى الشيفرة التي لم تتغيّر سهلة القراءة.
    .step-3 = يُفتح ملف HTML الذي أُعيد تنسيقه. يُبرز Difftastic تغيّر الحد الأدنى لطول كلمة المرور من 8 إلى 12 وسط التفاف الأسطر.
    .step-4 = تُفتح دالة تنسيق الأسعار التي أُعيد تنسيقها. يعرض GitComet العبارة «No syntactic changes; text differs»، ويتيح Show line changes فحص تعديلات النص.
    .step-5 = يفتح Ctrl+, نافذة Settings، ومنها يُختار Diff ثم Difftastic ضمن Diff engine ليصبح الخيار الافتراضي. ويعمل في العرض المقسّم والعرض المضمّن.

# Video “Don’t Miss What’s New, Fetch Automatically”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-auto-fetch = متابعة كل جديد عبر fetch التلقائي
    .search-title = git fetch تلقائي لكل مستودع مفتوح
    .search-description = عند تفعيل fetch التلقائي، ينفّذ GitComet عملية fetch لكل مستودع مفتوح في الخلفية، فتظهر الـ commits الجديدة على كل علامة تبويب.
    .description = عند تفعيل fetch التلقائي، ينفّذ GitComet عملية fetch لكل مستودع مفتوح في الخلفية، فتظهر الـ commits الجديدة على كل علامة تبويب. ويتيح GitComet 0.3.3 أيضًا إصلاح رسالة commit أقدم، وإخفاء مستودع بعيد، وقصر السجل على branch واحد، وفتح branch في worktree.
    .feature = استكشاف إجراءات المستودع
    .step-1 = يفتح Ctrl+, نافذة Settings، ومنها يُختار Remotes ويُفعَّل Automatically fetch repositories. ثم يُحدَّد عدد الدقائق بين كل fetch والذي يليه.
    .step-2 = ينفّذ GitComet عملية fetch لكل مستودع مفتوح في الخلفية دون pull. وتعرض كل علامة تبويب عدد الـ commits الواردة، ويعرض الشريط الجانبي مدى تأخر main وتقدّمه.
    .step-3 = يُحدَّد commit يسبق الحالي بثلاثة commits ويُنقر على القلم في Commit details. يُصحَّح الخطأ الإملائي في رسالته ويُضغط Ctrl+Enter لتحديث الـ commit.
    .step-4 = يُنقر بزر الفأرة الأيمن على مستودع بعيد في الشريط الجانبي ويُختار Hide from history graph. بعدها لا تظهر الـ branches الخاصة به في السجل.
    .step-5 = يُنقر بزر الفأرة الأيمن على branch ويُختار Focus لعرض سجله وحده. ويعيد Stop focus الرسم البياني الكامل.
    .step-6 = يُنقر بزر الفأرة الأيمن على branch ويُختار Open in new worktree، ثم يُضغط Enter لإضافته. وإذا كان الـ branch مفتوحًا من قبل في worktree، فإن Open worktree ينتقل مباشرة إلى علامة تبويبه.

# Video “Keep Your Hands on the Keyboard”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-keyboard = العمل دون رفع اليدين عن لوحة المفاتيح
    .search-title = اختصارات لوحة المفاتيح في Git: المراجعة وstage وpush
    .search-description = مراجعة commit، وتنفيذ stage للتغييرات كتلةً كتلة، ثم commit وpush عبر اختصارات لوحة المفاتيح في GitComet 0.3.4. ويمكن العثور على أي اختصار في ورقة مرجعية قابلة للبحث.
    .description = مراجعة commit، وتنفيذ stage للعمل كتلةً كتلة، ثم push دون لمس الفأرة في GitComet 0.3.4. يمكن العثور على الاختصارات بحسب الإجراء أو المفتاح في الورقة المرجعية القابلة للبحث، وتجاهل سطر تصحيح متبقٍّ، وتنفيذ commit وpush دفعة واحدة.
    .feature = استكشاف مسار العمل بلوحة المفاتيح
    .step-1 = يفتح Ctrl+/ الورقة المرجعية لاختصارات لوحة المفاتيح. يمكن البحث بحسب الإجراء أو المفتاح، ثم يغلقها Esc.
    .step-2 = يُحدَّد commit في الرسم البياني ويُضغط Enter لفتح ملفاته. ويفتح Enter مرة أخرى عرض الفروق، ثم يُستخدم Down للتنقل بين التغييرات.
    .step-3 = يعود Esc إلى الرسم البياني. ويحدّد Up العنصر Uncommitted changes، ثم يفتح Enter تغييرات العمل الحالية.
    .step-4 = يضع S كتلة التغييرات المحاطة بإطار في stage. ويجري الانتقال بين الكتل المتبقية ووضع ما يلزم منها في stage.
    .step-5 = يتجاهل U سطر التصحيح المتبقي. ويُفتح الملف التالي تلقائيًا، فيُتجاهل التغيير غير المرغوب فيه أيضًا.
    .step-6 = تُكتب رسالة commit ويُضغط Ctrl+Shift+Enter لتنفيذ commit وpush دفعة واحدة. وبالعودة إلى الرسم البياني يظهر الـ commit متزامنًا مع origin.

# Video “Review Pull Requests Without a Browser”, on its page and wherever it is shown. The search title is followed by “ | GitComet”.
# origin: ai
video-pro-review = مراجعة طلبات السحب دون متصفح
    .search-title = مراجعة طلبات السحب وتنفيذ merge لها من واجهة Git رسومية
    .search-description = مراجعة طلب سحب في GitComet Pro: تعليم الملفات كمُراجَعة، والتعليق على سطر، والموافقة وتنفيذ merge دون متصفح، ثم الاطلاع على وكلاء البرمجة.
    .description = اختيار طلب سحب في GitComet Pro، وقراءته في عرض الفروق في GitComet، والتعليق على سطر، والموافقة عليه وتنفيذ merge له دون فتح متصفح. ثم الاطلاع على وكلاء البرمجة في History وكتابة رسالة commit بالذكاء الاصطناعي الخاص بك.
    .feature = استكشاف المراجعة في GitComet Pro
    .step-1 = يُفتح Explore ويُختار Pull requests. تعرض القائمة طلبات السحب التي تنتظر المراجعة. يُحدَّد أحدها لقراءة وصفه والمحادثة فيه، ثم يُختار Review.
    .step-2 = تُفتح الملفات المتغيّرة في طلب السحب في عرض الفروق في GitComet. ويعلّم R كل ملف كمُراجَع أثناء القراءة، وتعرض قائمة الملفات عدد ما أُنجز.
    .step-3 = يُحدَّد سطر ويُضغط C للتعليق عليه. يُبقي Save as draft التعليق على الجهاز حتى انتهاء المراجعة، وينشره Comment فورًا.
    .step-4 = يُختار Finish review. بعد مراجعة كل الملفات ومع وجود مسودة واحدة منتظرة، يُختار Approve and finish. يُرسَل الحكم والمسودة إلى المنصة معًا، ولا يؤدي إنهاء المراجعة إلى merge أبدًا.
    .step-5 = تُفتح علامة التبويب Checks في طلب السحب للتأكد من نجاح الفحوص، ثم يُنفَّذ merge له مباشرة من GitComet.
    .step-6 = في History، تظهر جلسات وكلاء البرمجة بجوار الـ commits التي تمسّها مع حالتها. ويتيح النقر بزر الفأرة الأيمن على جلسة إحضارها إلى الواجهة، أو نسخ أمر استئنافها، أو فتح طرفية في مكانها.
    .step-7 = يوضع تغيير في stage وتُستخدم أيقونة الشرارة في مربع رسالة commit. يوضّح تلميحها ما يُرسَل وأي مزوّد يجيب، ويبقى الذكاء الاصطناعي متوقفًا إلى أن يُفعَّل.

# How long a video is.
# $seconds: a whole number, such as 44.
# origin: ai
video-length = { $seconds ->
        [zero] { $seconds } ثانية
        [one] ثانية واحدة
        [two] ثانيتان
        [few] { $seconds } ثوانٍ
        [many] { $seconds } ثانية
       *[other] { $seconds } ثانية
    }
