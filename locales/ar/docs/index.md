---
title: "مقدمة"
navTitle: "مقدمة"
description: "تثبيت GitComet وتعلّم تصفّح المستودع وتنفيذ stage بدقة وأعمال السجل وأدوات الفروق وmerge والاختصارات والمظاهر وحل المشكلات."
section: Introduction
sectionTitle: "مقدمة"
sectionOrder: 1
order: 1
origin: ai
---

GitComet عميل Git لسطح المكتب مفتوح المصدر لأنظمة Linux وmacOS وWindows. يُستخدم لتصفّح سجل المستودع ومراجعة التغييرات وتنفيذ stage لها وإنشاء commits وإدارة الـ branches وحل التعارضات.

يجري العمل على سطح المكتب محليًا دون حساب GitComet. وتتصل عمليات fetch وpull وpush بمستودعات Git البعيدة المضبوطة لديك. النسخة مفتوحة المصدر مجانية للاستخدام الشخصي والتجاري.

## نقطة البداية

- [**التثبيت**](/installation/) من الحزم أو من المصدر
- [**الخطوات الأولى**](/getting-started/) لفتح مستودع وتنفيذ أول commit وأساسيات Git والمصادقة
- [**مراجعة التغييرات**](/getting-started/reviewing-changes/) لتنفيذ stage للأسطر والأجزاء، والمقارنات، ومحرر الملفات، وblame
- [**أدوات الفروق وmerge**](/diff-and-merge-tools/) لاستخدام GitComet بصفة `git difftool` و`git mergetool`
- [**اختصارات لوحة المفاتيح**](/keyboard-shortcuts/) للتطبيق وإدخال النص والتنقل بين الفروق
- [**المظاهر**](/themes/) للمظاهر المدمجة وتبديل المظهر وحزم JSON للمظاهر المخصصة
- [**حل المشكلات**](/troubleshooting/) لتشخيص المشكلات

عند استخدام GitComet لأول مرة، يُنصح بالبدء من [التثبيت](/installation/) ثم متابعة [الخطوات الأولى](/getting-started/).

## مسارات العمل اليومية

- مراجعة الفروق ضمن السطر أو جنبًا إلى جنب، سطرًا بسطر أو بحسب بنية الشيفرة مع [Difftastic](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic)، ملفًا واحدًا في كل مرة أو [كل الملفات في عرض واحد](/getting-started/reviewing-changes/#scroll-through-all-files).
- تنفيذ stage لملفات كاملة أو أجزاء أو أسطر منفردة.
- مقارنة الـ commits والـ branches والـ tags بعضها ببعض أو مع شجرة العمل.
- ترتيب السجل المحلي عبر [rebase التفاعلي](/getting-started/git-concepts/rebase/#interactive-rebase-in-gitcomet) وsquash وcherry-pick.
- العمل مع [worktrees المرتبطة](/getting-started/git-concepts/worktree/#linked-worktrees) و[submodules](/getting-started/git-concepts/submodules/) و[stashes](/getting-started/git-concepts/stash/)، بما في ذلك stash لملفات أو أجزاء أو أسطر محددة.
- [تحديث branch أو تنفيذ push له](/getting-started/git-concepts/branch/#update-or-push-a-branch-without-checking-it-out) دون checkout، وتشغيل أوامر [Git Flow](/getting-started/git-concepts/branch/#git-flow).
- حل التعارضات في [أداة merge التفاعلية](/diff-and-merge-tools/#interactive-conflict-resolution) أو تسجيل GitComet بصفة difftool وmergetool لسطر الأوامر.
- فتح لوحة الأوامر عبر `Cmd+P` على macOS أو `Ctrl+P` على Windows وLinux للعثور على أي إجراء.

## النسخ والإصدارات

تغطي هذه الأدلة تطبيق سطح المكتب مفتوح المصدر **GitComet 0.4.0**، بما فيه مساحات العمل ومجموعات علامات تبويب الـ worktrees وإدارة الملفات وفروق Difftastic وGit Flow وGit LFS وgit-annex ومعاينة الصور ومخططات Mermaid. ويضيف GitComet Pro، وهو النسخة المدفوعة، الاتصال بالمنصات ومراجعة طلبات السحب ومساعدة الذكاء الاصطناعي وتسجيل الدخول الموحّد. الإعداد ومسارات العمل مشروحة في [أدلة GitComet Pro](/pro/). وتعرض [صفحة GitComet Pro](https://gitcomet.dev/pro/) الخطط والأسعار، وتقارن [صفحة النسخ](https://gitcomet.dev/#editions) بين النسخ.

يتطور GitComet بسرعة. إذا كان عنصر موصوف هنا غير موجود في التطبيق المثبّت، فينبغي مقارنة إصدار التطبيق مع [سجل التغييرات](https://gitcomet.dev/changelog/) و[الإصدارات المنشورة](https://github.com/Auto-Explore/GitComet/releases).

## موارد إضافية

- [طلب ميزة أو الإبلاغ عن خطأ](https://github.com/Auto-Explore/GitComet/issues)
- [الانضمام إلى Discord](https://discord.gg/2ufDGP8RnA)
- [ما يقدّمه GitComet](https://gitcomet.dev/features/): القائمة الكاملة للميزات.
- [سجل التغييرات](https://gitcomet.dev/changelog/): كل الإصدارات، من الأحدث إلى الأقدم.
