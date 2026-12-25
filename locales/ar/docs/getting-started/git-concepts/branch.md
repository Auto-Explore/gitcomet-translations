---
title: "branch"
description: "ما هي الـ branches في Git، وكيف تتحرك، وكيف يعمل التتبع بين الـ branches المحلية والبعيدة. مع طريقة تحديث branch أو تنفيذ push له من دون checkout، واستخدام Git Flow في GitComet."
section: Getting Started
sectionTitle: "الخطوات الأولى"
reviewedVersion: "0.4.0"
sectionOrder: 3
order: 12
origin: ai
---

الـ branch (الفرع) هو خط تطوير له اسم داخل [المستودع](../repository/). عمليًا، الـ branch هو تسمية تشير إلى commit، وعند إضافة commits جديدة إليه تتقدم التسمية معها.

الـ branches من الأفكار الأساسية في Git لأنها تسمح بالعمل على تغيير من دون التأثير في غيره. يكون العمل المشترك المستقر عادةً في `main`، بينما يمكن تطوير الميزات الجديدة في `feature/login` وإصلاح الأخطاء في `fix/startup-crash`. ويعطي كل branch لهذا العمل مكانه الخاص في سجل الـ commits.

## لماذا توجد الـ branches

تسهّل الـ branches ما يلي:

- العمل على الميزات أو الإصلاحات أو التجارب بشكل مستقل
- إبقاء العمل غير المكتمل منفصلًا عن الكود المستقر
- التعاون من دون أن ينفّذ الجميع commit مباشرة في خط السجل نفسه
- مراجعة التغييرات قبل تنفيذ merge لها في branch مشترك

من دون الـ branches، ستحدث كل التغييرات في سجل واحد متصل. وسرعان ما تصعب إدارة ذلك، خصوصًا عندما يعمل عدة أشخاص في المستودع نفسه.

## كيف يمكن تصوّر الـ branch

يمكن تصوّر الـ branch كاسم متحرك مرتبط بآخر commit في خط من العمل.

```text
A --- B --- C  main
            ^
            HEAD
```

في هذا المثال، يشير `main` إلى الـ commit `C`، ويوضح `HEAD` أن `main` هو الـ branch الحالي.

تنطبق الفكرة نفسها عند إضافة commit جديد إلى الـ branch الحالي. فمثلًا، إذا كان `main` يشير الآن إلى الـ commit `A` ثم أُنشئ فوقه commit جديد `B`، فإن:

- `A` هو الـ commit الأب لـ `B`
- `B` يصبح الـ commit الجديد الذي يشير إليه الـ branch `main`
- `HEAD` يتحرك مع `main` ويشير الآن إلى `B`

```text
Before:

A  main
^
HEAD

After committing B on main:

A --- B  main
      ^
      HEAD
```

على سبيل المثال:

1. تكون البداية في `main`.
2. يُنشأ branch جديد اسمه `feature/login`.
3. يشير الاسمان في البداية إلى الـ commit نفسه.
4. يُضاف commit جديدان في `feature/login`.
5. يتقدم `feature/login` إلى الـ commits الجديدة، ويبقى `main` في مكانه.

```text
Before new work:

A --- B  main, feature/login

After two commits on feature/login:

A --- B  main
       \
        C --- D  feature/login
                 ^
                 HEAD
```

لهذا السبب تكون الـ branches خفيفة في Git. فعند إنشاء branch لا ينسخ Git المستودع كله، بل ينشئ في الأساس مؤشرًا آخر داخل الرسم البياني نفسه للـ commits.

## الـ branch الحالي

يكون العمل عادةً في branch حالي واحد، وهو الـ branch الذي تُضاف إليه الـ commits الجديدة.

عند الانتقال من branch إلى آخر، يحدّث Git شجرة العمل لتطابق الـ branch الجديد. ولهذا قد تتغير الملفات الظاهرة محليًا عند تبديل الـ branches.

```text
HEAD -> main

or after switching:

HEAD -> feature/login
```

العلاقة بين الـ branch الحالي و`HEAD` مشروحة في [السجل وHEAD](../history-and-head/)، وباختصار: يشير `HEAD` عادةً إلى الـ branch الذي نُفّذ له checkout.

