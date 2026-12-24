# Merge tool page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
merge-tool-page = أداة merge وdifftool لـ Git | GitComet
    .description = أداة merge ثلاثية تحلّ التعارضات الواضحة تلقائيًا، وبديل مباشر لـ KDiff3 وMeld في دور git mergetool وgit difftool.
    .og-title = أداة merge في GitComet
    .og-description = مساعدة في حل التعارضات الثلاثية، ومحاذاة يدوية للأسطر، وبديل مباشر لـ git mergetool وdifftool يعمل أيضًا في CI دون واجهة رسومية.
    .breadcrumb = أداة merge

# Merge tool page: the page heading.
# origin: ai
merge-tool-heading = أداة merge لـ Git مخصّصة للتعارضات التي تحتاج إلى قرار بشري

# Merge tool page: the introduction under the heading.
# origin: ai
merge-tool-intro = تغيّرت المسافات البيضاء. تغيّر أحد الجانبين ولم يتغيّر الآخر. وصل التعديل نفسه مرتين. يحلّ GitComet هذه التعارضات لحظة فتح الملف، ولا يترك إلا ما يحتاج فعلًا إلى قرار.

# Merge tool page: text.
# origin: ai
merge-tool-use-as-mergetool = استخدامه كأداة mergetool

# Merge tool page: text.
# origin: ai
merge-tool-how-resolution-works = كيف يعمل الحل

# Merge tool page: a name for screen readers.
# origin: ai
merge-tool-shot-merge-conflict-demonstration-label = عرض توضيحي لتعارض merge

# Merge tool page, Resolution section: the small label above the section heading.
# origin: ai
merge-tool-resolver-kicker = الحل

# Merge tool page, Resolution section: the section heading.
# origin: ai
merge-tool-resolver-title = مساعدة، لا أتمتة كاملة

# Merge tool page, Resolution section: the introduction.
# origin: ai
merge-tool-resolver-lead = عند فتح ملف فيه تعارضات، يطبّق GitComet عليه مجموعة صغيرة من القواعد. لا تعمل أي قاعدة إلا حين تكون النتيجة واضحة بلا لبس، ولذلك تطابق حلوله ما كان سيُختار يدويًا.

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-identical-sides = جانبان متطابقان
    .body = التغيير نفسه موجود في الـ branch الأول والثاني، فلا يوجد ما يُختار بينهما.

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-only-one-side-changed = تغيّر جانب واحد فقط
    .body = ما زال أحد الـ branches مطابقًا للأصل المشترك، وتغيّر الآخر. التغيير هو الجواب، أيًّا كان الجانب الذي جاء منه.

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-split-into-smaller-chunks = التقسيم إلى أجزاء أصغر
    .body = يُقسَّم التعارض الكبير إلى أجزاء على مستوى السطر، ويُنفَّذ merge للأجزاء التي لم تعد متعارضة.

# Merge tool page, Resolution section: a note.
# origin: ai
merge-tool-resolver-note = يبقى كل ما عدا ذلك مفتوحًا في انتظار القرار.

# Merge tool page, Controls section: the small label above the section heading.
# origin: ai
merge-tool-controls-kicker = عناصر التحكم

