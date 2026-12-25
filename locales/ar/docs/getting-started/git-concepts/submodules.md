---
title: "submodules"
description: "ما الـ submodules في Git ولماذا تستخدمها المشاريع، وكيف يُبقي GitComet نسخة submodule متوافقة مع المستودع الأصل."
section: Getting Started
sectionTitle: "الخطوات الأولى"
reviewedVersion: "0.4.0"
sectionOrder: 3
order: 20
origin: ai
---

الـ submodule (الوحدة الفرعية) هو [مستودع](../repository/) Git مستقل يُتتبَّع عند نسخة محددة داخل مستودع أصل.

بعبارة أخرى، يمكن لمستودع أن يتضمن مستودعًا آخر كاعتماد متداخل دون دمج سجلَّيهما في مستودع واحد.

## لماذا تستخدم المشاريع submodules

تستخدم المشاريع submodules عندما يُراد تضمين مستودع آخر مع إبقائه مشروع Git مستقلًا بذاته.

قد يفيد ذلك عندما:

- يعتمد المشروع على مستودع آخر تجري صيانته بشكل منفصل.
- يُعاد استخدام مكوّن مشترك في عدة مستودعات.
- يُراد للمشروع الأصل أن يتحكم بدقة في نسخة المستودع المتداخل التي يستخدمها.

الـ submodules إحدى طرق ربط المستودعات، لكنها غالبًا أكثر تقدمًا من مسارات عمل Git الأساسية.

## ما الذي يخزّنه المستودع الأصل

لا ينسخ المستودع الأصل سجل الـ submodule الكامل إلى سجل ملفاته العادي.

بدلًا من ذلك، يسجّل مرجعًا إلى commit محدد في مستودع الـ submodule. أي أن المستودع الأصل يقول فعليًا: «هنا تُستخدم هذه النسخة بالضبط من المستودع المتداخل».

عند تحديث الـ submodule، يسجّل المستودع الأصل مرجعًا جديدًا إلى commit أحدث في الـ submodule.

## لماذا قد تكون الـ submodules مربكة

الـ submodules قوية، لكنها تضيف طبقة أخرى من حالة Git تجب متابعتها.

عند العمل مع submodules، غالبًا ما ينبغي تذكّر ما يلي:

- المستودع الأصل والـ submodule مستودعان منفصلان.
- لكل منهما سجله وحالته.
- تحديث محتوى الـ submodule يختلف عن تنفيذ commit لمرجعه في المستودع الأصل.

## ما الذي ينبغي الانتباه إليه

إذا كان المستودع يستخدم submodules، فمن الأمور الشائعة التي ينبغي الانتباه إليها:

- تنفيذ clone للمستودع بطريقة تهيّئ الـ submodules أيضًا.
- ملاحظة متى يشير المستودع الأصل إلى commit في الـ submodule يختلف عن الموجود حاليًا على القرص.
- تذكّر تنفيذ commit لتغييرات الـ submodule ولمرجعه المحدّث في المستودع الأصل عند الحاجة.

لمن هو جديد على Git، يكفي فهم أن الـ submodule مستودع مرتبط داخل مستودع آخر، وأن إدارته تتطلب عناية أكبر قليلًا من الملفات العادية.

## الـ submodules في GitComet

يعرض الشريط الجانبي الـ submodules وحالتها، مثل **2 ahead** أو **1 behind** أو **changes** أو **head mismatch**. يُستخدم **Open submodule** للعمل على المستودع المتداخل، و**Load submodule** عندما لا يكون مهيّأً، و**Change pointer** لاختيار النسخة التي يتتبعها الأصل.

يعرض GitComet ملخصات الفروق والفروق المضمّنة للـ submodules التي تغيّر مؤشرها. ويطلب الوثوق بالمستودع قبل تشغيل أوامر submodule. بعد تغيير المؤشر، ينبغي مراجعة مرجع الـ submodule المحدّث وتنفيذ commit له في المستودع الأصل.

### إبقاء الـ submodules متوافقة مع الأصل

يسجّل المستودع الأصل commit واحدًا لكل submodule. ويُبقي GitComet نسخة الـ submodule من المستوى الأول على ذلك الـ commit عندما ينقله الأصل. أما الـ submodules الأعمق فتُترك لـ Git.

- **بعد checkout أو pull أو merge أو reset من نوع hard أو استعادة stash**، ينفّذ GitComet checkout لكل submodule انتقل الـ commit المسجّل له، إذا كان الـ submodule على الـ commit القديم. ويبقى الـ submodule الذي يحتوي على تغييرات لم تُحفظ في commit في مكانه، ويظهر إشعار بذلك. لإيقاف هذا السلوك، يُلغى تحديد Global Settings ← **Change tracking** ← **Move submodules to their new commits**.
- **لإعادة submodule منقول إلى الـ commit المسجّل**، يُنقر عليه بزر الفأرة الأيمن ويُختار **Update to recorded commit**، أو يُختار **Use recorded** في تفاصيله.
- **تجاهل صف submodule** في قائمة التغييرات خارج الـ stage يستعيد المؤشر وينفّذ checkout للـ submodule عند ذلك الـ commit.

عندما قد يؤدي التحديث أو التجاهل إلى فقدان عمل في الـ submodule، يتوقف GitComet ويسأل أولًا. يمكن تنفيذ stash لتغييرات الـ submodule، أو حفظ الـ commit الخاص به في branch جديد باسم `gitcomet/kept-<commit>`، أو ترك العمل في مكانه.

### commit وpush مع submodules

لا يسجّل commit في المستودع الأصل التغييرات غير المحفوظة في commit داخل submodule. وعندما تكون في submodule تغييرات من هذا النوع في ملفات متتبَّعة، يسأل **Commit** عن الاختيار بين **Shelve and commit**، الذي ينفّذ لها stash في الـ submodule أولًا، و**Leave and commit**.

عندما يكون الأصل مفتوحًا في علامة تبويب أخرى، يعرض مربع commit في علامة تبويب الـ submodule الخيار **Record in** مع اسم الأصل، وهو مفعّل افتراضيًا: يسجّل الـ commit أيضًا الـ commit الجديد للـ submodule في المستودع الأصل. وينفّذ **Commit & Push** عملية push للـ submodule أولًا.

قبل أي push، يتحقق GitComet من أن commits الـ submodules التي ستُنشر موجودة في المستودع البعيد للـ submodule. وإذا كان بعضها مفقودًا، يتوقف الـ push ويظهر طلب يعرض تنفيذ push للـ submodule أولًا أو اختيار **Push anyway**. التفاصيل موضّحة في [أقسام الـ submodules في دليل push](https://github.com/Auto-Explore/GitComet/blob/main/docs/appearance-and-push.md#unpushed-submodule-commits).
