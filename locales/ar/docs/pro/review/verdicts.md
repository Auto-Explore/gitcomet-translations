---
title: "الموافقة أو طلب تغييرات"
navTitle: "الموافقة وطلب التغييرات"
description: "إنهاء مراجعة في GitComet Pro باستخدام Comment أو Approve أو Request changes، ومعرفة الأحكام التي تقبلها كل منصة."
section: pro-review
sectionTitle: "المراجعة"
sectionOrder: 104
order: 4
reviewedVersion: "1.1.0"
origin: ai
---

بعد قراءة طلب السحب، يؤدي إنهاء المراجعة إلى إرسال الحكم والملخص وكل المسودات إلى المنصة كمراجعة واحدة.

## إنهاء مراجعة

1. اختيار **Finish review** في الترويسة. ويُفتح أيضًا عند وضع العلامة يدويًا على آخر ملف.
2. التحقق من الملخص: عدد الملفات التي لم تُراجَع بعد، وعدد سلاسل النقاش المفتوحة، وعدد التعليقات المسودة التي ستُنشر.
3. اختيار حكم: **Comment** أو **Approve** أو **Request changes**. ولا تُعرض إلا الأحكام التي تقبلها المنصة لطلب السحب هذا.
4. كتابة ملخص عند الرغبة.
5. اختيار **Finish review**. فيُنشر الحكم والملخص والمسودات على المنصة.

ينطبق الحكم على النسخة التي تجري قراءتها. ولا ينفّذ الإرسال merge أبدًا؛ التفاصيل في [الفحوص وmerge](/pro/review/checks-and-merging/).

ينهي **Exit review** المراجعة بلا حكم ولا ينشر شيئًا.

بعد الإنهاء، تعرض علامة التبويب **Discussion** نتيجة المراجعة، مثل **You approved this** أو **You asked for changes**. ويفتح **Open pull request page** طلب السحب في Explore، حيث يمكن تنفيذ merge له.

لتغيير الحكم، تُنهى المراجعة من جديد بحكم مختلف.

## الأحكام بحسب المنصة

الدعم الخاص بكل إصدار موضّح في [جدول دعم المنصات](/gitcomet-pro/forge-support-matrix/).

| المنصة | الأحكام المتاحة |
| --- | --- |
| GitHub وGitHub Enterprise | Comment وApprove وRequest changes |
| GitLab | Comment وApprove. ويتوفر Request changes على GitLab 18.11 وما بعده. |
| Azure DevOps | Comment وApprove |
| Bitbucket Cloud | Comment وApprove وRequest changes |
| Bitbucket Data Center | Comment وApprove وRequest changes، ويُسجَّل الأخير باسم **Needs work** |
| Gitea وForgejo | Comment وApprove وRequest changes |

على GitHub، لا يمكن لصاحب طلب السحب إلا التعليق عليه، ولا تقبل مسودة طلب السحب إلا التعليقات. يعرض GitComet في الحالتين **Comment** وحده. ويُعرف المستخدم من حساب المنصة الذي يستخدمه الاتصال، لا من تسمية الاتصال.

## بلا منصة

لا توجد منصة يُرسَل إليها branch أو worktree أو نطاق. يعرض **Finish review** القرارات الثلاثة كلها، ويحتفظ **Record decision** بالقرار على الجهاز مع المحتوى الذي جرت قراءته.