# Merge tool page, Controls section: the section heading.
# origin: ai
merge-tool-controls-title = والباقي قرار بشري

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-three-columns-output = ثلاثة أعمدة ونتيجة
    .body = الأصل والمحلي والبعيد جنبًا إلى جنب، والنتيجة بعد الحل في جزء قابل للتحرير أسفلها. الصفوف متحاذية، فتجري المقارنة على السطر نفسه في الأعمدة الثلاثة. ويمكن الانتقال إلى عرض ثنائي بضغطة واحدة.

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-pick-side-both = اختيار جانب، أو الجانبين معًا
    .body = تأخذ المفاتيح <kbd>A</kbd> و<kbd>B</kbd> و<kbd>C</kbd> و<kbd>D</kbd> الأصل أو جانبنا (ours) أو جانبهم (theirs) أو الجانبين معًا. يمكن تطبيق اختيار واحد على كل التعارضات المتبقية دفعة واحدة، أو التراجع عن قرار بعينه من خلال سجل التراجع الخاص بالجلسة.

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-jump-what-unresolved = الانتقال إلى ما لم يُحلّ
    .body = يتخطّى <kbd>Shift</kbd>+<kbd>F2</kbd> و<kbd>Shift</kbd>+<kbd>F3</kbd> كل ما حُسم من قبل. ويعرض عمود جانبي عام موضع العمل المتبقي.

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-align-lines-by-hand = محاذاة الأسطر يدويًا
    .body = عندما تخطئ المحاذاة التلقائية في قراءة نقل كبير، تُحدَّد الأسطر المتقابلة ثم يُضغط <kbd>Ctrl</kbd>+<kbd>Y</kbd>، وهي المساعدة اليدوية نفسها التي يقدّمها KDiff3. ويمسح <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Y</kbd> كل المحاذاات.

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-split-join-conflicts = تقسيم التعارضات وضمّها
    .body = يمكن تقسيم تعارض واحد إلى اثنين عندما تجمع الأداة تعديلات لا علاقة بينها، أو ضمّ تعارض إلى جاره عندما ينبغي البتّ فيهما معًا.

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-not-just-text = ليس النص وحده
    .body = لتعارضات الملفات الثنائية، وتعارضات الإبقاء أو الحذف، وتعارضات add/add بلا أصل مشترك، عرضٌ مصمّم لكل قرار منها بدلًا من جدار من العلامات.

# Merge tool page, Setup section: the small label above the section heading.
# origin: ai
merge-tool-setup-kicker = الإعداد

# Merge tool page, Setup section: the section heading.
# origin: ai
merge-tool-setup-title = بديل مباشر لـ KDiff3 وMeld

# Merge tool page, Setup section: the introduction.
# origin: ai
merge-tool-setup-lead = يسجّل أمر واحد GitComet في دور <code>git mergetool</code> و<code>git difftool</code> معًا. يكتب مدخلًا دون واجهة رسومية وآخر رسوميًا، ويضبط <code>guiDefault</code> على <code>auto</code>، فيختار Git النافذة عند توفّر شاشة، والخوارزمية عند غيابها.

# Merge tool page, Setup section: the title above a block of commands, and what its Copy button copies.
# origin: ai
merge-tool-setup-configure-git = إعداد Git
    .copy = أمر إعداد mergetool

# Merge tool page, Setup section: a note.
# origin: ai
merge-tool-setup-note = يُضاف <code>--local</code> لإعداد المستودع الحالي وحده، أو <code>--dry-run</code> لطباعة الأوامر دون تطبيقها. يمكن تكرار الإعداد بأمان، وتُحفظ نسخة احتياطية من كل قيمة يستبدلها.

# Merge tool page, Setup section: the title above a block of commands, and what its Copy button copies.
# origin: ai
merge-tool-setup-undo = التراجع عن الإعداد
    .copy = أمر إزالة تثبيت mergetool

# Merge tool page, Setup section: a note.
# origin: ai
merge-tool-setup-note-2 = تعيد إزالة التثبيت الإعدادات السابقة، ولا تمسّ أي إعداد جرى تغييره يدويًا.

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-existing-scripts-keep-working = تستمر السكربتات الحالية في العمل
    .body = يقبل GitComet صيغ المعاملات في KDiff3 وMeld: خيارات التسميات <code>--L1</code> و<code>--L2</code> و<code>--L3</code>، و<code>-o</code> و<code>--output</code>، والمسارات بحسب الموضع.

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-works-without-display = يعمل دون شاشة
    .body = يحلّ <code>gitcomet mergetool --auto</code> ما يمكن حلّه بأمان، وينتهي بالرمز 0 إذا أصبح الملف نظيفًا، وبالرمز 1 إذا بقيت علامات. ويمكن استخدامه من سكربت أو من مهمة CI.

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-configurable-match-team = قابل للضبط بما يناسب الفريق
    .body = علامات تعارض بأسلوب <code>merge</code> أو <code>diff3</code> أو <code>zdiff3</code>، وحساب الفروق بخوارزمية Myers أو histogram، وحجم العلامات بحسب الاختيار.

