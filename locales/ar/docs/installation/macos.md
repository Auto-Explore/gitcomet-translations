---
title: "macOS"
description: "تثبيت GitComet على macOS 13 أو أحدث عبر Homebrew أو صورة قرص لمعالجات Apple Silicon أو Intel. التحقق من إعداد Git وحل مشكلات التشغيل الشائعة."
section: Installation
sectionTitle: "التثبيت"
sectionOrder: 2
order: 2
origin: ai
---

## Homebrew

يدعم GitComet نظام macOS 13 Ventura أو أحدث على أجهزة Mac بمعالجات Apple Silicon وIntel.

يُثبَّت تطبيق سطح المكتب والأمر `gitcomet` عبر [Homebrew cask](https://formulae.brew.sh/cask/gitcomet):

```bash
brew install --cask gitcomet
```

يتضمن الـ cask الأمر الذي يستخدمه `gitcomet setup` و`difftool` و`mergetool`؛ ولا حاجة إلى حزمة CLI منفصلة.

## صورة القرص (.dmg)

من دون Homebrew، يمكن تثبيت GitComet يدويًا من صورة القرص الخاصة بنظام macOS:

1. تنزيل ملف `.dmg` لمعمارية `arm64` ‏(Apple Silicon) أو `x86_64` ‏(Intel) من [إصدارات GitComet](https://github.com/Auto-Explore/GitComet/releases).
2. فتح صورة القرص.
3. سحب GitComet إلى مجلد التطبيقات.
4. تشغيل GitComet من مجلد التطبيقات.

سحب التطبيق إلى مجلد التطبيقات لا يثبّت أمرًا في الـ shell. يمكن استدعاء الملف التنفيذي المضمّن مباشرة:

```bash
/Applications/GitComet.app/Contents/MacOS/gitcomet --help
```

يُستخدم المسار نفسه مع `setup` لتسجيل التطبيق بصفة [أداة الفروق وmerge في Git](/diff-and-merge-tools/).

## حل المشكلات على macOS

تُوزَّع تنزيلات macOS العامة الحالية بصيغة صور أقراص موثّقة من Apple. إذا أبلغ macOS أن التطبيق تالف أو تعذّر فتحه، فينبغي تنزيل نسخة جديدة من أحدث إصدار يناسب المعالج واستبدال التطبيق القديم بها. وإذا استمرت المشكلة، فيُذكر في البلاغ اسم ملف الإصدار ونص رسالة macOS بدقة.

إذا لم يعثر GitComet على Git، فيُفتح Global Settings ← **Executables** للتحقق من الإصدار والمسار المكتشفين. ينبغي اختيار ملف تنفيذي لإصدار Git 2.53 أو أحدث؛ فقد يكون إصدار Git المرفق بأدوات التطوير الموجودة أقدم.

عند تشغيل GitComet من Finder أو Dock أو عبر `open`، يمنحه macOS قيمة `PATH` محدودة. عندها يضيف GitComet المجلدات الموجودة عادةً في الطرفية: Homebrew (`/opt/homebrew/bin` و`/usr/local/bin`) وMacPorts (`/opt/local/bin`) والمدخلات الواردة في `/etc/paths` و`/etc/paths.d`. وبذلك يعثر Git على البرامج المساعدة مثل `git-lfs` ومديري بيانات الاعتماد و`gpg`. أما الأدوات في المجلدات التي يضيفها ملف إعداد الـ shell فقط، مثل `~/.cargo/bin` أو مجلد مدير إصدارات، فتبقى غير مكتشفة. يمكن تحديد هذه البرامج بمسار مطلق في إعدادات Git، أو تشغيل GitComet من الطرفية عبر `gitcomet`.

## التحقق

```bash
git --version
gitcomet --help
```

عند التثبيت من صورة قرص، يُستخدم مسار الملف التنفيذي المضمّن المذكور أعلاه. ولإكمال التحقق، يُشغَّل GitComet من مجلد التطبيقات ويُفتح مستودع.
