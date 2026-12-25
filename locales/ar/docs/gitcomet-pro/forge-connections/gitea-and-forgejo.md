---
title: "Gitea وForgejo"
description: "ربط GitComet Pro بـ Gitea أو Forgejo أو Codeberg أو بخادم خاص بتسجيل الدخول من المتصفح أو برمز وصول. تسرد الصفحة صلاحيات الرمز الدقيقة التي تحتاج إليها كل ميزة ومكان إنشاء الرمز."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 5
origin: ai
---

يعمل GitComet Pro مع **Gitea** و**Forgejo**، بما في ذلك **gitea.com** و**Codeberg** والخوادم الخاصة. يمكن مراجعة طلبات السحب والموافقة عليها أو طلب تغييرات وتنفيذ merge وإدارة التسميات. يتيح Explore تشغيل مسارات العمل يدويًا بدءًا من Gitea 1.25 أو Forgejo 15. ويتيح إعادة التشغيل في Gitea بدءًا من 1.26. ولإعادة التشغيل في Forgejo، يُفتح التشغيل على المنصة. [جدول دعم المنصات](../../forge-support-matrix/)

| الخادم | ما يُستخدم |
| --- | --- |
| gitea.com أو codeberg.org | تسجيل الدخول من المتصفح أو رمز وصول |
| خادم Gitea أو Forgejo خاص | [رمز وصول](#create-an-access-token) |

## تسجيل الدخول من المتصفح

1. فتح Global Settings (`Cmd+,` في macOS و`Ctrl+,` في Windows وLinux) واختيار **Forge connections**.
2. اختيار **Create connection** ثم **Gitea / Forgejo**.
3. تحديد **Gitea.com** أو **Codeberg** ثم اختيار زر الاتصال. يفتح المتصفح صفحة تسجيل الدخول. بعد تسجيل الدخول يُصرَّح لـ GitComet Pro.
4. الرجوع إلى GitComet Pro. يكون الاتصال قد حُفظ ويسرد المستودعات.

على gitea.com، يطلب GitComet Pro النطاقات `read:user` و`read:organization` و`write:repository` و`write:issue`. وهي صلاحيات الرمز المذكورة أدناه، إضافة إلى صلاحية قراءة المؤسسات التي ينتمي إليها الحساب. أما Codeberg فيصرّح بالوصول إلى الحساب كله دفعة واحدة.

إذا كان زر الاتصال معطّلًا وعرض النموذج العبارة **Browser sign-in is unavailable for this host in this build**، فلا يوجد في هذه النسخة تطبيق مسجّل لتلك الخدمة. يُستخدم [رمز وصول](#create-an-access-token) بدلًا من ذلك.

## إنشاء رمز وصول

1. على الخادم، يُفتح **Settings → Applications** (`https://<server>/user/settings/applications`). وفي GitComet Pro، يفتح **Create token in browser** هذه الصفحة بعد إدخال عنوان الخادم.
2. ضمن **Generate New Token** يُدخَل اسم، مثل `GitComet Pro`.
3. ضمن **Repository and Organization Access** يُختار **All (public, private, and limited)**. مع **Public only**، لا يستطيع الرمز رؤية المستودعات الخاصة بالحساب ولا مستودعات مؤسساته الخاصة.
4. ضبط الصلاحيات المذكورة في القسم التالي. وتُترك كل الصفوف الأخرى على **No Access**.
5. اختيار **Generate Token** ثم نسخ الرمز فورًا. يعرضه الخادم مرة واحدة فقط.

إذا عرضت الصفحة العبارة **You must select at least one permission to create a token**، فلم يُضبط أي صف بعد على مستوى أعلى من **No Access**.

### صلاحيات الرمز

| الصلاحية | الوصول | فيمَ يستخدمها GitComet Pro |
| --- | --- | --- |
| **repository** | **Read and Write** | سرد المستودعات وقراءة طلبات السحب والملفات والـ commits والـ branches والـ tags وحالات الـ commits. تشمل صلاحية الكتابة إنشاء طلبات السحب وتعديلها وتنفيذ merge لها، وإرسال المراجعات ورفضها، وطلب المراجعين، واستخدام عناصر تحكم Actions المتاحة للإصدار المستخدم. |
| **issue** | **Read and Write** | قراءة المشكلات ومحادثات طلبات السحب والخطوط الزمنية والتسميات. تشمل صلاحية الكتابة التعليقات والتسميات والاشتراكات، والمرفقات في الإصدارات المدعومة. يتعامل Gitea مع محادثة طلب السحب كمشكلة، ولذلك تلزم هذه الصلاحية إلى جانب **repository**. |
| **user** | **Read** | تحديد الحساب الذي ينتمي إليه الرمز عند الاتصال، ووضع علامة على تعليقات صاحب الحساب ومراجعاته. |

تُضاف صلاحية أخرى عند الحاجة فقط:

- **organization: Read and Write**: نشر مستودع محلي كمستودع جديد تملكه مؤسسة. لا يحتاج النشر في الحساب الشخصي إليها.

يمكن اختيار مجموعة أضيق عند الحاجة إلى أقل من ذلك:

- **للتصفح فقط:** **repository: Read** و**issue: Read** و**user: Read**. يمكن عرض طلبات السحب والمحادثات وتشغيلات Actions، لكن كل إجراء يغيّر شيئًا يفشل بخطأ صلاحيات من الخادم.

لا يستخدم GitComet Pro أيًا من **activitypub** أو **misc** أو **notification** أو **package**. تُترك على **No Access**.

لا يمنح الرمز أبدًا أكثر من صلاحيات الحساب نفسه على الخادم. إذا تعذّر تنفيذ merge لطلب سحب في المتصفح، فلن يتيحه رمز بصلاحية **repository: Read and Write** أيضًا.

ما تشمله كل صلاحية موضّح في [نطاق رمز الوصول](https://forgejo.org/docs/latest/user/authentication/token-scope/) لدى Forgejo و[إنشاء رمز وصول](https://docs.codeberg.org/advanced/access-token/) لدى Codeberg.

## الاتصال بالرمز

1. في **Forge connections**، يُختار **Create connection** ثم **Gitea / Forgejo** ثم **Use a token**.
2. ملء النموذج:
   - **Instance URL (HTTPS):** عنوان الخادم، مثل `https://git.example.com`. وللخدمات المستضافة يُدخَل `https://gitea.com` أو `https://codeberg.org`.
   - **Personal / API / access token:** لصق الرمز.
   - **Repository URL (optional):** يُترك فارغًا.
3. اختيار **Connect with token**.

يتحقق GitComet Pro من الرمز بسؤال الخادم عن صاحبه، ثم يحفظه في سلسلة مفاتيح نظام التشغيل. لا يغادر الرمز الجهاز أبدًا إلا إلى الخادم المستخدم.

عند حفظ الاتصال، تعرض قائمته **Repository access** المستودعات. يُحدد كل مستودع مطلوب في GitComet Pro للموافقة عليه على هذا الجهاز.

## عند انتهاء صلاحية الرمز أو حذفه

يرفض الخادم الرمز المحذوف، ويعرض الاتصال العبارة **Reconnect required**. لإصلاح ذلك:

1. إنشاء رمز جديد بالصلاحيات نفسها.
2. في GitComet Pro، فتح قائمة الاتصال واختيار **Reconnect**.
3. اختيار **Use a token** ولصق الرمز الجديد ثم اختيار **Reconnect with token**.
4. الموافقة على المستودعات من جديد. تمسح إعادة الربط الموافقات.

## حل المشكلات

**يُرفض الرمز فورًا.** ينبغي التحقق من ضبط **user** على **Read**. من دونه لا يستطيع GitComet Pro تحديد مالك الرمز.

**«Connected, but repositories could not be loaded.»** لا يملك الرمز صلاحية **repository**. يُضبط **repository** على **Read** أو أعلى ثم يُختار **Refresh repositories**.

**المستودعات الخاصة غير ظاهرة.** أُنشئ الرمز مع **Public only**. يُنشأ رمز مع **All (public, private, and limited)** ثم يُعاد الاتصال.

**تُحمَّل طلبات السحب، لكن المحادثة فارغة أو يفشل التعليق.** تنقص الرمز صلاحية **issue**، أو هي مضبوطة على **Read** بينما يحتاج التعليق إلى **Read and Write**.

**يفشل merge أو المراجعة أو تشغيل مسار عمل.** لا يملك الرمز إلا **repository: Read**. يُنشأ رمز مع **Read and Write** ثم يُعاد الاتصال.

**يفشل النشر في مؤسسة.** يحتاج الرمز إلى **organization: Read and Write**، ويحتاج الحساب إلى صلاحية إنشاء مستودعات في تلك المؤسسة.
