---
title: "الاتصال بالمنصات"
navTitle: "الاتصال بالمنصات"
description: "ربط GitComet Pro بـ GitHub أو GitLab أو Azure DevOps أو Bitbucket أو Gitea أو Forgejo بتسجيل الدخول من المتصفح أو برمز وصول شخصي، والموافقة على المستودعات التي يُسمح لميزات المنصة باستخدامها على هذا الجهاز."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 4
origin: ai
---

يربط الاتصال بمنصة GitComet Pro بحساب المستخدم على خدمة استضافة الكود. وبه يستطيع GitComet Pro عرض طلبات السحب وسلاسل المراجعة وتشغيلات pipeline للمستودعات، ويتيح التعليق والتصويت وتنفيذ merge دون مغادرة التطبيق.

يدعم GitComet Pro هذه المنصات:

| المنصة | الخدمة المستضافة | مستضافة ذاتيًا |
| --- | --- | --- |
| GitHub | github.com، وGitHub Enterprise Cloud مع تحديد موقع البيانات (`*.ghe.com`) | GitHub Enterprise Server |
| GitLab | gitlab.com | GitLab بإدارة ذاتية |
| Azure DevOps | dev.azure.com | Azure DevOps Server |
| Bitbucket | bitbucket.org | Bitbucket Data Center |
| Gitea وForgejo | gitea.com وcodeberg.org | خادم خاص |

للتحقق من إصدار خادم معيّن أو مقارنة الإجراءات بين المنصات، توجد التفاصيل في [جدول دعم المنصات](../forge-support-matrix/).

## الاتصالات تبقى على الجهاز

يتواصل GitComet Pro مع المنصة مباشرة من الجهاز. تُخزَّن بيانات اعتماد المنصة في سلسلة مفاتيح نظام التشغيل ولا تصل أبدًا إلى خوادم GitComet Pro. ولا تُزامَن الاتصالات بين الأجهزة، ولذلك يجب الاتصال من جديد على كل جهاز.

لا يفتح الاتصال وحده المستودعات أمام GitComet Pro. يجب أولًا أن تتم **الموافقة على كل مستودع على هذا الجهاز**. وقبل ذلك لا يحمّل GitComet Pro أي شيء عنه من المنصة، حتى لو كان الرمز يستطيع قراءته. تنطبق الموافقة على ميزات المنصة فقط: يعمل fetch وpull وpush عبر Git كما في السابق.

لا يُستخدم الاتصال بالمنصة لـ Git نفسه. لتنفيذ fetch وpush عبر SSH، يُضاف مفتاح SSH إلى حساب المنصة كما هو موضّح في [مفاتيح SSH لمنصات Git](/getting-started/ssh-keys-for-git-hosts/).

## إنشاء اتصال

1. فتح Global Settings (`Cmd+,` في macOS و`Ctrl+,` في Windows وLinux) واختيار **Forge connections**.
2. اختيار **Create connection** ثم اختيار المنصة.
3. الاتصال بإحدى طريقتين:
   - **تسجيل الدخول من المتصفح.** يُختار زر **Connect** الذي يحمل اسم المنصة. يفتح GitComet Pro صفحة تسجيل الدخول لدى المنصة أو يعرض رمزًا لإدخاله هناك. لا يتوفر تسجيل الدخول من المتصفح إلا للخدمات المستضافة التي لدى GitComet Pro تطبيق مسجّل فيها. وعندما لا يتوفر للخادم المستخدم، يكون زر الاتصال معطّلًا ويعرض النموذج العبارة **Browser sign-in is unavailable for this host in this build**. يُستخدم رمز بدلًا من ذلك؛ فكل المنصات تقبل الاتصال به.
   - **رمز.** يُختار **Use a token** ثم يُملأ النموذج. يفتح **Create token in browser** صفحة الرموز لدى المنصة. يُلصق الرمز ثم يُختار **Connect with token**.
