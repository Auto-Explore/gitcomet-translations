---
title: "ربط منصة"
navTitle: "الاتصال بالمنصات"
description: "ربط GitHub أو GitLab أو Azure DevOps أو Bitbucket أو Gitea أو Forgejo بـ GitComet Pro بتسجيل الدخول من المتصفح أو برمز. الخدمات المستضافة والخوادم المستضافة ذاتيًا مدعومة."
section: pro-forge-connections
sectionTitle: "الاتصال بالمنصات"
sectionOrder: 103
order: 1
reviewedVersion: "1.0.0"
origin: ai
---

يتيح الاتصال بمنصة لـ GitComet Pro قراءة طلبات السحب والمشكلات وتشغيلات CI في المستودعات والعمل عليها. تُنشأ الاتصالات على الجهاز، وتبقى بيانات اعتمادها في سلسلة مفاتيح نظام التشغيل. لا يُخزَّن أي شيء عن الاتصال في حساب GitComet.

## المنصات المدعومة

| المنصة | مستضافة | مستضافة ذاتيًا |
| --- | --- | --- |
| GitHub | github.com، وGitHub Enterprise Cloud مع تحديد موقع البيانات على `*.ghe.com` ([الإعداد](/gitcomet-pro/forge-connections/github/#connect-to-ghe-com)) | GitHub Enterprise Server ([الإصدارات المدعومة](/gitcomet-pro/forge-support-matrix/#opening-a-private-pull-request-on-github-enterprise-server)) |
| GitLab | gitlab.com | GitLab بإدارة ذاتية |
| Azure DevOps | Azure DevOps Services | Azure DevOps Server |
| Bitbucket | Bitbucket Cloud | Bitbucket Data Center |
| Gitea | gitea.com | خادم Gitea خاص |
| Forgejo | Codeberg | خادم Forgejo خاص |

يعتمد توفّر الميزات على المنصة وإصدار الخادم. تفاصيل كل إصدار في [جدول دعم المنصات](/gitcomet-pro/forge-support-matrix/).

## إنشاء اتصال

1. فتح Global Settings ← **Forge connections** ثم اختيار **Create connection**.
2. اختيار المنصة.
3. اختيار تسجيل الدخول من المتصفح أو **Use a token**. يُستخدم الرمز مع الخوادم المستضافة ذاتيًا.
4. اتباع خطوات الطريقة المختارة أدناه. عند إنشاء الاتصال، يحمّل GitComet المستودعات التي يستطيع رؤيتها.
5. [الموافقة على المستودعات](/pro/forge-connections/approve-repositories/) المطلوب استخدامها على هذا الجهاز. يبدأ الاتصال الجديد دون أي مستودع تمت الموافقة عليه.

### تسجيل الدخول من المتصفح

مع GitHub، يعرض GitComet رمزًا قصيرًا قبل فتح أي صفحة. الخطوة الأولى اختيار **Copy code**، ثم **Open sign-in page** وإدخال الرمز هناك. يبقى الرمز ظاهرًا ما دام GitComet ينتظر؛ ويوقف **Cancel** المحاولة.

يتم الوصول إلى GitHub من خلال GitHub App الخاص بـ GitComet Pro. بعد تسجيل الدخول يُختار **Choose repositories on GitHub**، ثم الحساب أو المؤسسة و**Only select repositories**، ثم تأتي العودة إلى GitComet واختيار **Refresh repositories**. قد يلزم في المؤسسات أن يوافق أحد المالكين على التثبيت أولًا.

تفتح GitLab.com وAzure DevOps Services وgitea.com وCodeberg صفحة تسجيل الدخول الخاصة بالمنصة في المتصفح، ثم تعود إلى GitComet بعد منح الإذن. إذا لم يُفتح المتصفح، يمكن اختيار **Open sign-in page** مجددًا أو إدخال العنوان يدويًا. تستخدم Azure DevOps حساب Microsoft الخاص بالعمل أو الدراسة.

إذا لم يكن تسجيل الدخول من المتصفح متاحًا لمضيف ما، يوضّح GitComet ذلك؛ والبديل هو **Use a token**.

### الرمز

يُختار **Use a token** ثم **Create token in browser** لفتح إعدادات الرموز في المنصة، أو يُلصق رمز موجود مسبقًا. ينبغي منح الصلاحيات اللازمة فقط:

| المنصة | الرمز |
| --- | --- |
| GitHub | رمز وصول شخصي دقيق الصلاحيات ومقيّد بمستودعات محددة |
| GitLab | رمز API بالنطاق `api`. يمكن لرمز وصول خاص بمشروع التحقق من عنوان URL لمستودع. |
| Azure DevOps | رمز وصول شخصي بصلاحيات Code وBuild للإجراءات المستخدمة |
| Bitbucket Cloud | رمز API أو رمز وصول من Atlassian. لاستخدامه مع مصادقة Basic يُضاف البريد الإلكتروني لحساب Atlassian. كلمات مرور التطبيقات غير مدعومة. |
| Bitbucket Data Center | اسم مستخدم ورمز وصول HTTP |
| Gitea وForgejo | رمز وصول |

للخادم المستضاف ذاتيًا يُدخل عنوان HTTPS الخاص به، مع المنفذ أو المسار إن وُجد، مثل `https://git.example.com:8443/bitbucket`. تحتاج Azure DevOps أيضًا إلى المؤسسة أو المجموعة، وتحتاج Bitbucket Cloud إلى مساحة العمل. تعمل كذلك الخوادم التي يتم الوصول إليها عبر VPN، لأن تطبيق سطح المكتب يتصل بها مباشرة.

## إدارة الاتصالات

يعرض Global Settings ← **Forge connections** كل اتصال مع منصته وحسابه ومضيفه وحالته.

- **Enabled** يوقف الاتصال مؤقتًا أو يستأنفه. إيقافه يلغي أعماله المعلّقة لكنه يُبقي بيانات الاعتماد والموافقات والمراجعات المحلية.
- **Reconnect**، من قائمة السياق أو قائمة الإجراءات الخاصة بالاتصال، يسجّل الدخول من جديد. تبدأ إعادة الاتصال دون مستودعات تمت الموافقة عليها.
- **Remove connection** يحذف من هذا الجهاز بيانات اعتماد الاتصال وموافقاته وبيانات المراجعة المحلية، بما فيها المسودات غير المرسلة. ولا يلغي الرمز لدى المنصة؛ فذلك يتم من إعدادات المنصة.

تسجيل الدخول مجددًا بحساب المنصة نفسه يعيد استخدام اتصاله. تبقى الحسابات والمضيفات المختلفة منفصلة، ولا ينتقل GitComet أبدًا من حساب إلى آخر تلقائيًا.

في Linux، تحتاج الاتصالات إلى سلسلة مفاتيح غير مقفلة توفّر Secret Service، مثل GNOME Keyring. إذا كانت سلسلة المفاتيح مقفلة، فلن يتمكن GitComet من إنشاء اتصال.
