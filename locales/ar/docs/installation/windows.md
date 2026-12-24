---
title: "Windows"
description: "تثبيت GitComet على Windows من Microsoft Store أو عبر مثبّت MSI موقّع أو ملف ZIP محمول لمعالجات x86-64 أو ARM64. التحقق من متطلبات Git ومن الإعداد."
section: Installation
sectionTitle: "التثبيت"
sectionOrder: 2
order: 3
origin: ai
---

ينبغي اختيار إصدار x86-64 أو ARM64 المناسب للجهاز، وتثبيت Git 2.53 أو أحدث أيضًا؛ إذ يستخدم GitComet ملف Git تنفيذيًا محليًا لعمليات المستودع.

## Microsoft Store

{% include "store-badge.njk" %}

## مثبّت MSI

مثبّت MSI الموقّع هو الطريقة المعتادة لتثبيت GitComet على Windows:

1. تنزيل مثبّت `.msi` المناسب للمعالج من [إصدارات GitComet](https://github.com/Auto-Explore/GitComet/releases).
2. تشغيل المثبّت.
3. اتباع خطوات معالج الإعداد.
4. تشغيل GitComet من قائمة ابدأ أو من اختصار سطح المكتب.

## ملف ZIP المحمول

يمكن أيضًا استخدام نسخة `.zip` المحمولة لمن لا يرغب في تشغيل مثبّت:

1. تنزيل ملف `.zip` المحمول من [إصدارات GitComet](https://github.com/Auto-Explore/GitComet/releases).
2. فك ضغط الأرشيف في أي مجلد.
3. فتح المجلد المفكوك.
4. تشغيل GitComet من الملف التنفيذي داخل ذلك المجلد.

## محرك الرسوميات

يجرّب إعداد **Automatic** لمحرك الرسوميات في GitComet استخدام DirectX 12 عندما يكون مدعومًا. وإذا فشل الاكتشاف أو التهيئة، فإنه يبدأ بـ DirectX 11 ويحفظ تفضيل التوافق هذا لمرات التشغيل القادمة. وإذا تعطّل DirectX 12 أثناء عمل GitComet، فتنتقل النافذة إلى DirectX 11 دون إعادة تشغيل، ويحفظ GitComet التفضيل نفسه.

بعد تحديث برنامج تشغيل بطاقة الرسوميات، يُفتح Global Settings ← **General** ← **Graphics** ← **Graphics renderer** ويُختار **Automatic** لتجربة DirectX 12 من جديد. يتطلب تغيير المحرك إعادة التشغيل؛ ويعرض التطبيق **Restart now** أو **Later**. تحديث برنامج التشغيل أو التطبيق وحده لا يعيد ضبط تفضيل DirectX 11 المحفوظ.

## التحقق

بعد التثبيت، ينبغي التأكد من أن GitComet يعمل بصورة صحيحة ويمكنه فتح مستودع محلي.

يُفتح Global Settings عبر `Ctrl+,` ثم يُختار **Executables** للتحقق من إصدار Git والمسار المكتشفين. وإذا لم يُعثر على Git عبر **System PATH**، فيُستخدم **Custom executable**.

لاستخدام الفروق وmerge من سطر الأوامر، يُشغَّل `gitcomet.exe setup` من مجلد التطبيق المثبّت أو المفكوك، أو يُستخدم المسار الكامل للملف التنفيذي. التفاصيل في [أدوات الفروق وmerge](/diff-and-merge-tools/).
