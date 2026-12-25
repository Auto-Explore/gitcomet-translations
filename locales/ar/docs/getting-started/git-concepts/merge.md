---
title: "merge"
description: "كيف يجمع merge في Git بين الـ branches، ومتى يحدث fast-forward، وكيف قد تظهر التعارضات."
section: Getting Started
sectionTitle: "الخطوات الأولى"
sectionOrder: 3
order: 15
origin: ai
---

يجمع merge (الدمج) تغييرات خط تطوير مع خط آخر، وعادةً ما يجلب commits من [branch](../branch/) إلى الـ branch الحالي.

عند تنفيذ merge، يحتفظ Git بالـ commits والسجلات الموجودة، ثم يسجّل أن خطَّي العمل التقيا الآن. وهذا من أهم الفروق بين merge و[rebase](../rebase/) الذي يعيد كتابة الـ commits بإعادة تطبيقها في مكان آخر.

## ما الذي يفعله merge

لنفترض أن `main` و`feature/login` تقدّم كلٌّ منهما على حدة.

عند تنفيذ merge للـ branch المسمّى `feature/login` في `main`، يحاول Git الجمع بين خطَّي العمل بحيث يحتوي `main` على مجموعتَي التغييرات.

ببساطة:

- يكون العمل على الـ branch المراد تحديثه.
- يُنفَّذ merge للـ branch الآخر فيه.
- يجمع Git بين السجلَّين بدلًا من استبدال أحدهما بالآخر.

```text
A --- B --- C  main
       \
        D --- E  feature/login
```

بعد تنفيذ merge للـ branch المسمّى `feature/login` في `main`، قد يبدو السجل هكذا:

```text
A --- B --- C ------- F  main
       \             /
        D --------- E  feature/login
```

هنا، `F` هو merge commit، وهو يصل بين خطَّي [السجل](../history-and-head/).

## fast-forward وmerge commits

لا ينشئ كل merge ما يُسمّى merge commit.

إذا لم يتحرك الـ branch الحالي منذ انفصال الـ branch الآخر، فقد يتمكن Git من تنفيذ merge بطريقة fast-forward. وفي هذه الحالة يكتفي Git بنقل اسم الـ branch إلى الأمام حتى [commit](../commit/) الأحدث.

إذا كانت في كلا الـ branches commits جديدة، فعادةً ما ينشئ Git بدلًا من ذلك merge commit. ولهذا الـ commit أبوان، وهو يحدّد النقطة التي التقى عندها السجلّان.

## لماذا يفيد merge

يُستخدم merge عادةً من أجل:

- نقل branch ميزة مكتملة إلى `main`.
- إعادة branch إصلاح خطأ إلى branch الإصدار.
- ضم العمل من branch آخر دون إعادة كتابة الـ commits الموجودة.

وهذا أحد أسباب كون merge خيارًا مريحًا للعمل المشترك في كثير من الأحيان، فهو يُبقي بنية الـ branches الأصلية ظاهرة.

## قد يسبّب merge تعارضات

إذا غيّر خطّا العمل الكود نفسه بطريقتين غير متوافقتين، فقد يتوقف Git ويطلب حل [تعارض merge](../merge-conflicts/).

لا يعني التعارض أثناء merge أن المستودع تالف، بل يعني أن Git يحتاج إلى مساعدة لتحديد المحتوى النهائي للملف.

## إيقاف merge أو التراجع عنه

أثناء تنفيذ merge، يعرض GitComet زر **Abort merge** باللون الأحمر بجوار **MERGING** في شريط إجراءات المستودع. وعند التأكيد يُلغى merge ويُتجاهل ما أُنجز من حل التعارضات.

بعد اكتمال merge، بما في ذلك fast-forward، يمكن استخدام إجراءات reset في السجل لإعادة الـ branch الحالي إلى الـ commit السابق، أو إنشاء branch جديد من ذلك الـ commit لإبقاء الـ branch الأصلي متاحًا. الخطوات وأوضاع reset وكيفية التعامل مع merge سبق تنفيذ push له موضّحة في [إيقاف merge أو التراجع عنه](/getting-started/undoing-a-merge/).

## merge مقابل rebase

يجمع كلٌّ من merge و[rebase](../rebase/) العمل من branches مختلفة، لكن بطريقتين مختلفتين.

- يحافظ merge على بنية الـ branches الموجودة وقد ينشئ merge commit.
- يعيد rebase كتابة الـ commits على أساس جديد ويغيّر معرّفاتها.

لا يوجد خيار أفضل دائمًا. تختار الفرق بحسب مسار عملها، لكن merge غالبًا ما يكون أسهل فهمًا عندما يعتمد عدة أشخاص بالفعل على السجل الموجود.
