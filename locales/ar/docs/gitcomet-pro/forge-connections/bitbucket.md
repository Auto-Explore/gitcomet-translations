---
title: "Bitbucket"
description: "ربط GitComet Pro بـ Bitbucket Cloud برمز Atlassian API ذي نطاقات، أو بـ Bitbucket Data Center برمز وصول HTTP. تسرد الصفحة النطاقات الدقيقة التي تحتاج إليها كل ميزة ومكان إنشاء الرمز."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 4
origin: ai
---

يعمل GitComet Pro مع **Bitbucket Cloud** (`bitbucket.org`) و**Bitbucket Data Center**. وفي كليهما يمكن مراجعة طلبات السحب والموافقة عليها وطلب تغييرات وتنفيذ merge لها. يعرض Explore مهام المراجعة في Cloud وفي Data Center 8.0 وما بعده. في Cloud يمكن متابعة Bitbucket Pipelines وبدؤها وإيقافها. وفي Data Center يمكن قراءة حالات البناء للـ commits وفتح خدمة CI الخارجية للاطلاع على المهام والسجلات. [جدول دعم المنصات](../../forge-support-matrix/)

يتصل Bitbucket برمز فقط؛ ولا يوجد تسجيل دخول من المتصفح. وكلمات مرور التطبيقات غير مدعومة.