## إنشاء الـ branches والتبديل بينها

يكون مسار العمل المعتاد كما يلي:

1. البدء من branch مثل `main`.
2. إنشاء branch جديد للعمل المطلوب.
3. تنفيذ commit للتغييرات في هذا الـ branch.
4. تنفيذ merge أو rebase لهذا العمل لاحقًا، بحسب مسار العمل في الفريق.

يبدأ الـ branch الجديد من الـ commit الحالي، ما لم يُحدَّد له مكان آخر صراحةً. ونقطة البداية هذه مهمة لأنها تحدد السجل الذي يبدأ منه الـ branch.

لا يحذف التبديل بين الـ branches أي commits، بل يغيّر خط التطوير المعروض والجاري العمل عليه. وإذا منع Git التبديل، فالسبب عادةً أن تغييرات لم يُنفَّذ لها commit ستُستبدل، ويجب أولًا تنفيذ commit أو stash لها أو تجاهلها.

## الـ branches بعد clone

عند تنفيذ [clone](../clone/) لمستودع، ينشئ Git نسخة محلية من سجل المستودع على الجهاز وينفّذ checkout لـ branch واحد يمكن العمل فيه.

في عملية clone عادية:

- يكون هناك branch محلي حالي واحد، وغالبًا ما يكون `main`
- يسجّل Git أيضًا معلومات الـ branches من المستودع البعيد
- يُسمّى هذا المستودع البعيد عادةً `origin`

أي أن clone لا يعني الاكتفاء بـ branch واحد دائمًا، بل يعطي branch محليًا للبداية مع إمكانية الوصول إلى بقية الـ branches في المستودع.

## الـ branches المحلية

الـ branch المحلي هو branch موجود في نسخة المستودع على هذا الجهاز.

هو الـ branch الذي:

- يجري التبديل إليه عند الانتقال إلى مهمة أخرى
- يُنفَّذ فيه commit مباشرة على الجهاز
- يُستخدم محليًا للعمل على الميزات أو الإصلاحات أو التجارب

إذا أُنشئ `feature/login` محليًا، فإنه يبقى على هذا الجهاز فقط إلى أن يُنفَّذ له push إلى مستودع بعيد.

## الـ branches البعيدة والتتبع

المستودعات المشتركة عبر خدمة مثل GitHub فيها أيضًا branches بعيدة. وتظهر عادةً في الاستخدام اليومي لـ Git بأسماء مثل `origin/main` أو `origin/feature/login`.

تساعد هذه الأسماء على معرفة:

- الـ branches الموجودة في المستودع البعيد
- هل الـ branch المحلي متقدم أم متأخر
- إلى أين سيذهب الـ push التالي ومن أين سيأتي الـ pull التالي

الـ branch المتتبِّع هو branch محلي معدّ ليتبع branch في مستودع بعيد. فمثلًا، يمكن أن يتتبع `main` المحلي `origin/main`.

```text
Local repository           Remote repository

main  ------------------>  origin/main
feature/login ---------->  origin/feature/login
experiment                 (no remote branch yet)
```

تمثل الأسهم أعلاه علاقات التتبع، لا نسخًا من المستودع كله.

عندما يتتبع branch محلي branch بعيدًا، يعرف Git أن:

- `git pull` يجب أن يجلب التغييرات من ذلك الـ branch البعيد إلى الـ branch المحلي
- `git push` يجب أن يرسل الـ commits المحلية إلى ذلك الـ branch البعيد
- أعداد التقدم والتأخر تُحسب بالمقارنة مع ذلك الـ branch البعيد

علاقة التتبع هذه من الأسباب التي تجعل العمل اليومي مع Git يبدو تلقائيًا بعد الإعداد الأول.

## الـ branch المحلي والـ branch المتتبِّع

المصطلحان مترابطان، لكنهما ليسا الشيء نفسه:

- الـ branch المحلي هو أي branch في المستودع المحلي.
- الـ branch المتتبِّع هو branch محلي أُعدّ له branch بعيد كـ upstream.

يعني ذلك:

- كل branch متتبِّع هو branch محلي
- ليس كل branch محلي branch متتبِّعًا

فمثلًا، يمكن إنشاء branch محلي تمامًا للتجارب لا يتتبع شيئًا، أو إنشاء branch مخصص لمتابعة `origin/feature/login`.

