---
title: "GitHub"
description: "ربط GitComet Pro بـ github.com أو GitHub Enterprise Cloud مع تحديد موقع البيانات (GHE.com) أو GitHub Enterprise Server. تسرد الصفحة صلاحيات الرمز الدقيقة التي تحتاج إليها كل ميزة وشكل عنوان GHE.com."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 2
origin: ai
---

يعمل GitComet Pro مع **github.com** و**GitHub Enterprise Cloud مع تحديد موقع البيانات** (عنوان ينتهي بـ `.ghe.com`) و**GitHub Enterprise Server**. وتتوقف طريقة الاتصال على النوع المستخدم:

| نوع GitHub المستخدم | عنوانه | ما يُستخدم |
| --- | --- | --- |
| github.com، بما في ذلك مؤسسات Enterprise Cloud المستضافة عليه | `github.com` | تسجيل الدخول من المتصفح أو [رمز وصول شخصي](#create-a-fine-grained-token) |
| GitHub Enterprise Cloud مع تحديد موقع البيانات (GHE.com) | `SUBDOMAIN.ghe.com`، مثل `octocorp.ghe.com` | [رمز وصول شخصي](#connect-to-ghe-com). يتطلب GitComet Pro 1.0.6 أو أحدث. |
| GitHub Enterprise Server | عنوان الخادم الخاص | رمز وصول شخصي. التفاصيل في [دعم الإصدارات](../../forge-support-matrix/#opening-a-private-pull-request-on-github-enterprise-server). |

إذا لم يكن النوع المستخدم معروفًا، يكفي النظر إلى عنوان أي مستودع في المتصفح. إذا بدأ بـ `https://github.com/` فهو github.com، حتى لو كانت الشركة تدفع مقابل GitHub Enterprise. وإذا انتهى بـ `.ghe.com` فالخطوات في [الاتصال بـ GHE.com](#connect-to-ghe-com).

## تسجيل الدخول من المتصفح

يعمل تسجيل الدخول من المتصفح مع github.com فقط.

1. فتح Global Settings (`Cmd+,` في macOS و`Ctrl+,` في Windows وLinux) واختيار **Forge connections**.
2. اختيار **Create connection** ثم **GitHub** ثم **Connect GitHub**.
3. يعرض GitComet Pro رمزًا. يُفتح GitHub عند الاستعداد، ويُدخَل الرمز، ثم يُصرَّح لـ GitComet Pro.
4. الرجوع إلى GitComet Pro. يكون الاتصال قد حُفظ ويسرد المستودعات.

وصول GitHub App والموافقة المحلية منفصلان. يغيّر **Choose repositories on GitHub** المستودعات التي يمكن للتطبيق الوصول إليها، وتظل الموافقة على كل منها مطلوبة على هذا الجهاز.

## إنشاء رمز دقيق الصلاحيات

يقتصر رمز الوصول الشخصي دقيق الصلاحيات على المستودعات والصلاحيات المختارة. يعمل GitComet Pro مع هذا الرمز على github.com وGHE.com وإصدارات GitHub Enterprise Server التي توفره.

1. في GitComet Pro، يُختار **Create connection** ثم **GitHub** ثم **Use a token**. ولـ GHE.com أو GitHub Enterprise Server، يُدخَل العنوان أولًا في **Instance URL (HTTPS)**.
2. اختيار **Create token in browser**. تُفتح صفحة **New fine-grained personal access token** في GitHub على ذلك العنوان. ويمكن الوصول إليها أيضًا من صورة الملف الشخصي في GitHub: **Settings → Developer settings → Personal access tokens → Fine-grained tokens**.
3. إدخال اسم، مثل `GitComet Pro`، وتاريخ انتهاء.
4. ضمن **Resource owner**، يُختار الحساب أو المؤسسة التي تملك المستودعات. يصل الرمز دقيق الصلاحيات إلى مستودعات مالك واحد. ويمكن للمؤسسة أن تشترط موافقة أحد مالكيها قبل أن يعمل الرمز.
5. ضمن **Repository access**، يُختار **All repositories** أو **Only select repositories**.
6. ضمن **Permissions → Repository permissions**، تُضبط الصلاحيات المذكورة في القسم التالي. وتُترك كل الصفوف الأخرى على **No access**.
7. اختيار **Generate token** ثم نسخ الرمز فورًا. يعرضه GitHub مرة واحدة فقط.

### صلاحيات الرمز

| صلاحية المستودع | الوصول | فيمَ يستخدمها GitComet Pro |
| --- | --- | --- |
| **Metadata** | **Read-only** | سرد المستودعات وقراءة إعداداتها. يحددها GitHub تلقائيًا. |
| **Contents** | **Read and write** | قراءة الملفات والـ commits والـ branches والفروق. تشمل صلاحية الكتابة تنفيذ merge، وتحديث الـ branch الخاص بطلب السحب، وتطبيق تغيير مقترح، وحذف الـ branch الخاص بطلب سحب تم merge له. |
| **Pull requests** | **Read and write** | سرد طلبات السحب والمراجعات وسلاسل المراجعة وفتحها. تشمل صلاحية الكتابة إنشاء طلبات السحب وتعديلها، والتعليقات والمراجعات والتسميات وطلبات المراجعين. |
| **Issues** | **Read and write** | سرد المشكلات والتسميات والمكلَّفين وفتحها. تشمل صلاحية الكتابة إنشاء المشكلات وتعديلها وإغلاقها، والتعليقات والتسميات والمكلَّفين. |
| **Actions** | **Read and write** | سرد مسارات العمل والتشغيلات والمهام والسجلات والنواتج. تشمل صلاحية الكتابة بدء التشغيلات وإعادة تشغيلها وإلغاءها. |
| **Commit statuses** | **Read-only** | عرض الحالات التي تُبلغ بها خدمات أخرى على الـ commits في طلب السحب. |

تُضاف صلاحية أخرى عند الحاجة فقط:

- **Workflows: Read and write**: تلزم عندما يمس تغيير يُجرى من GitComet Pro ملفًا ضمن `.github/workflows`، مثل تطبيق تغيير مقترح على مسار عمل. من دونها يرفض GitHub هذه التغييرات.
- **Administration: Read-only**: عرض فرق المستودع عند طلب مراجعين. ومن دونها يمكن كتابة اسم الفريق يدويًا.
- **Administration: Read and write**: إضافة إلى ذلك، نشر مستودع محلي كمستودع جديد على GitHub.

يمكن اختيار مجموعة أضيق عند الحاجة إلى أقل من ذلك:

- **للتصفح فقط:** تُضبط **Contents** و**Pull requests** و**Issues** و**Actions** على **Read-only**. يمكن عرض طلبات السحب والمشكلات والتشغيلات، لكن كل إجراء يغيّر شيئًا يفشل بخطأ صلاحيات من GitHub.

لا يمنح الرمز أبدًا أكثر من صلاحيات الحساب نفسه على GitHub. إذا تعذّر تنفيذ merge لطلب سحب في المتصفح، فلن يتيحه رمز بصلاحية **Contents: Read and write** أيضًا.

### الفحوص مع رمز دقيق الصلاحيات

لا يوفر GitHub صلاحية **Checks** لرموز الوصول الشخصية دقيقة الصلاحيات، ولذلك يرفض أي رمز منها يطلب تشغيل فحص. يقرأ GitComet Pro 1.0.6 وما بعده فحوص طلب السحب عبر صلاحية **Actions** بدلًا من ذلك:

- تظهر **مهام GitHub Actions** في علامة التبويب **Checks** مع حالتها ومدتها وسجلاتها، كما مع أي رمز آخر.
- تظهر **حالات الـ commits** كالمعتاد.
- لا يمكن سرد **فحوص تطبيقات GitHub Apps الأخرى**، مثل خدمة لفحص الكود أو للنشر. وتذكر علامة التبويب **Checks** ذلك عندما يحتوي طلب السحب على أي منها.
- **التعليقات التوضيحية للفحوص** في Review غير متاحة.

عند الحاجة إلى فحوص التطبيقات الأخرى أو التعليقات التوضيحية، يُستخدم [رمز كلاسيكي](#use-a-classic-token) للاتصال بدلًا من ذلك.

يعرض GitComet Pro 1.0.5 والإصدارات الأقدم خطأً في علامة التبويب **Checks** مع رمز دقيق الصلاحيات.

## استخدام رمز كلاسيكي

يعمل **personal access token (classic)** حيثما تسمح المؤسسة بالرموز الكلاسيكية. يُنشأ واحد ضمن **Settings → Developer settings → Personal access tokens → Tokens (classic)** بهذه النطاقات:

| النطاق | فيمَ يستخدمها GitComet Pro |
| --- | --- |
| `repo` | كل ما في [جدول الصلاحيات](#token-permissions)، بما في ذلك تشغيلات الفحوص، لكل مستودع يمكن للحساب الوصول إليه. |
| `workflow` | تغيير الملفات ضمن `.github/workflows`. لا يُضاف إلا عند الحاجة إليه. |

إذا كانت المؤسسة تستخدم تسجيل الدخول الموحّد عبر SAML، يُختار **Configure SSO** بجانب الرمز على GitHub ويُصرَّح به للمؤسسة. وقبل ذلك، يخفي GitHub مستودعات تلك المؤسسة عن الرمز.

## الاتصال بالرمز

1. في **Forge connections**، يُختار **Create connection** ثم **GitHub** ثم **Use a token**.
2. ملء النموذج:
   - **Instance URL (HTTPS):** يُترك فارغًا لـ github.com. ولـ GHE.com يُدخَل عنوان المؤسسة، مثل `https://octocorp.ghe.com`. ولـ GitHub Enterprise Server يُدخَل عنوان الخادم.
   - **Personal / API / access token:** لصق الرمز.
   - **Repository URL (optional):** يُترك فارغًا.
3. اختيار **Connect with token**.

يتحقق GitComet Pro من الرمز بسؤال GitHub عن صاحبه، ثم يحفظه في سلسلة مفاتيح نظام التشغيل. لا يغادر الرمز الجهاز أبدًا إلا إلى GitHub.

عند حفظ الاتصال، تعرض قائمته **Repository access** المستودعات. يُحدد كل مستودع مطلوب في GitComet Pro للموافقة عليه على هذا الجهاز.

## الاتصال بـ GHE.com

يمنح GitHub Enterprise Cloud مع تحديد موقع البيانات المؤسسة عنوانًا خاصًا بها هو `SUBDOMAIN.ghe.com`. يتصل به GitComet Pro 1.0.6 وما بعده برمز.

1. تسجيل الدخول إلى المؤسسة في المتصفح على العنوان `https://SUBDOMAIN.ghe.com`.
2. [إنشاء رمز دقيق الصلاحيات](#create-a-fine-grained-token) هناك، أو [رمز كلاسيكي](#use-a-classic-token). لا يعمل رمز من github.com على GHE.com: فهما خدمتان منفصلتان بحسابات منفصلة.
3. [الاتصال بالرمز](#connect-with-the-token) مع إدخال `https://SUBDOMAIN.ghe.com` في **Instance URL (HTTPS)**. يُدخَل العنوان الظاهر في المتصفح دون أي مسار. ويجد GitComet Pro الـ API على `api.SUBDOMAIN.ghe.com` بنفسه.

ما يختلف على GHE.com:

- **تسجيل الدخول من المتصفح غير متاح.** يكون زر الاتصال معطّلًا ويعرض النموذج العبارة **Browser sign-in is unavailable for this host in this build**. يُستخدم رمز.
- **تدير المؤسسة الحسابات.** يحمل اسم المستخدم الرمز القصير للمؤسسة، مثل `mona_octocorp`. والمستودعات المتاحة هي التي تمنحها المؤسسة لذلك الحساب.
- **طلبات السحب المتراكبة الأصلية في GitHub** تُقرأ على github.com فقط.
- كل ما عدا ذلك يتبع عمود **GitHub.com** في [جدول دعم المنصات](../../forge-support-matrix/).

إذا كانت الشبكة لا تسمح إلا بمضيفين مدرجين في قائمة، فيحتاج GitComet Pro إلى الوصول إلى `SUBDOMAIN.ghe.com` و`api.SUBDOMAIN.ghe.com` عبر HTTPS.

لا يؤثر أي من هذا في Git نفسه. يستخدم clone وfetch وpush لمستودع على GHE.com بيانات اعتماد Git أو مفتاح SSH، مع اتصال بالمنصة أو دونه.

## عند انتهاء صلاحية الرمز أو إلغائه

يرفض GitHub الرمز المنتهي الصلاحية أو الملغى، ويعرض الاتصال العبارة **Reconnect required**. لإصلاح ذلك:

1. إنشاء رمز جديد بالصلاحيات نفسها، أو اختيار **Regenerate token** بجانب الرمز القديم على GitHub.
2. في GitComet Pro، فتح قائمة الاتصال واختيار **Reconnect**.
3. اختيار **Use a token** ولصق الرمز الجديد ثم اختيار **Reconnect with token**.
4. الموافقة على المستودعات من جديد. تمسح إعادة الربط الموافقات.

## حل المشكلات

**«This host uses GitHub Enterprise Cloud on GHE.com. … This edition currently has no GitComet forge integration.»** كان GitComet Pro 1.0.5 يرفض كل عنوان ينتهي بـ `.ghe.com`، بما في ذلك الاتصالات المنشأة بالإصدار 1.0.4. يلزم التحديث إلى GitComet Pro 1.0.6 أو أحدث. ويعود الاتصال المحفوظ سابقًا إلى العمل دون إعادة الربط.

**يُرفض الرمز فورًا.** ينبغي التحقق من إنشاء الرمز على العنوان نفسه الذي أُدخل. لا يعمل رمز github.com على GHE.com أو GitHub Enterprise Server، والعكس صحيح.

**مستودع غير ظاهر في القائمة.** لا يسرد الرمز دقيق الصلاحيات إلا مستودعات **Resource owner** الخاص به التي حُددت ضمن **Repository access**. يُعدَّل الرمز على GitHub ثم يُختار **Refresh repositories**. إذا كان المالك مؤسسة، فقد يلزم أن يوافق أحد مالكيها على الرمز. أما الرمز الكلاسيكي فيُصرَّح به لتسجيل الدخول الموحّد في المؤسسة.

**تذكر علامة التبويب Checks أن بعض الفحوص غير معروضة.** لا يوفر GitHub صلاحية Checks للرموز دقيقة الصلاحيات، ولذلك لا يمكن سرد فحوص تطبيقات غير GitHub Actions. التفاصيل في [الفحوص مع رمز دقيق الصلاحيات](#checks-with-a-fine-grained-token).

**تعرض علامة التبويب Checks خطأ صلاحيات يذكر Actions.** تنقص الرمز صلاحية **Actions: Read-only** أو أعلى. يُعدَّل الرمز على GitHub وتُضاف إليه. ولا حاجة إلى إعادة الربط.

**تُحمَّل طلبات السحب، لكن يفشل التعليق أو إضافة التسميات أو الإنشاء.** صلاحية **Pull requests** أو **Issues** في الرمز مضبوطة على **Read-only**. تُضبط على **Read and write**.

**يفشل تنفيذ merge أو تحديث branch.** يحتاج الرمز إلى **Contents: Read and write**، ويحتاج الحساب إلى صلاحية فعل الشيء نفسه على GitHub.

**يفشل بدء تشغيل أو إعادته أو إلغاؤه.** يحتاج الرمز إلى **Actions: Read and write**.

**يُرفض تغيير في ملف مسار عمل.** تُضاف **Workflows: Read and write** إلى الرمز دقيق الصلاحيات، أو النطاق `workflow` إلى الرمز الكلاسيكي.

**يذكر خطأ إصدار الخادم.** تفتقر إصدارات GitHub Enterprise Server الأقدم إلى بعض ما يطلبه GitComet Pro. التفاصيل في [جدول دعم المنصات](../../forge-support-matrix/).