| الخادم | الرمز |
| --- | --- |
| Bitbucket Cloud (bitbucket.org) | [رمز Atlassian API ذو نطاقات](#create-an-api-token-with-scopes) |
| Bitbucket Data Center | [رمز وصول HTTP](#bitbucket-data-center) |

## إنشاء رمز API ذي نطاقات

تُنشأ رموز Bitbucket Cloud في حساب Atlassian، وليس في Bitbucket. يعرض Atlassian هناك زرين: **Create API token** و**Create API token with scopes**. ينبغي دائمًا اختيار **Create API token with scopes**. لا يقبل Bitbucket لواجهة API الخاصة به ولـ Git إلا الرموز ذات النطاقات، ولذلك يفشل الاتصال برمز بلا نطاقات.

1. فتح [id.atlassian.com/manage-profile/security/api-tokens](https://id.atlassian.com/manage-profile/security/api-tokens). ومن Bitbucket، تُحدَّد الصورة الرمزية ثم **Account settings** ثم علامة التبويب **Security** ثم **Create and manage API tokens**.

   في GitComet Pro، يفتح **Create token in browser** هذه الصفحة.
2. اختيار **Create API token with scopes**.
3. إدخال اسم، مثل `GitComet Pro`، وتاريخ انتهاء، ثم اختيار **Next**. عند انتهاء صلاحية الرمز، يُنشأ رمز جديد ويُعاد الاتصال.
4. اختيار **Bitbucket** كتطبيق ثم **Next**.
5. تحديد النطاقات المذكورة في القسم التالي ثم **Next**.
6. مراجعة الرمز واختيار **Create token**. ينبغي نسخه فورًا: يعرضه Atlassian مرة واحدة فقط.

يوثّق Atlassian الخطوات نفسها في [إنشاء رمز API](https://support.atlassian.com/bitbucket-cloud/docs/create-an-api-token/).

### نطاقات الرمز

لا تتضمن نطاقات Bitbucket بعضها بعضًا. لا يعني نطاق `write` وجود `read`، ولا تمنح نطاقات طلبات السحب وصولًا إلى كود المستودع، ولذلك ينبغي تحديد كل نطاق في الجدول.

| النطاق | فيمَ يستخدمها GitComet Pro |
| --- | --- |
| `read:user:bitbucket` | تحديد الحساب الذي ينتمي إليه الرمز عند الاتصال، ووضع علامة على تعليقات صاحب الحساب ومراجعاته. |
| `read:repository:bitbucket` | سرد مستودعات مساحة العمل، والتحقق من الصلاحية على مستودع، وقراءة الـ branches والملفات والفروق وأصول merge المشتركة وحالات الـ commits. |
| `read:pullrequest:bitbucket` | قراءة طلبات السحب والـ commits الخاصة بها والملفات المتغيرة والتعليقات والمهام. ويشمل أيضًا إضافة التعليقات وحل سلاسل النقاش وإدارة المهام. |
| `write:pullrequest:bitbucket` | إنشاء طلبات السحب وتعديلها، وإضافة مراجعين، والموافقة أو طلب تغييرات، وتنفيذ merge أو الرفض. |
| `read:pipeline:bitbucket` | قراءة تشغيلات pipeline وخطواتها وسجلاتها. |
| `write:pipeline:bitbucket` | بدء الـ pipelines وإيقافها. يبدأ **Run again** تشغيل pipeline جديدًا عند الـ commit نفسه عندما يعرف GitComet أن التشغيل السابق لم تكن له مدخلات. |

يُضاف نطاق آخر عند الحاجة فقط:

- `admin:repository:bitbucket`: نشر مستودع محلي كمستودع جديد على Bitbucket Cloud. ولا يحتاج إليه أي شيء آخر.

يمكن اختيار مجموعة أضيق عند الحاجة إلى أقل من ذلك:

- **للتصفح فقط:** نطاقات `read:` الثلاثة للمستخدم والمستودع وطلب السحب، مع `read:pipeline:bitbucket` عند الرغبة في رؤية الـ pipelines. يمكن قراءة طلبات السحب والتعليق عليها ورؤية الـ pipelines، لكن الموافقة وmerge وتشغيل الـ pipelines تفشل بخطأ صلاحيات من Bitbucket.
- **دون pipelines:** لا يُحدَّد نطاقا pipeline. تظل ميزات طلبات السحب تعمل؛ وتعرض طرق عرض الـ pipelines خطأ صلاحيات من Bitbucket.

لا يحتاج GitComet Pro إلى نطاقات مساحة العمل أو المشروع أو المشكلات أو الـ webhooks أو المقتطفات أو الـ runners أو مفاتيح SSH أو مفاتيح GPG، ولا إلى أي نطاق `delete:`. تفاصيل كل نطاق في [صلاحيات رموز API](https://support.atlassian.com/bitbucket-cloud/docs/api-token-permissions/) لدى Atlassian.

لا يمنح الرمز أبدًا أكثر من صلاحيات الحساب نفسه على Bitbucket. إذا تعذّر تنفيذ merge لطلب سحب في المتصفح، فلن يتيحه رمز بالنطاق `write:pullrequest:bitbucket` أيضًا.

### استخدام الرمز نفسه مع Git عبر HTTPS

لا يستخدم GitComet Pro الرمز مع Git: يعمل fetch وpull وpush من خلال إعداد Git الموجود على الجهاز. لتنفيذ push عبر HTTPS برمز API، يتطلب Bitbucket وجود `read:repository:bitbucket` و`write:repository:bitbucket` على ذلك الرمز. يمكن استخدام رمز منفصل لذلك، أو استخدام SSH بدلًا منه؛ التفاصيل في [مفاتيح SSH لمنصات Git](/getting-started/ssh-keys-for-git-hosts/#bitbucket).

## الاتصال بالرمز

1. فتح Global Settings (`Cmd+,` في macOS و`Ctrl+,` في Windows وLinux) واختيار **Forge connections**.
2. اختيار **Create connection** ثم **Bitbucket** ثم **Use a token**.
3. ملء النموذج:
   - **Instance URL (HTTPS):** يُترك فارغًا لـ bitbucket.org.
   - **Organisation or workspace:** معرّف مساحة العمل، وهو الجزء الأول من المسار في `https://bitbucket.org/<workspace>/<repository>`.
   - **Email or server username (optional):** البريد الإلكتروني لحساب Atlassian. يُستخدم رمز API ذو النطاقات مع البريد الإلكتروني للحساب الذي أنشأه، ولذلك لا يعمل من دونه. وعند ترك الحقل فارغًا، يرسل GitComet Pro الرمز وحده كرمز bearer.
   - **Personal / API / access token:** لصق الرمز.
   - **Repository URL (optional):** يُترك فارغًا.
4. اختيار **Connect with token**.

يتحقق GitComet Pro من الرمز بسؤال Bitbucket عن صاحبه، ثم يحفظه في سلسلة مفاتيح نظام التشغيل. لا يغادر الرمز الجهاز أبدًا إلا إلى Bitbucket.

عند حفظ الاتصال، تعرض قائمته **Repository access** مستودعات مساحة العمل التي ينتمي إليها الحساب. يُحدد كل مستودع مطلوب في GitComet Pro للموافقة عليه على هذا الجهاز.

## Bitbucket Data Center

يستخدم Bitbucket Data Center **رمز وصول HTTP** يُنشأ على الخادم الخاص.

1. في Bitbucket Data Center، تُحدَّد الصورة الرمزية ثم **Manage account → HTTP access tokens**، ثم يُختار **Create token**. العنوان هو `https://<server>/plugins/servlet/access-tokens/manage`، ويفتحه **Create token in browser** في GitComet Pro.
2. إدخال اسم وضبط الصلاحيات:
   - **Project permissions:** **Read**.
   - **Repository permissions:** **Write** للتعليق على طلبات السحب والموافقة عليها وتنفيذ merge لها. وتكفي **Read** للتصفح فقط.
3. تحديد تاريخ انتهاء واختيار **Create**. ينبغي نسخ الرمز فورًا.
4. في GitComet Pro، يُختار **Use a token** ويُدخَل ما يلي:
   - **Instance URL (HTTPS):** عنوان الخادم، مثل `https://bitbucket.example.com`.
   - **Organisation or workspace:** يُترك فارغًا.
   - **Email or server username (optional):** يُترك فارغًا. يُرسَل رمز وصول HTTP وحده.
   - **Personal / API / access token:** لصق الرمز.
   - **Repository URL:** عنوان URL الخاص بالـ clone لأحد المستودعات. لا تستطيع رموز Data Center تحديد مالكها، ولذلك يتحقق GitComet Pro من الرمز باستخدام هذا المستودع بدلًا من ذلك. والتحقق من مستودع لا يعني الموافقة عليه.

في Data Center، يُنشأ المستودع على الخادم أولًا. الإجراء **Publish repository** في GitComet Pro متاح لـ Bitbucket Cloud.

يوثّق Atlassian صفحة الرموز في [رموز وصول HTTP](https://confluence.atlassian.com/bitbucketserver/http-access-tokens-939515499.html).

## عند انتهاء صلاحية الرمز

يرفض Bitbucket الرمز المنتهي الصلاحية أو الملغى، ويعرض الاتصال العبارة **Reconnect required**. لإصلاح ذلك:

1. إنشاء رمز جديد بالنطاقات أو الصلاحيات نفسها.
2. في GitComet Pro، فتح قائمة الاتصال واختيار **Reconnect**.
3. اختيار **Use a token** ولصق الرمز الجديد ثم اختيار **Reconnect with token**.
4. الموافقة على المستودعات من جديد. تمسح إعادة الربط الموافقات.

## حل المشكلات

**يُرفض الرمز فورًا.** ينبغي التحقق من إنشائه عبر **Create API token with scopes** مع اختيار **Bitbucket** كتطبيق، ومن أن **Email or server username** هو البريد الإلكتروني لحساب Atlassian الذي أنشأه، ومن عدم انتهاء صلاحيته.

**«Connected, but repositories could not be loaded.»** الرمز صالح لكنه لا يستطيع سرد المستودعات. ينبغي التأكد من وجود `read:repository:bitbucket` ومن صحة معرّف مساحة العمل، ثم اختيار **Refresh repositories**.

**تُحمَّل طلبات السحب، لكن الفروق أو الملفات فارغة.** لدى الرمز `read:pullrequest:bitbucket` وليس لديه `read:repository:bitbucket`. لا تشمل نطاقات طلبات السحب كود المستودع.

**تفشل الموافقة أو merge.** ينقص الرمز `write:pullrequest:bitbucket`، أو لا يستطيع الحساب تنفيذ merge في الـ branch الهدف بسبب قيود الـ branches.

**لا تُحمَّل الـ pipelines أو يفشل تشغيل pipeline.** ينقص الرمز `read:pipeline:bitbucket`، أو لديه هذا النطاق دون `write:pipeline:bitbucket` الذي يحتاج إليه التشغيل والإيقاف.

**يفشل نشر مستودع جديد.** يحتاج الرمز إلى `admin:repository:bitbucket`، ويحتاج الحساب إلى صلاحية إنشاء مستودعات في مساحة العمل.