4. عند حفظ الاتصال، تظهر قائمة المستودعات. يُحدد كل مستودع مطلوب للموافقة عليه على هذا الجهاز.

في كل نموذج إعداد زر **Setup guide** يفتح تعليمات تلك المنصة على هذا الموقع.

### نموذج الرمز

| الحقل | ما يُدخَل |
| --- | --- |
| **Instance URL (HTTPS)** | يُترك فارغًا للخدمة المستضافة. وللخادم المستضاف ذاتيًا يُدخَل عنوانه، مثل `https://git.example.com`. ولـ GitHub Enterprise Cloud مع تحديد موقع البيانات يُدخَل عنوان المؤسسة، مثل `https://octocorp.ghe.com`. |
| **Organisation or workspace** | Azure DevOps وBitbucket فقط: المؤسسة أو المجموعة أو مساحة العمل التي تنتمي إليها المستودعات. |
| **Email or server username (optional)** | Bitbucket فقط. يُدخَل البريد الإلكتروني لحساب Atlassian مع رمز API. ويُترك فارغًا مع رمز يقبله Bitbucket وحده، مثل رمز وصول HTTP في Data Center. |
| **Personal / API / access token** | الرمز الذي أُنشئ. في GitLab يحمل هذا الحقل الاسم **Personal access token (Legacy token in GitLab)**. |
| **Repository URL (optional)** | للرموز التي لا يمكنها تحديد مالكها، مثل رمز وصول خاص بمشروع. يتحقق GitComet Pro من الرمز باستخدام هذا المستودع بدلًا من ذلك. والتحقق من مستودع لا يعني الموافقة عليه. |

يُنشأ الرمز بأقل الصلاحيات اللازمة. ولا يستطيع الرمز أبدًا فعل أكثر مما تسمح به نطاقاته، مهما كان ما يعرضه GitComet Pro.

## الموافقة على المستودعات

يعرض فتح الاتصال قائمته **Repository access**. يُحدد المستودع للموافقة عليه، ويُحدد مرة أخرى لإزالة الموافقة. إذا لم يظهر مستودع، يُختار **Refresh repositories**، أو يُختار **Verify repository URL** ويُلصق عنوان URL الخاص بالـ clone.

صلاحيات المنصة نفسها والموافقة المحلية منفصلتان. لا توافق صلاحية المنصة وحدها على أي مستودع، ولا تمنح الموافقة شيئًا لا يستطيع حساب المنصة فعله أصلًا.

## إعادة ربط اتصال أو تعطيله أو إزالته

- يستبدل **Reconnect** (من قائمة الاتصال) بيانات الاعتماد. يُستخدم عند انتهاء صلاحية رمز أو إلغائه. تمسح إعادة الربط موافقات المستودعات لهذا الاتصال، ولذلك ينبغي الموافقة على المستودعات من جديد بعدها.
- يوقف المفتاح **Enabled** الاتصال دون حذف أي شيء. وتبقى بيانات اعتماده وموافقاته والمراجعات المحلية محفوظة إلى أن يُشغَّل من جديد.
- يحذف **Remove connection** بيانات الاعتماد من سلسلة المفاتيح مع موافقات الاتصال. ولا يلغي الرمز لدى المنصة. ينبغي إلغاؤه هناك أيضًا إذا لم تعد هناك حاجة إليه.

## إعداد كل منصة

### GitHub

يُختار **Connect GitHub** لتسجيل الدخول. يعرض GitComet Pro رمزًا أولًا، ويبقى توقيت فتح GitHub وإدخاله للمستخدم. وصول GitHub App والموافقة المحلية منفصلان: يغيّر **Choose repositories on GitHub** المستودعات التي يمكن للتطبيق الوصول إليها، وتظل الموافقة على كل منها مطلوبة على هذا الجهاز.

يعمل تسجيل الدخول من المتصفح مع github.com فقط. أما GitHub Enterprise Server وGitHub Enterprise Cloud مع تحديد موقع البيانات (GHE.com) فيتصلان دائمًا برمز.

