---
title: "المظاهر"
description: "اختيار مظهر GitComet ومعرفة مكان تخزين ملفات المظاهر."
section: Themes
sectionTitle: "المظاهر"
sectionOrder: 6
order: 1
origin: ai
---

يدعم GitComet المظاهر المدمجة والمظاهر المخصصة التي يضيفها المستخدمون.

المظاهر المدمجة مضمّنة في الملف التنفيذي لـ GitComet. أما المظاهر المخصصة فهي ملفات حزم JSON توضع في مجلد المظاهر الخاص بالمستخدم.

## اختيار مظهر

1. تُفتح نافذة Global Settings عبر `Cmd+,` على macOS أو `Ctrl+,` على Windows وLinux.
2. يُفتح **Appearance** ويُختار مظهر.
3. يتبع `Automatic` مظهر النافذة الحالي الفاتح أو الداكن، ويمكن اختيار أي مظهر بالاسم ليبقى ثابتًا مهما كان مظهر النظام.

يُطبَّق التغيير فور اختيار المظهر.

لإعطاء مساحة عمل مظهرًا خاصًا بها، يُفتح Global Settings ← **Workspaces** وتُختار مساحة العمل ثم مظهرها الخاص. وتستمر مساحات العمل الأخرى في استخدام اختيارها أو المظهر العام.

## المظاهر المدمجة الحالية

| العائلة | داكن | فاتح |
| --- | --- | --- |
| GitComet | GitComet Dark، Amber Dark | GitComet Light، Sunset Veil |
| Grove | Grove Dark | Grove Light |
| Ocean | Ocean Dark | Ocean Light |
| Ember | Ember Dark | Ember Light |
| Iris | Iris Dark | Iris Light |
| Rose | Rose Dark | Rose Light |
| Tokyo Night | Tokyo Night، Tokyo Night Storm | Tokyo Night Light |
| GitHub | GitHub Dark | GitHub Light |
| One Dark Pro | One Dark Pro | — |
| Solarized | Solarized Dark | Solarized Light |
| Gruvbox | Gruvbox Dark | Gruvbox Light |
| Nord | Nord | — |
| Monokai | Monokai | — |
| Catppuccin | Catppuccin Frappé، Catppuccin Mocha | Catppuccin Latte |
| Night Owl | Night Owl | Night Owl Light |
| Eldritch | Eldritch Cthulhu، Eldritch Abyss | Eldritch Dusk |

يبدّل **Automatic** بين GitComet Light وGitComet Dark بحسب مظهر النظام.

هذه المظاهر معرّفة في [موارد المظاهر](https://github.com/Auto-Explore/GitComet/tree/main/crates/gitcomet-ui-kit/assets/themes) الخاصة بالتطبيق ومدمجة في الملف التنفيذي عند البناء.

## تدرّج الرسم البياني لسجل Git

يتحكم Global Settings ← **Git log** ← **Show graph gradient** في التدرّج الملوّن بلون المسار بجانب الرسم البياني للـ commits. وهو مفعّل افتراضيًا؛ وعند إيقافه تبقى خطوط الرسم البياني وألوان المسارات وحدود الـ commits الملوّنة. يتبع التدرّج مظهر كل نافذة؛ ويمكن لمصممي المظاهر ضبطه أو تعطيله باستخدام [`graph_fade_opacity`](/themes/custom-themes/#graph-gradient).

## الخطوط والكثافة والتكبير

يتيح Global Settings ← **Appearance** اختيار الكثافة **Compact** أو **Comfortable** أو **Spacious**، وأحجامًا منفصلة لنص الواجهة ونص المحرر وMarkdown المعروض. تغيّر الكثافة المسافات، ولا تغيّر حجم الخط.

يُضبط التكبير عبر `Cmd++` و`Cmd+-` و`Cmd+0` على macOS، أو `Ctrl++` و`Ctrl+-` و`Ctrl+0` على Windows/Linux. ينطبق التكبير على النافذة الحالية. ويحدد Global Settings ← **Appearance** ← **Interface** ← **Default UI scale** المقياس الأولي للنوافذ الجديدة والقيمة التي يستخدمها Reset Zoom.

## مكان ملفات المظاهر

توضع ملفات `.json` للمظاهر المخصصة في مجلد المظاهر الخاص بالمستخدم. ويتضمن Global Settings ← **Appearance** الزر **Open custom theme folder** لفتحه مباشرة.

| المنصة | مجلد المظاهر |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet/themes` أو `~/.local/share/gitcomet/themes` |
| macOS | `~/Library/Application Support/gitcomet/themes` |
| Windows | `%LOCALAPPDATA%\gitcomet\themes` أو `%APPDATA%\gitcomet\themes` |

لا تُكتب المظاهر المدمجة هنا لأنها داخل الملف التنفيذي، فلا يحوي هذا المجلد إلا المظاهر المضافة. ويتجاهل GitComet أيضًا أي ملف يطابق اسمه مظهرًا مدمجًا، مثل `gitcomet.json` أو `github.json` أو `nord.json` أو `catppuccin.json` أو `eldritch.json`. ويجب أن تختلف مفاتيح المظاهر المخصصة أيضًا عن المفاتيح المدمجة. يسرد Global Settings ← **Appearance** الملفات والمظاهر التي جرى تخطيها مع الأسباب.

تنسيق JSON المدعوم وقائمة الحقول موضّحان في [المظاهر المخصصة](/themes/custom-themes/). يجب أن تصرّح ملفات المظاهر بـ `"schema_version": 2`؛ ويُتخطى الملف الذي لا يحويها.
