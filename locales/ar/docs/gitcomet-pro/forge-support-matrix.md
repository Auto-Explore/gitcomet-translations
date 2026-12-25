---
title: "جدول دعم المنصات"
navTitle: "جدول دعم المنصات"
description: "مقارنة عمليات تطبيق سطح المكتب GitComet Pro بحسب المنصة وإصدار الخادم، بما في ذلك الإصدارات الأقدم المستضافة ذاتيًا."
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 4
origin: ai
---

مقارنة الإجراءات المتاحة لكل منصة في **GitComet Pro 1.0.5**. رُوجع الجدول في 25 نوفمبر 2026. يصف عمود **GHE.com** الإصدار Pro 1.0.6 ورُوجع في 8 ديسمبر 2026: لا يتصل Pro 1.0.5 بـ GitHub Enterprise Cloud مع تحديد موقع البيانات. ويصف الصف **حذف الـ branch الخاص بطلب سحب نُفّذ له merge** الإصدار Pro 1.1.0. عند استخدام Pro 1.0.4 مع GitHub Enterprise Server، توجد التفاصيل في [مقارنة الإصدارات](#opening-a-private-pull-request-on-github-enterprise-server).

يوضّح الإصدار المرتبط برابط، مثل **1.26+**، أول إصدار للمنصة يتيح فيه GitComet هذا الإجراء. لعرض التفاصيل، يُوضع المؤشر فوق الإصدار أو يُحدَّد.

<a href="./forge-support-matrix.csv" download>تنزيل الجدول الكامل (CSV، بالإنجليزية)</a>. في جدول البيانات، يُثبَّت صف العناوين والعمودان **Area** و**Operation**.

## المشكلات المعروفة

{% include "forge-support/known-issues.njk" %}

## مقارنة العمليات الشائعة

{% include "forge-support/common-operations.njk" %}

## كل العمليات بحسب المنصة

تُفتح المنصة المستخدمة ثم يُختار مجال الميزات. يشمل «طلب السحب» الـ merge request في GitLab. لحسابات GitHub Enterprise Cloud على `github.com` يُستخدم **GitHub.com**. ولعنوان مؤسسة ينتهي بـ `.ghe.com` يُستخدم **GHE.com**، وهو يتطلب Pro 1.0.6 أو أحدث. ولـ Gitea.com وCodeberg يُستخدم إصدار Gitea أو Forgejo المكتشف.

{% include "forge-support/all-operations.njk" %}

## فتح طلب سحب خاص على GitHub Enterprise Server

في **Pro 1.0.4**، يتحقق Explore من إصدار GitHub Enterprise Server (GHES) قبل تحميل طلبات السحب. أما Pro 1.0.5 فيحاول القراءة حتى عندما يعرض Global Settings تحذيرًا بشأن الإصدار. يفترض الجدول أن الخادم الصحيح متصل، وأن المستودع الخاص تمت الموافقة عليه على هذا الجهاز، وأن لبيانات الاعتماد صلاحية القراءة. يصف **3.23.0-rc.1** في الجدول الكامل الإصدار المرشّح. [إعداد الاتصال بالمنصة](../forge-connections/#approve-repositories) · [ملاحظات إصدار Pro 1.0.4](https://gitcomet.dev/pro/changelog/#v1.0.4)

{% include "forge-support/private-pull-requests.njk" %}

## كيفية قراءة الخلايا

{% from "forge-support/macros.njk" import status with context %}

| الخلية | المعنى |
| --- | --- |
| {{ status("Yes") }} | يتيح GitComet هذه العملية للمنتج والإصدار المحددين. وقد يؤثر فيها الترخيص، والموافقة المحلية على المستودع، ووصول الحساب، ونطاقات الرمز، وإعدادات المستودع، وحالة طلب السحب أو التشغيل. |
| {{ status("No") }} | لا يوجد في هذه النسخة إجراء أصلي للعملية على هذه المنصة وهذا الإصدار. وقد تتيحها المنصة عبر موقعها أو واجهة API الخاصة بها. |
| [1.26+](#from-gitea-1-26) | يتطلب هذا الإجراء إصدارًا أحدث من المنصة نفسها. في هذا المثال، يتيح GitComet الإجراء بدءًا من Gitea 1.26. |
| {{ status("Known issue") }} | يتيح GitComet الإجراء، لكن طلبه يتعارض مع واجهة API لدى المورّد أو فشل على خادم تم إعداده. لمعرفة الإصدارات المتأثرة وما ينبغي فعله، تُحدَّد الخلية المميّزة. |
| **{{ "Browser" | supportLabel }}** / **{{ "N/A" | supportLabel }}** | «المتصفح» يفتح موقع المنصة لهذا الإجراء. و«لا ينطبق» يعني أن الصف خاص بمنتج آخر، مثل حد المدخلات في GitHub. |
| **{{ "Best effort" | supportLabel }}** | إصدار GHES أقدم من 3.20، وهو الحد الأدنى لـ Pro 1.0.5، أو أن إصداره غير معروف. يحاول GitComet تنفيذ العملية ويقرر الخادم هل تنجح. وينطبق هذا التحفظ أيضًا على الأوضاع والحدود المذكورة لهذه الإصدارات. |
| **{{ "Adapter only" | supportLabel }}** | يستطيع GitComet إنشاء الطلب، لكن Explore يحتاج إلى صلاحية صريحة لطلب السحب هذا قبل أن يتيح الإجراء. ولا يوفر الاتصال هنا تلك الصلاحية. يُستخدم موقع المنصة. |
| **{{ "If enabled" | supportLabel }}** / **{{ "Licensed feature" | supportLabel }}** | يجب أن يفعّل المستودع merge التلقائي أو قائمة انتظار merge في GitHub أو merge train في GitLab، بحسب الحالة. ويجب أيضًا أن يؤكد GitLab ميزته المرخّصة قبل أن يتيح GitComet حكم المراجعة المقابل. |
| **{{ "Local" | supportLabel }}** / **{{ "Synced" | supportLabel }}** | تبقى المسودات المحلية أو علامات الملفات التي عُرضت على هذا الجهاز. تستخدم العلامات المتزامنة واجهة API للملفات التي عُرضت في GitHub، ويُحفظ التقدم محليًا عندما لا يوفر الخادم الحقول اللازمة. |
| **{{ "Native review" | supportLabel }}** / **{{ "Draft notes" | supportLabel }}** | تبقى المراجعة المعلّقة الأصلية على المنصة إلى أن تُرسَل. ويخزّن GitLab ملاحظات مسودة منفردة إلى أن تُنشر. |
| **{{ "Server search" | supportLabel }}** / **{{ "Loaded rows" | supportLabel }}** | «بحث الخادم» يستعلم من المنصة. و«الصفوف المحمّلة» يبحث فقط في النتائج التي جلبها GitComet بالفعل. |
| **{{ "Registered app" | supportLabel }}** / **{{ "Hosted only" | supportLabel }}** | يتطلب تسجيل الدخول من المتصفح تطبيقًا مسجّلًا في نسخة سطح المكتب. وهو متاح لـ Gitea على Gitea.com ولـ Forgejo على Codeberg. وتستخدم الخوادم المستضافة ذاتيًا رمزًا. |
| **{{ "Per-PR REST" | supportLabel }}** / **{{ "Batched GraphQL" | supportLabel }}** | يجلب GitComet ملخصات الفحوص لطلب سحب واحد في كل مرة، أو في استعلام واحد لعدة طلبات سحب. |
| **{{ "Run ID" | supportLabel }}** / **{{ "Run lookup" | supportLabel }}** / **{{ "Server dependent" | supportLabel }}** | بعد بدء مسار عمل في GitHub، يفتح GitComet التشغيل بالمعرّف المُعاد أو يبحث عن التشغيل الجديد. و«بحسب الخادم» يعني أنه يتعامل مع أي من الردّين. ويُفترض أن خادم GHES غير معروف الإصدار يسمح بـ 25 مدخلًا يدويًا. |
| **{{ "No inputs" | supportLabel }}** / **{{ "YAML only" | supportLabel }}** / **{{ "Project upload" | supportLabel }}** | يحتاج **Run again** في Bitbucket Cloud إلى pipeline سابق معروف أن مدخلاته فارغة. في Azure، تبدأ الـ pipelines من نوع YAML داخل التطبيق وتُفتح الـ pipelines الكلاسيكية على الموقع. ويعيد GitLab مرجع Markdown للملف المرفوع إلى المشروع. |
| **{{ "Needs REST 7.1" | supportLabel }}** | يرسل GitComet طلبات REST 7.1. يذكر Microsoft الإصدار REST 7.0 لـ Azure DevOps Server 2022 و7.1 لـ Server 2022.1. [جدول إصدارات API لدى Microsoft](https://learn.microsoft.com/en-us/rest/api/azure/devops/#api-and-tfs-version-mapping) |

## الحد الأدنى لإصدارات المنصات

{% include "forge-support/versions.njk" %}

## ما تغطيه الاختبارات

يصف الجدول إجراءات تطبيق سطح المكتب. تتحقق اختبارات المحوّل من الإجراءات التي يعلن عنها بحسب المنتج والإصدار. وتتحقق اختبارات أخرى من أن العميل يوقف عمليات الكتابة غير المدعومة قبل إرسالها. ولا تكفي هذه الفحوص وحدها لإثبات نقاط النهاية التي ينفّذها المورّد.

- **GitHub.com.** شملت جلسة حقيقية للتطبيق الاتصال برمز والموافقة على المستودع. وشمل اختبار على مستودع حقيقي قراءة طلبات السحب، والانتقال بين المسودة والجاهزية، وتحديث branch، وتنفيذ merge. ويتحقق CI لـ Pro 1.0.5 أيضًا من طلبي قائمة انتظار merge وفق مخطط GraphQL لدى GitHub. يرسل Pro 1.0.4 مدخلًا خاطئًا عند مغادرة قائمة الانتظار. وفي ذلك الإصدار، يُفتح طلب السحب على GitHub لمغادرة القائمة. [مدخل GitHub لمغادرة قائمة الانتظار](https://docs.github.com/en/graphql/reference/pulls#dequeuepullrequestinput)
- **GitHub Enterprise Cloud مع تحديد موقع البيانات (GHE.com).** شملت جلسة حقيقية للتطبيق في مؤسسة تجريبية، برمز دقيق الصلاحيات ومستودع خاص، الاتصال برمز، والموافقة على المستودع، وقوائم طلبات السحب والمشكلات وActions، وفتح طلب سحب، وإنشاء مشكلة والتعليق عليها وتسميتها وتعيينها وإغلاقها وإعادة فتحها. وتعيد اختبارات التطبيق تشغيل تسجيلات تلك الجلسات. لم تُجرَّب هناك الكتابة في طلبات السحب ولا تشغيلات مسارات العمل ولا السجلات ولا النواتج، وتتبع تلك الخلايا GitHub.com. ولا يستطيع الرمز دقيق الصلاحيات قراءة تشغيلات فحوص طلب السحب على أي مضيف GitHub. [صلاحيات الرمز](../forge-connections/github/#token-permissions)
- **GitHub Enterprise Server.** تحققت اختبارات خاصة بكل إصدار من طلبات REST وGraphQL وفق المخططات التي ينشرها GitHub للإصدارات 3.18 و3.19 و3.20 و3.21 و3.22 و3.23.0-rc.1. تغطي الاختبارات عمليات مختارة، منها قراءة طلب سحب خاص تمت الموافقة على مستودعه. وقد شُغّلت على خوادم محاكاة. وللإصدار 3.6 والخوادم غير معروفة الإصدار اختبارات تعتمد على بيانات ثابتة. فمثلًا، يوثّق GitHub قائمة انتظار merge على GHES 3.20، بينما لا يتيح GitComet عناصر التحكم في القائمة هناك. [قوائم انتظار merge في GHES 3.20](https://docs.github.com/en/enterprise-server@3.20/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue)
- **Gitea وForgejo.** يشغّل CI محوّل سطح المكتب على Gitea 1.25.0 و1.26.0 و1.27.1 وعلى Forgejo 17.0.2. ويتحقق من اكتشاف المستودعات، وقراءة طلبات السحب الخاصة الموافَق عليها، وكتابة مشكلة مع قراءة مستقلة للتأكد. وعلى Gitea يتحقق أيضًا من خطأ حل سلاسل النقاش في 1.25.0 ومن تغييري الحالة في الإصدارين الأحدث. وأضافت اختبارات مباشرة لواجهة API تفاعلات على طلبات السحب وأزالتها في كل الإصدارات التسعة المعروضة، مع أن التطبيق لا يتضمن عنصر تحكم في التفاعلات. [واجهة API لـ Gitea](https://docs.gitea.com/api/1.27/) · [واجهة API لـ Forgejo](https://forgejo.org/docs/latest/user/api/usage/)
- **GitLab وAzure DevOps.** يتحقق CI من بحث محوّل GitLab عن المشاريع ومن سرد الـ merge requests ومهام الـ pipeline وفق مخطط GitLab 19.5.1. ونزّلت اختبارات مباشرة منفصلة لواجهة API نواتج بناء من GitLab بإدارة ذاتية ومن Azure DevOps Services. لا يتيح GitComet تنزيل النواتج مباشرة في أي منهما. ولم يكشف خادم GitLab الحقيقي عن إصداره. ومتطلبات Azure DevOps Server مأخوذة من طلبات التطبيق ومن جدول الإصدارات لدى Microsoft. [واجهة API لنواتج المهام في GitLab](https://docs.gitlab.com/api/job_artifacts/#download-job-artifacts-by-job-id) · [واجهة API لنواتج البناء في Azure](https://learn.microsoft.com/en-us/rest/api/azure/devops/build/artifacts/list?view=azure-devops-rest-7.1)
- **Bitbucket.** يتحقق CI من البحث عن المستودعات وسرد طلبات السحب وتعديل طلب سحب مع رقم نسخته وفق مخططي Data Center 8.18 و10.2. وتحققت عمليات محاكاة منفصلة من قائمة طلبات السحب في Cloud وقبلت طلب إنشاء مستودع في Data Center 10.2 لا يتيحه التطبيق. وأعاد مستودع Cloud حقيقي HTTP 410 لمتتبّع المشكلات الموقوف، بينما أعادت تفاصيل المستودع 200. [إيقاف متتبّع المشكلات في Cloud](https://developer.atlassian.com/cloud/bitbucket/changelog/#CHANGE-3401) · [OpenAPI لـ Data Center 10.2](https://dac-static.atlassian.com/server/bitbucket/10.2.swagger.v3.json)

تصف الخلايا المتبقية تنفيذ التطبيق وفحوصه للإصدارات. تغطي الاختبارات طلبات مختارة وبيانات ثابتة وخوادم حقيقية. ولا تثبت أن المورّد يدعم كل عملية أو يرفضها في كل إصدار.
