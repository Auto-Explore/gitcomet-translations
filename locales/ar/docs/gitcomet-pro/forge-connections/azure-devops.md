---
title: "Azure DevOps"
description: "ربط GitComet Pro بـ Azure DevOps Services أو Azure DevOps Server برمز وصول شخصي أو بتسجيل الدخول عبر Microsoft. تسرد الصفحة نطاقات الرمز الدقيقة التي تحتاج إليها كل ميزة ومكان إنشاء الرمز."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 3
origin: ai
---

يعمل GitComet Pro مع مستودعات Git في **Azure DevOps Services** (`dev.azure.com`، بما في ذلك عناوين `*.visualstudio.com` القديمة) و**Azure DevOps Server** مع REST API 7.1. بعد الاتصال، يمكن مراجعة طلبات السحب وسلاسل نقاشها، والتصويت، وإكمال طلبات السحب والتخلي عنها، وبدء pipelines من نوع YAML. لضبط الإكمال التلقائي أو بدء pipeline كلاسيكي، يُفتح Azure DevOps في المتصفح. [جدول دعم المنصات](../../forge-support-matrix/)

لا تُعرض عناصر العمل في Azure DevOps. يعمل GitComet Pro مع Azure Repos وAzure Pipelines فقط، ومستودعات Team Foundation Version Control (TFVC) غير مدعومة.

## اختيار طريقة الاتصال