عند الاتصال برمز، يُترك **Instance URL** فارغًا لـ github.com. وفي غير ذلك يُدخَل عنوان GitHub Enterprise Server أو عنوان GHE.com، مثل `https://octocorp.ghe.com`. يتطلب عنوان GHE.com الإصدار GitComet Pro 1.0.6 أو أحدث.

يحتاج **رمز الوصول الشخصي دقيق الصلاحيات** إلى صلاحيات المستودع التالية:

| صلاحية المستودع | الوصول |
| --- | --- |
| **Contents** و**Pull requests** و**Issues** و**Actions** | **Read and write** |
| **Metadata** و**Commit statuses** | **Read-only** |

لا يوفر GitHub صلاحية Checks للرموز دقيقة الصلاحيات. مع رمز كهذا يعرض GitComet Pro فحوص GitHub Actions وحالات الـ commits لطلب السحب؛ أما فحوص التطبيقات الأخرى والتعليقات التوضيحية للفحوص فتحتاج إلى **personal access token (classic)** بالنطاق `repo`، حيث تسمح المؤسسة أو الخادم بالرموز الكلاسيكية. ومع أي من النوعين، يحتاج الحساب إلى إمكانية الوصول إلى المستودع، ويجب إتمام أي تصريح SSO تطلبه المؤسسة. بعد الاتصال، تلزم الموافقة على المستودع على هذا الجهاز.