تركّز هذه الصفحة على نموذج الـ branches. لمعرفة المزيد عن جانب الشبكة، التفاصيل في [المستودع](../repository/) و[fetch وpull وpush](../fetch-pull-and-push/).

## الـ branches في GitComet

تساعد معلومات الـ branches في GitComet على الإجابة بسرعة عن أسئلة مهمة:

- ما هو الـ branch الحالي
- هل المعروض هو خط العمل الرئيسي أم branch جانبي
- ما علاقة العمل الحالي بالـ branches الأخرى وبالسجل المشترك
- هل الـ branch المحلي متصل بـ branch بعيد

هذا التمييز مهم لأن كثيرًا من عمليات Git يعتمد على الـ branch الحالي. فعمليات commit وpull وpush وmerge وrebase تحدث كلها ضمن branch محدد.

### تحديث branch أو تنفيذ push له من دون checkout

يُنقر بزر الفأرة الأيمن على branch محلي غير الـ branch الحالي ثم يُفتح **Update or push**:

| الإجراء | ما الذي يفعله |
| --- | --- |
| **Fast-forward to upstream** | ينقل الـ branch إلى الـ upstream كما كان في آخر fetch. |
| **Fetch and fast-forward** | ينفّذ fetch لذلك الـ branch من الـ upstream فقط، ثم ينقل الـ branch إليه. |
| **Push branch** | ينفّذ push للـ commits الموجودة في الـ branch إلى الـ upstream. وإذا لم يكن هناك upstream، يظهر مربع حوار لاختيار المستودع البعيد والـ branch. |
| **Set upstream branch** أو **Change upstream branch** | يربط الـ branch بـ branch بعيد. |

يقتصر كلا التحديثين على fast-forward، ولذلك لا ينشئان merge commit ولا يتجاهلان أي commits محلية. الـ branch المفتوح في worktree مرتبط يُحدَّث داخل ذلك الـ worktree، ويجب ألا تكون فيه تغييرات لم يُنفَّذ لها commit. توفّر لوحة الأوامر **Fetch and Fast-Forward Branch** و**Push Branch**.

لإدخال branch آخر إلى الـ branch الحالي، يُستخدم **Pull into current** في قائمة ذلك الـ branch؛ التفاصيل في [fetch وpull وpush](../fetch-pull-and-push/#pull-from-another-branch).

### حذف branch

عندما يرفض Git حذف branch، مثلًا لأنه لم يُنفَّذ له merge، يظهر إشعار بعنوان **Delete branch anyway?** يعرض الأمر الإجباري ويوفّر **Delete anyway** و**Cancel**.

### Git Flow

يشغّل GitComet Git Flow بنفسه، من دون الحاجة إلى تثبيت أي شيء، ويعمل مع المستودعات التي أُعدّت باستخدام git-flow AVH أو git-flow-next أو Sourcetree.

1. يُفتح **Repository Settings** ← **Git Flow**، ثم يُختار إعداد جاهز مثل **Classic** أو **GitHub flow** أو **GitLab flow**، وتُراجَع الـ branches، ثم يُختار **Set up**.
2. تُستخدم شارة **Git Flow** في شريط الإجراءات لبدء branch أو إنهائه أو تحديثه. وتضع قائمة الشارة الإجراء التالي الموصى به في البداية. يفتح `Cmd+Option+F` في macOS أو `Shift+Alt+F` في Windows وLinux القائمة نفسها.

ينفّذ كل أمر fetch أولًا ويعرض التعارضات المحتملة قبل التشغيل. ويمكن للإنهاء أن ينفّذ merge وينشئ tag وينفّذ push ويحذف الـ branch في خطوة واحدة. إذا أوقف تعارض أمرًا ما، يعرض شريط الإجراءات **Continue** و**Abort**. وبعد الإنهاء، يتوفر **Undo** ما دام لم يُنفَّذ push لأي شيء ولم يُزَل أي worktree.

الإعدادات الجاهزة وأنواع الـ branches والـ hooks وملف `.gitflow` المشترك موضحة في [دليل Git Flow](https://github.com/Auto-Explore/GitComet/blob/main/docs/git-flow.md).
