---
title: "الفحوص وmerge"
navTitle: "الفحوص وmerge"
description: "قراءة فحوص طلب السحب وتعليقاتها التوضيحية في Review، ثم تنفيذ merge أو التحديث أو استخدام merge التلقائي أو قائمة انتظار merge من Explore في GitComet Pro."
section: pro-review
sectionTitle: "المراجعة"
sectionOrder: 104
order: 5
reviewedVersion: "1.1.0"
origin: ai
---

تبيّن Review ما إذا كانت فحوص طلب السحب قد نجحت. أما merge فيجري في Explore حيث إجراءات طلب السحب.

## الفحوص في Review

تُفتح علامة التبويب **Evidence** أو يُستخدم المفتاح `E`. تعرض **Checks** كل فحص بإحدى الحالات **Passed** أو **Failed** أو **Running** أو **Waiting**. وتجمع **Annotations** تعليقات الفحوص التوضيحية بحسب الملف والسطر؛ ويعرض اختيار فحص تعليقاته وحدها.

تخص الفحوص نسخة محددة. عند قراءة نسخة أقدم، توضّح Evidence أن الفحوص تخص النسخة الأحدث على المنصة. ولا فحوص للـ branches والـ worktrees التي ليس لها طلب سحب.

## تنفيذ merge من Explore

يُفتح Explore من شريط الإجراءات، ثم **Pull requests**، ثم طلب السحب. وبعد إنهاء مراجعة، يؤدي **Open pull request page** في علامة التبويب **Discussion** ضمن Review إلى هناك أيضًا. تعتمد الإجراءات المعروضة على المنصة وإعدادات المستودع وصلاحيات المستخدم؛ والإجراء غير المتاح يوضّح السبب في تلميحه.

الدعم الخاص بكل إصدار موضّح في [جدول دعم المنصات](/gitcomet-pro/forge-support-matrix/).

| المنصة | طرق merge | إضافة إلى ذلك |
| --- | --- | --- |
| GitHub | merge وsquash وrebase | merge التلقائي، وقائمة انتظار merge على github.com، والتحديث عبر merge أو rebase |
| GitLab | merge وsquash | merge التلقائي، وmerge trains على GitLab 17.11 وما بعده، والتحديث عبر rebase |
| Azure DevOps | merge وsquash وrebase | الإكمال التلقائي |
| Bitbucket Cloud | merge وsquash | |
| Bitbucket Data Center | merge وsquash وrebase | |
| Gitea وForgejo | merge وsquash وrebase | التحديث عبر merge أو rebase |

يظهر **Join merge queue** و**Leave merge queue** عندما يستخدم مستودع GitHub قائمة انتظار merge. وينفّذ **Enable auto-merge** (وعلى Azure DevOps **Enable auto-complete**) merge لطلب السحب عند استيفاء متطلباته.

## التنظيف بعد merge

بعد merge، يسرد **Clean up leftovers?** الـ branch المحلي والـ branch البعيد والـ worktree المرتبط التي تركها طلب السحب، لاختيار ما يُحذف منها. التفاصيل في [بعد merge](/gitcomet-pro/explore/#after-a-merge).

## Actions وعمليات التشغيل

يسرد Explore ← **Actions** تشغيلات CI للمستودع. وحيث تدعم المنصة ذلك، يمكن قراءة سجلات المهام واستخدام **Re-run** و**Re-run failed jobs** و**Cancel run**. تُفتح المهمة المنتهية عند أول خطوة فاشلة، وتُحمَّل الخطوات الأخرى عند تحديدها.

## التعارضات

يعرض طلب السحب الذي فيه تعارضات **Conflicts** في ترويسة Review. يختار **Resolve merge** أو يضيف worktree محليًا فيه الـ branch الخاص بطلب السحب، وينفّذ merge للـ base فيه، فيمكن حل التعارضات هناك بأداة merge في GitComet. ولا يُنفَّذ push لأي شيء قبل أن يطلبه المستخدم. تغطي [أدوات الفروق وmerge](/diff-and-merge-tools/) أداة merge، وتغطي [ما يُرسَل وكيفية إيقاف الذكاء الاصطناعي](/pro/ai/) الخيار **Resolve using AI**.