الخطوات الكاملة واستخدام كل صلاحية والصلاحيات الاختيارية والاتصال بـ GHE.com موضّحة في صفحة [GitHub](./github/). تعليمات GitHub: [إنشاء رمز وصول شخصي دقيق الصلاحيات](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token) و[إنشاء رمز وصول شخصي كلاسيكي على GitHub Enterprise Server](https://docs.github.com/en/enterprise-server@3.20/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-personal-access-token-classic).

### GitLab

يُختار **Connect GitLab** لتسجيل الدخول من المتصفح إلى gitlab.com. إذا تعذّر على المتصفح الرجوع إلى GitComet Pro، يعرض **Use device sign-in** في نموذج الرمز رمزًا لإدخاله بدلًا من ذلك.

لاستخدام رمز، يُنشأ رمز وصول شخصي بالنطاق `api`. يسمّيه GitLab رمزًا قديمًا، ويحمل حقل النموذج الاسم **Personal access token (Legacy token in GitLab)**. يفتح **Create token in browser** صفحة الرموز في GitLab وهذا النطاق محدد مسبقًا. يتصل GitLab بإدارة ذاتية دائمًا برمز. ويعمل أيضًا رمز وصول خاص بمشروع عند إدخال **Repository URL**. تعليمات GitLab: [رموز الوصول الشخصية](https://docs.gitlab.com/user/profile/personal_access_tokens/) و[رموز الوصول الخاصة بالمشاريع](https://docs.gitlab.com/user/project/settings/project_access_tokens/).

### Azure DevOps

في Azure DevOps Services، يُختار **Connect Azure DevOps** لتسجيل الدخول بحساب العمل أو الدراسة عندما تتضمن النسخة تطبيق Microsoft مسجّلًا. يعمل **Use a token** أيضًا مع Services، وهو لازم لحسابات Microsoft الشخصية وAzure DevOps Server. [إعداد Azure DevOps ونطاقات الرمز](./azure-devops/) · [دليل Microsoft لرموز الوصول الشخصية](https://learn.microsoft.com/en-us/azure/devops/organizations/accounts/use-personal-access-tokens-to-authenticate)

### Bitbucket

يتصل Bitbucket برمز فقط. لـ Bitbucket Cloud، يُختار **Create token in browser** ثم **Create API token with scopes**، ويُختار **Bitbucket** كتطبيق، ثم تُحدد النطاقات التي يحتاج إليها GitComet Pro. الرمز المُنشأ عبر **Create API token** العادي بلا نطاقات ولا يعمل مع Bitbucket. وكلمات مرور التطبيقات غير مدعومة.

لـ Bitbucket Data Center، يُدخَل عنوان الخادم ويُستخدم رمز وصول HTTP. لا تستطيع رموز Data Center تحديد مالكها، ولذلك يُدخَل **Repository URL** أيضًا.

الخطوات الكاملة والنطاقات الدقيقة موضّحة في صفحة [Bitbucket](./bitbucket/)، وكذلك في صفحتي Atlassian: [إنشاء رمز API](https://support.atlassian.com/bitbucket-cloud/docs/create-an-api-token/) و[رموز وصول HTTP](https://confluence.atlassian.com/bitbucketserver/http-access-tokens-939515499.html).

### Gitea وForgejo

يُختار **Gitea / Forgejo** ثم **Gitea.com** أو **Codeberg**، ثم يُسجَّل الدخول من المتصفح. ولخادم Gitea أو Forgejo الخاص، يُختار **Use a token** ويُدخَل عنوان الخادم، ثم يُنشأ رمز وصول ضمن **Settings → Applications** على ذلك الخادم. ضمن **Repository and Organization Access** يُختار **All**، ويُضبط **repository** و**issue** على **Read and Write** و**user** على **Read**. لا تُضاف **organization: Read and Write** إلا لنشر مستودعات جديدة في مؤسسة.

الخطوات الكاملة واستخدام كل صلاحية موضّحة في صفحة [Gitea وForgejo](./gitea-and-forgejo/)، وكذلك في [نطاق رمز الوصول](https://forgejo.org/docs/latest/user/authentication/token-scope/) لدى Forgejo و[إنشاء رمز وصول](https://docs.codeberg.org/advanced/access-token/) لدى Codeberg.

## حل المشكلات

**«Browser sign-in is unavailable for this host in this build.»** لا تتضمن هذه النسخة تطبيق تسجيل دخول مسجّلًا لهذا الخادم، ولذلك يكون زر الاتصال معطّلًا. وهذا هو الحال دائمًا مع الخوادم المستضافة ذاتيًا. يُختار **Use a token**.

**«This host uses GitHub Enterprise Cloud on GHE.com. … This edition currently has no GitComet forge integration.»** كان GitComet Pro 1.0.5 يرفض كل عنوان ينتهي بـ `.ghe.com`. يلزم التحديث إلى GitComet Pro 1.0.6 أو أحدث، وهو يتصل بـ GHE.com برمز. التفاصيل في [الاتصال بـ GHE.com](./github/#connect-to-ghe-com).

**«Connected, but repositories could not be loaded.»** قُبل الرمز لكنه لا يستطيع سرد المستودعات. غالبًا ما يكون أحد النطاقات ناقصًا. ينبغي مراجعة قسم المنصة أعلاه ثم اختيار **Refresh repositories**.

**يقترح خطأ تحديث خادم مستضاف ذاتيًا.** لبعض إجراءات Gitea وForgejo، يذكر Pro 1.0.5 الإصدار المثبّت والإصدار الذي يدعم الإجراء في GitComet. وإذا رفض GitHub Enterprise Server قديم حقل GraphQL، تذكر الرسالة الإصدار 3.20، وهو الحد الأدنى للتوافق مع GitComet. يمكن سؤال مسؤول الخادم عن إصدار مدعوم. وفي هذه الأثناء يمكن فتح المستودع على المنصة. وبعد التحديث، يُختار **Refresh repositories** في Forge connections. [جدول دعم المنصات](../forge-support-matrix/)

**«Reconnect required.»** رفضت المنصة بيانات الاعتماد المحفوظة، غالبًا بسبب انتهاء صلاحية الرمز أو إلغائه. يُنشأ رمز جديد ثم يُختار **Reconnect** من قائمة الاتصال.

**«This credential belongs to a different connection.»** ينتمي الرمز إلى حساب متصل بالفعل ضمن اتصال آخر. يُضاف كاتصال جديد، أو يُعاد ربط ذلك الاتصال الآخر.