| الحساب | ما يُستخدم |
| --- | --- |
| حساب العمل أو الدراسة (Microsoft Entra ID) على dev.azure.com | [تسجيل الدخول عبر Microsoft](#sign-in-with-a-work-or-school-account) أو رمز |
| حساب Microsoft شخصي (outlook.com وhotmail.com وlive.com) | [رمز وصول شخصي](#create-a-personal-access-token) |
| Azure DevOps Server | [رمز وصول شخصي](#create-a-personal-access-token) |

يعمل تسجيل الدخول عبر Microsoft مع حسابات العمل والدراسة فقط، ولذلك يحتاج حساب Microsoft الشخصي إلى رمز. وتحتاج النسخة التي لا تتضمن تطبيق Microsoft مسجّلًا إلى رمز أيضًا. وفي هذه الحالة يعرض النموذج العبارة **Browser sign-in is unavailable for this host in this build**.

## العثور على اسم المؤسسة

المؤسسة هي الجزء الأول من المسار في عنوان Azure DevOps:

```text
https://dev.azure.com/contoso/Website/_git/website
                      ^^^^^^^ organization
```

في عنوان قديم مثل `https://contoso.visualstudio.com`، تكون المؤسسة `contoso`.

على Azure DevOps Server، تُدخَل **المجموعة** بدلًا من ذلك، وهي عادةً `DefaultCollection`. إذا كان الخادم ضمن مجلد افتراضي مثل `https://devops.example.com/tfs/DefaultCollection`، تُدخَل `tfs/DefaultCollection` كمجموعة.

## تسجيل الدخول بحساب العمل أو الدراسة

1. فتح Global Settings (`Cmd+,` في macOS و`Ctrl+,` في Windows وLinux) واختيار **Forge connections**.
2. اختيار **Create connection** ثم **Azure DevOps**.
3. إدخال المؤسسة في **Organisation or server collection**.
4. اختيار **Connect Azure DevOps**. يفتح المتصفح صفحة تسجيل الدخول لدى Microsoft. يُسجَّل الدخول ويُقبَل طلب الأذونات.
5. الرجوع إلى GitComet Pro. يكون الاتصال قد حُفظ ويسرد المستودعات.

إذا تعذّر على المتصفح الرجوع إلى GitComet Pro، يُفتح نموذج الرمز عبر **Use a token** ثم يُختار **Use device sign-in**. يعرض GitComet Pro رمزًا: تُفتح صفحة تسجيل الدخول ويُدخَل الرمز ثم يُوافَق على الطلب.

قد يلزم أن يسمح مسؤول Microsoft Entra في المؤسسة بـ GitComet Pro قبل أن يمكن تسجيل الدخول. إذا طلب Microsoft موافقة مسؤول، يُرسَل الطلب إلى المسؤول أو يُستخدم رمز وصول شخصي بدلًا من ذلك.

## إنشاء رمز وصول شخصي

تُنشأ رموز الوصول الشخصية لكل مستخدم داخل المؤسسة. يوثّق Microsoft الخطوات نفسها في [استخدام رموز الوصول الشخصية](https://learn.microsoft.com/en-us/azure/devops/organizations/accounts/use-personal-access-tokens-to-authenticate).

1. تسجيل الدخول على [dev.azure.com](https://dev.azure.com) وفتح المؤسسة.
2. فتح **User settings** (رمز الشخص مع الترس، أعلى الصفحة بجانب الصورة الرمزية) واختيار **Personal access tokens**.

   ويمكن الانتقال إليها مباشرة أيضًا:

   ```text
   https://dev.azure.com/<organization>/_usersSettings/tokens
   ```

   على Azure DevOps Server، العنوان هو `https://<server>/<collection>/_usersSettings/tokens`.

   في GitComet Pro، يفتح **Create token in browser** هذه الصفحة بعد إدخال المؤسسة.
3. اختيار **New Token**.
4. ملء النموذج:
   - **Name:** `GitComet Pro`، أو أي اسم يساعد على التعرّف إليه لاحقًا.
   - **Organization:** المؤسسة التي توجد فيها المستودعات. ينبغي تجنّب **All accessible organizations**: فالرمز الخاص بمؤسسة واحدة أكثر أمانًا، ويستخدم GitComet Pro مؤسسة واحدة لكل اتصال.
   - **Expiration (UTC):** أطول مدة تسمح بها سياسة المؤسسة. الحد الأقصى سنة واحدة. وعند انتهاء صلاحية الرمز، يُنشأ رمز جديد ويُعاد الاتصال.
   - **Scopes:** يُختار **Custom defined** وتُحدد النطاقات المذكورة في القسم التالي. وينبغي عدم اختيار **Full access**.
5. اختيار **Create** ثم نسخ الرمز فورًا. يعرضه Azure DevOps مرة واحدة فقط.

### نطاقات الرمز

يحتاج GitComet Pro إلى ثلاثة نطاقات. ويحدد مستوى الوصول لكل منها الميزات التي تعمل.

| النطاق | الوصول | فيمَ يستخدمها GitComet Pro |
| --- | --- | --- |
| **Code** | **Read & write** | قراءة المستودعات وطلبات السحب والملفات المتغيرة وسلاسل التعليقات ونتائج سياسات الـ branches. ومع صلاحية الكتابة يمكنه أيضًا التعليق والرد وحل سلاسل النقاش والتصويت وإضافة مراجعين، وإنشاء طلبات السحب وتعديلها وإكمالها، وإرفاق ملفات. |
| **Build** | **Read & execute** | قراءة الـ pipelines والتشغيلات والمراحل والمهام والسجلات. ومع صلاحية التنفيذ يمكنه أيضًا تشغيل pipeline وإلغاء تشغيل وإعادة محاولة المراحل الفاشلة. |
| **Project and Team** | **Read** | سرد مشاريع المؤسسة، وبهذه الطريقة يعثر GitComet Pro على المستودعات، وسرد أعضاء الفريق عند إضافة مراجعين. |

لا يظهر **Project and Team** في قائمة النطاقات الأولى. للعثور عليه، يُختار **Show all scopes** أسفل النموذج.

يمكن اختيار مجموعة أضيق عند الحاجة إلى أقل من ذلك:

- **للتصفح فقط:** Code **Read** وBuild **Read** وProject and Team **Read**. يمكن عرض طلبات السحب وسلاسل النقاش والـ pipelines، لكن كل إجراء يغيّر شيئًا يفشل بخطأ صلاحيات من Azure DevOps.
- **نشر مستودعات جديدة:** يُستخدم Code **Read, write, & manage** بدلًا من **Read & write**. ولا يحتاج إليه إلا نشر مستودع محلي في مستودع Azure Repos جديد.
- **دون pipelines:** لا يُحدَّد **Build**. تظل ميزات طلبات السحب تعمل؛ وتعرض طرق عرض الـ pipelines خطأ صلاحيات من Azure DevOps.

لا يحتاج GitComet Pro إلى **Work Items** أو **Release** أو **Test Management** أو **Packaging** أو **Identity**، ولا إلى مستويي **Full** و**Status** في Code.

لا يمنح الرمز أبدًا أكثر من صلاحيات الحساب نفسه في Azure DevOps. إذا تعذّر إكمال طلب سحب في المتصفح، فلن يتيحه رمز بصلاحية الكتابة أيضًا.

## الاتصال بالرمز

1. في **Forge connections**، يُختار **Create connection** ثم **Azure DevOps** ثم **Use a token**.
2. ملء النموذج:
   - **Instance URL (HTTPS):** يُترك فارغًا لـ dev.azure.com. ولـ Azure DevOps Server يُدخَل عنوان الخادم، مثل `https://devops.example.com`.
   - **Organisation or workspace:** المؤسسة أو مجموعة الخادم.
   - **Personal / API / access token:** لصق الرمز.
   - **Repository URL (optional):** يُترك فارغًا.
3. اختيار **Connect with token**.

يتحقق GitComet Pro من الرمز بسؤال Azure DevOps عن صاحبه، ثم يحفظه في سلسلة مفاتيح نظام التشغيل. لا يغادر الرمز الجهاز أبدًا إلا إلى Azure DevOps.

## الموافقة على المستودعات

عند حفظ الاتصال، تعرض قائمته **Repository access** مستودعات Git في كل مشاريع المؤسسة التي يمكن قراءتها. يُحدد كل مستودع مطلوب في GitComet Pro للموافقة عليه على هذا الجهاز. ولا يُحمَّل أي شيء من Azure DevOps عن مستودع قبل الموافقة عليه.

يطابق GitComet Pro النسخة المحلية مع Azure DevOps عبر عنوان URL للمستودع البعيد. كل هذه الصيغ معروفة:

```text
https://dev.azure.com/contoso/Website/_git/website
https://contoso@dev.azure.com/contoso/Website/_git/website
https://contoso.visualstudio.com/Website/_git/website
git@ssh.dev.azure.com:v3/contoso/Website/website
```

## عند انتهاء صلاحية الرمز

يرفض Azure DevOps الرمز المنتهي الصلاحية أو الملغى، ويعرض الاتصال العبارة **Reconnect required**. لإصلاح ذلك:

1. إنشاء رمز جديد بالنطاقات نفسها، أو فتح الرمز القديم في **Personal access tokens** واختيار **Regenerate**.
2. في GitComet Pro، فتح قائمة الاتصال واختيار **Reconnect**.
3. اختيار **Use a token** ولصق الرمز الجديد ثم اختيار **Reconnect with token**.
4. الموافقة على المستودعات من جديد. تمسح إعادة الربط الموافقات.

## حل المشكلات

**«Enter an Azure DevOps organisation or collection.»** حقل **Organisation** فارغ. يُدخَل الاسم الموجود في عنوان Azure DevOps.

**«Connected, but repositories could not be loaded.»** الرمز صالح لكنه لا يستطيع سرد المشاريع أو المستودعات. ينبغي التأكد من وجود **Project and Team: Read** و**Code: Read** ومن إنشائه لهذه المؤسسة لا لمؤسسة أخرى. ثم يُختار **Refresh repositories**.

**يُرفض الرمز فورًا.** ينبغي التحقق من تطابق **Organization** في الرمز مع المؤسسة المُدخَلة ومن عدم انتهاء صلاحيته. يمكن لمسؤولي المؤسسة أيضًا تقييد رموز الوصول الشخصية بسياسة. ويمكن سؤالهم إن كانت الرموز مسموحًا بها.

**تُحمَّل طلبات السحب، لكن يفشل التعليق أو التصويت.** لا يملك الرمز إلا Code **Read**. يُنشأ رمز مع Code **Read & write** ثم يُعاد الاتصال.

**لا تُحمَّل الـ pipelines أو يفشل تشغيل pipeline.** ينقص الرمز **Build**، أو لديه Build **Read** بينما يحتاج التشغيل إلى **Read & execute**.

**مستودع غير ظاهر في القائمة.** تعرض القائمة مستودعات Git التي يمكن قراءتها في المشاريع السليمة. ينبغي التأكد من عضوية الحساب في المشروع ثم اختيار **Refresh repositories**. ويمكن أيضًا اختيار **Verify repository URL** ولصق عنوان URL الخاص بالـ clone.