# Merge tool page, Correctness section: the small label above the section heading.
# origin: ai
merge-tool-correctness-kicker = الصحة

# Merge tool page, Correctness section: the section heading.
# origin: ai
merge-tool-correctness-title = على أداة merge أن تكون صحيحة النتائج

# Merge tool page, Correctness section: the introduction.
# origin: ai
merge-tool-correctness-lead = لا قيمة للمساعدة في الحل ما لم تكن جديرة بالثقة. يُختبر محرّك merge في GitComet على 212 حالة merge مختلفة، نُقل معظمها من مجموعة اختبارات merge الخاصة بـ <a class="feature-inline-link" href="https://github.com/libgit2/libgit2" target="_blank" rel="noreferrer noopener">libgit2</a>.

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-parity-git = تطابق مع نتائج Git
    .body = مع كل تغيير، يقارن التكامل المستمر نتائج merge في GitComet باختبارات merge الخاصة بـ Git نفسه.

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-end-end-tool-tests = اختبارات شاملة للأداة
    .body = تشغّل مهمة منفصلة GitComet عبر استدعاءات حقيقية لـ <code>git mergetool</code> و<code>git difftool</code>.

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-regression-corpus = مجموعة اختبارات الانحدار
    .body = تُشغَّل مجموعة الاختبارات مع كل طلب سحب، فيبقى الحل الذي كان صحيحًا بالأمس صحيحًا اليوم.

# Merge tool page, FAQ section: the section heading.
# origin: ai
merge-tool-faq-title = أسئلة عن استخدامه كأداة merge

# Merge tool page: the section heading.
# origin: ai
merge-tool-try-title = يمكن ضبطه كأداة mergetool.

# Merge tool page: text.
# origin: ai
merge-tool-try-then-find-out-next = وعند التعارض التالي يتّضح كم منها لم يكن بحاجة إلى نظر أصلًا.

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-can-i-use-gitcomet = هل يمكن استخدام GitComet كأداة git mergetool؟
    .answer = نعم. يسجّل الأمر gitcomet setup برنامج GitComet كأداة mergetool وdifftool، بواجهة رسومية ودونها، ويضبط guiDefault على auto، فيختار Git النسخة الرسومية عند توفّر شاشة، والنسخة الأخرى عند غيابها. يمكن تكرار الأمر بأمان، ويعيد gitcomet uninstall الإعدادات السابقة.

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-gitcomet-drop-replacement-kdiff3 = هل يحلّ GitComet محلّ KDiff3 أو Meld مباشرة؟
    .answer = نعم. يقبل GitComet صيغ الاستدعاء في KDiff3 وMeld، بما فيها خيارات التسميات L1 وL2 وL3 وخيارات الإخراج والمعاملات بحسب الموضع، فتستمر السكربتات وإعدادات Git الحالية في العمل.

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-does-merge-tool-resolve = هل تحلّ أداة merge التعارضات تلقائيًا؟
    .answer = يطبّق GitComet عند فتح ملف فيه تعارضات مجموعة صغيرة من القواعد المتحفّظة: تطابق الجانبين، وتغيّر جانب واحد فقط بالنسبة إلى الأصل المشترك، والاختلاف في المسافات البيضاء وحدها. ويمكنه أيضًا تقسيم تعارض كبير إلى أجزاء أصغر على مستوى السطر يُنفَّذ لها merge بعد ذلك دون تعارض. وكل ما لا يثق في نتيجته يبقى مفتوحًا في انتظار القرار.

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-can-gitcomet-merge-without = هل يستطيع GitComet تنفيذ merge دون جلسة رسومية؟
    .answer = نعم. للأمر mergetool وضع --auto الذي يحلّ ما يمكن حلّه، وينتهي بالحالة 0 إذا حُلّ الملف بالكامل، وبالحالة 1 إذا بقيت علامات تعارض، ولذلك يصلح للسكربتات ولـ CI.
