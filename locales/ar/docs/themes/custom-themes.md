---
title: "المظاهر المخصصة"
description: "تنسيق JSON للمظاهر المخصصة في GitComet والحقول المدعومة ومواقع الملفات. إنشاء أنظمة ألوان، وتحميل حزم المظاهر، والانتقال إلى الإصدار 2 من المخطط."
section: Themes
sectionTitle: "المظاهر"
sectionOrder: 6
order: 5
origin: ai
---

يحمّل GitComet المظاهر المخصصة من ملفات حزم JSON في مجلد المظاهر الخاص بالمستخدم.

تستخدم ملفات المظاهر **الإصدار 2 من المخطط (schema)**. يُرفض الملف الذي لا يحوي `schema_version` مباشرة؛ وللمظاهر المكتوبة قبل ظهور هذا المخطط، التفاصيل في [الانتقال من التنسيق الأقدم](#migrating-from-the-older-format).

## موقع ملفات المظاهر

ينشئ GitComet مجلد مظاهر المستخدم عند بدء التشغيل، ولا يحمّل ملفات `.json` المخصصة إلا من هذا الموقع:

| المنصة | مجلد المظاهر |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet/themes` أو `~/.local/share/gitcomet/themes` |
| macOS | `~/Library/Application Support/gitcomet/themes` |
| Windows | `%LOCALAPPDATA%\gitcomet\themes` أو `%APPDATA%\gitcomet\themes` |

المظاهر المدمجة مضمّنة في الملف التنفيذي لـ GitComet ولا تُكتب في هذا المجلد، فهو مخصص بالكامل لمظاهر المستخدم.

يُستخدم **Open custom theme folder** ضمن Global Settings ← **Appearance** للوصول إليه من التطبيق.

## مخطط JSON

تنبيه: قد يتغيّر تنسيق JSON للمظاهر لأن واجهة GitComet لا تزال قيد التطوير النشط.

كل ملف مظهر هو حزمة لها اسم وتحوي مظهرًا واحدًا أو أكثر. يتضمن المثال أدناه كل الحقول المدعومة حاليًا. ويمكن حفظه مباشرة كملف `.json`؛ والحقول الاختيارية مشروحة أدناه.

```json
{
  "schema_version": 2,
  "name": "My Theme Pack",
  "author": "Example Author",
  "themes": [
    {
      "key": "my_theme_dark",
      "name": "My Theme Dark",
      "appearance": "dark",
      "graph_fade_opacity": 0.10,
      "colors": {
        "surface": {
          "canvas": "#10131aff",
          "chrome": "#171b24ff",
          "panel": "#171b24ff",
          "raised": "#1d2230ff",
          "input": "#202633ff"
        },
        "foreground": {
          "primary": "#edf1f7ff",
          "secondary": "#9ea7b8ff",
          "disabled": { "hex": "#9ea7b8ff", "alpha": 0.62 },
          "placeholder": "#ffffff59",
          "emphasis": "#ffffffff"
        },
        "stroke": {
          "subtle": "#ffffff14",
          "default": "#2c3445ff",
          "control": "#556176ff"
        },
        "interaction": {
          "hover_overlay": { "hex": "#edf1f7ff", "alpha": 0.07 },
          "pressed_overlay": { "hex": "#edf1f7ff", "alpha": 0.11 },
          "hover_background": "#222839ff",
          "pressed_background": "#3a4560d9",
          "selected_background": "#262c3bff",
          "selected_foreground": "#edf1f7ff",
          "selected_indicator": "#59b7ffff",
          "focus_ring": "#59b7ffff",
          "focus_background": { "hex": "#59b7ffff", "alpha": 0.16 }
        },
        "accent": {
          "foreground": "#59b7ffff",
          "solid": "#59b7ffff",
          "on_solid": "#08111cff",
          "subtle_background": "#183246ff"
        },
        "status": {
          "info": { "foreground": "#59b7ffff", "background": "#183246ff", "border": "#387ba7ff" },
          "success": { "foreground": "#9edb63ff", "background": "#20351fff", "border": "#59823fff" },
          "warning": { "foreground": "#ffc06aff", "background": "#3b2d1bff", "border": "#98713eff" },
          "danger": { "foreground": "#f16b73ff", "background": "#3b1d24ff", "border": "#95434aff" }
        },
        "editor": {
          "background": "#10131aff",
          "foreground": "#edf1f7ff",
          "gutter_background": "#10131aff",
          "line_number": "#9ea7b8ff",
          "cursor": "#edf1f7c7",
          "selection_background": "#59b7ff47",
          "search_match_background": "#3b2d1bff",
          "search_match_foreground": "#ffc06aff",
          "bracket_match_background": "#ffffff26",
          "occurrence_highlight_background": "#59b7ff26",
          "indent_guide": "#ffffff14"
        },
        "diff": {
          "added": { "foreground": "#b9f2c0ff", "background": "#163322ff", "word_background": "#b9f2c038", "focused_background": "#b9f2c033" },
          "removed": { "foreground": "#ffc4ccff", "background": "#40171dff", "word_background": "#ffc4cc38", "focused_background": "#ffc4cc33" },
          "modified": { "foreground": "#ffc06aff", "background": "#3b2d1bff", "word_background": "#ffc06a38", "focused_background": "#ffc06a33" }
        },
        "tooltip": { "background": "#0b0e14ff", "foreground": "#f5f7fbff" },
        "scrollbar": {
          "thumb": { "hex": "#9ea7b8ff", "alpha": 0.30 },
          "thumb_hover": { "hex": "#9ea7b8ff", "alpha": 0.42 },
          "thumb_pressed": { "hex": "#9ea7b8ff", "alpha": 0.52 }
        },
        "notice": {
          "background": "#1b2330ff",
          "border": "#39475cff",
          "foreground": "#edf1f7ff",
          "secondary": "#9ea7b8ff"
        },
        "interstitial": {
          "text": "#f6f7fbff",
          "muted": "#a8b1c6ff",
          "primary": {
            "text": "#04172bff",
            "background": "#5ac1feff",
            "background_hover": "#72c7ffff",
            "background_active": "#48b6eeff",
            "border": "#5ac1feff",
            "border_hover": "#72c7ffff",
            "border_active": "#48b6eeff"
          },
          "secondary": {
            "text": "#f6f7fbff",
            "background": "#ffffff26",
            "background_hover": "#ffffff33",
            "background_active": "#ffffff40",
            "border": "#ffffff47",
            "border_hover": "#ffffff66",
            "border_active": "#ffffff80"
          }
        },
        "shadow": "#000000ff",
        "graph_lane_palette": [
          "#ff6b6bff",
          "#ffd166ff",
          "#06d6a0ff",
          "#4dabf7ff"
        ],
        "graph_lane_hues": [
          0.00,
          0.18,
          0.42,
          0.63
        ]
      },
      "syntax": {
        "comment": "#7f8aa1ff",
        "comment_doc": "#91a0b8ff",
        "string": "#ffd27aff",
        "string_escape": "#8ce3b4ff",
        "string_regex": "#ff9b8dff",
        "string_special": "#ffc776ff",
        "keyword": "#7ec5ffff",
        "keyword_control": "#8fd8ffff",
        "preproc": "#71d8ffff",
        "number": "#9edb63ff",
        "boolean": "#b4e07aff",
        "function": "#78c4ffff",
        "function_method": "#87d0ffff",
        "function_special": "#96dbffff",
        "constructor": "#5cd7c7ff",
        "type": "#ffc06aff",
        "type_builtin": "#ffce87ff",
        "type_interface": "#ffd9a3ff",
        "namespace": "#9cc1ffff",
        "variable": "#f3f6fbff",
        "variable_parameter": "#c7d0deff",
        "variable_special": "#70c5ffff",
        "variable_builtin": "#78d8cbff",
        "property": "#66c2ffff",
        "label": "#c1b4ffff",
        "constant": "#9edb63ff",
        "constant_builtin": "#bfe68bff",
        "operator": "#c5ceddff",
        "punctuation": "#b4beceff",
        "punctuation_bracket": "#c2cadaff",
        "punctuation_delimiter": "#a9b4c7ff",
        "punctuation_special": "#8fd8ffff",
        "punctuation_list_marker": "#ff9b8dff",
        "tag": "#ffc06aff",
        "attribute": "#74caffff",
        "markup_heading": "#8fd8ffff",
        "markup_link": "#7ec5ffff",
        "text_literal": "#ffd27aff",
        "diff_plus": "#9edb63ff",
        "diff_minus": "#ff9b8dff",
        "diff_delta": "#7ec5ffff",
        "lifetime": "#80d2ffff"
      },
      "radii": {
        "panel": 12.0,
        "pill": 999.0,
        "row": 8.0,
        "control": 8.0,
        "popover": 10.0,
        "window": 12.0
      }
    }
  ]
}
```

في الاستخدام العادي، يُحدَّد `graph_lane_palette` أو `graph_lane_hues` لا كلاهما. يعرضهما المثال معًا فقط لتظهر كل الحقول المدعومة في مكان واحد.

يمكن لملف واحد أن يعرّف عدة مظاهر. ويجب أن تكون مفاتيح المظاهر فريدة داخل الملف.

## حقول المظهر المطلوبة

يجب أن يتضمن كل إدخال في `themes`:

| الحقل | النوع | ملاحظات |
| --- | --- | --- |
| `key` | نص | معرّف داخلي ثابت يُستخدم في الإعدادات وعند الحفظ |
| `name` | نص | الاسم الظاهر في الواجهة |
| `appearance` | نص | يجب أن يكون `light` أو `dark` |
| `colors` | كائن | تعريفات ألوان المظهر |
| `radii` | كائن | أنصاف أقطار زوايا أسطح الواجهة |

يدعم جذر الحزمة:

| الحقل | النوع | ملاحظات |
| --- | --- | --- |
| `schema_version` | رقم | مطلوب. يجب أن يكون `2` |
| `name` | نص | مطلوب. اسم الحزمة |
| `author` | نص | اختياري |
| `themes` | مصفوفة | مطلوب. إدخال مظهر واحد أو أكثر |

## تدرّج الرسم البياني

يقبل كل إدخال مظهر رقمًا اختياريًا `graph_fade_opacity` من `0` إلى `1` للتدرّج الملوّن بلون المسار بجانب الرسم البياني للـ commits. عند حذفه تبقى القيمة الافتراضية `0.10`. والقيمة `0` تجعل خلفية الرسم البياني موحّدة اللون؛ وتبقى خطوط الرسم البياني ونقاط الـ commits وألوان المسارات وحدود الـ commits الملوّنة. أي قيمة خارج هذا النطاق تؤدي إلى رفض المظهر، ويعرض Global Settings ← **Appearance** السبب.

لا تنطبق هذه القيمة إلا عندما يكون Global Settings ← **Git log** ← **Show graph gradient** مفعّلًا. وإيقاف هذا الإعداد يزيل التدرّج من كل المظاهر، بما فيها المظاهر الخاصة بمساحات العمل. وهذه القيمة مستقلة عن `colors.shadow`.

## مخطط الألوان

يجمع الإصدار 2 من المخطط الألوان بحسب معناها. ينبغي تعريف كل المجموعات والحقول أدناه: اللون الغائب عن الملف يؤخذ من المظهر المدمج المطابق لقيمة `appearance` (وهو `gitcomet_dark` أو `gitcomet_light`). وهذا يُبقي الملفات الأقدم قابلة للتحميل عند إضافة ألوان جديدة، لكنه يعني أن اللون المحذوف خارج تحكم المظهر المخصص. أما الاسم المكتوب خطأً فيظل خطأً: يُرفض الملف كله بدلًا من تطبيق نصفه.

- `surface`: `canvas`, `chrome`, `panel`, `raised`, `input`
- `foreground`: `primary`, `secondary`, `disabled`, `placeholder`, `emphasis`
- `stroke`: `subtle`, `default`, `control`
- `interaction`: `hover_overlay`, `pressed_overlay`, `hover_background`, `pressed_background`, `selected_background`, `selected_foreground`, `selected_indicator`, `focus_ring`, `focus_background`
- `accent`: `foreground`, `solid`, `on_solid`, `subtle_background`
- `status`: `info` و`success` و`warning` و`danger`؛ ويحوي كل منها `foreground` و`background` و`border`
- `editor`: `background`, `foreground`, `gutter_background`, `line_number`, `cursor`, `selection_background`, `search_match_background`, `search_match_foreground`, `bracket_match_background`, `occurrence_highlight_background`, `indent_guide`
- `diff`: `added` و`removed` و`modified`؛ ويحوي كل منها `foreground` و`background` و`word_background` و`focused_background`
- `tooltip`: `background`, `foreground`
- `scrollbar`: `thumb` و`thumb_hover` و`thumb_pressed` (مقبول للتوافق؛ وأثناء السحب يُستخدم `accent.foreground`)
- `notice`: `background` و`border` و`foreground` و`secondary`، للإشعارات المضمّنة مثل «File changed on disk»
- `interstitial`: `text` و`muted` وألوان الأزرار `primary` و`secondary` (وهي `text` و`background` و`background_hover` و`background_active` و`border` و`border_hover` و`border_active`)، لشاشات التحميل وHome وعدم توفر Git
- `shadow`
- `graph_lane_palette` و`graph_lane_hues` اختياريان

`surface.canvas` هي منطقة المحتوى المركزية. و`surface.chrome` هي النطاق المحيط بها: العنوان والإجراءات وجسم الشريط الجانبي والحالة. يستخدم عنوان الشريط الجانبي لون شريط أدوات الفروق نفسه: `surface.canvas` في المظاهر الداكنة و`surface.raised` في الفاتحة. ينبغي أن تستخدم الحدود الضرورية للحقول والأزرار `stroke.control`؛ أما `stroke.subtle` فللفواصل الزخرفية.

### تنسيق قيم الألوان

تقبل معظم حقول الألوان أحد الشكلين:

- نص RGBA ست عشري مثل `#0d1016ff`
- كائن يحوي `hex` مع `alpha`، مثل `{ "hex": "#5ac1feff", "alpha": 0.60 }`

يُستخدم `graph_lane_palette` لقائمة ألوان صريحة، أو `graph_lane_hues` لقائمة درجات لونية يحوّلها GitComet تلقائيًا إلى ألوان مسارات الرسم البياني.

لألوان بنية الكود ومسارات الرسم البياني وحقول أنصاف الأقطار الاختيارية قيم بديلة خاصة بها: عند حذف `graph_lane_palette` و`graph_lane_hues`، تُولَّد ألوان المسارات بحسب `appearance` بدلًا من نسخها من المظهر المدمج. وكل ألوان الواجهة الأخرى ذات المعنى تؤخذ من المظهر المدمج المطابق لقيمة `appearance`. ومع ذلك يُستحسن كتابتها كلها: لا يستنتج أي مكوّن لون حالة أو محرر أو تحديد أو عنصر تحكم من لون لا علاقة له به، فاللون المحذوف هو لون مدمج داخل المظهر المخصص، لا درجة مشتقة منه.

يلوّن `editor.occurrence_highlight_background` المواضع الأخرى للاسم الذي نُقر عليه. وهو منفصل عن نتائج البحث ومطابقة الأقواس. يمكن للحزم المخصصة الأقدم أن تحذفه وترث اللون المدمج لمظهرها، مثل بقية ألوان الواجهة ذات المعنى.

## مخطط تلوين الصياغة

الكائن `syntax` اختياري. والمفاتيح المدعومة هي:

`comment`, `comment_doc`, `string`, `string_escape`, `string_regex`, `string_special`, `keyword`, `keyword_control`, `preproc`, `number`, `boolean`, `function`, `function_method`, `function_special`, `constructor`, `type`, `type_builtin`, `type_interface`, `namespace`, `variable`, `variable_parameter`, `variable_special`, `variable_builtin`, `property`, `label`, `constant`, `constant_builtin`, `operator`, `punctuation`, `punctuation_bracket`, `punctuation_delimiter`, `punctuation_special`, `punctuation_list_marker`, `tag`, `attribute`, `markup_heading`, `markup_link`, `text_literal`, `diff_plus`, `diff_minus`, `diff_delta`, `lifetime`

يُستخدم `type` في JSON للون الأساسي لأسماء الأنواع.

## مخطط أنصاف الأقطار

الكائن `radii` مطلوب ويجب أن يتضمن:

- `panel`: البطاقات واللوحات
- `pill`: الشارات والعلامات المستديرة
- `row`: صفوف القوائم

ويمكن أن يتضمن أيضًا (تُستخدم القيم الافتراضية المدمجة عند الحذف):

- `control`: الأزرار والحقول وعلامات التبويب (الافتراضي `8.0`)
- `popover`: القوائم واللوحات المنبثقة ومربعات الحوار (الافتراضي `10.0`)
- `window`: إطار النافذة عند استخدام زخرفة من جهة التطبيق (الافتراضي `12.0`)

هذه القيم رقمية وتتحكم في نصف قطر زوايا عناصر الواجهة الرئيسية.

## الانتقال من التنسيق الأقدم

كانت ملفات المظاهر المكتوبة قبل الإصدار 2 من المخطط تستخدم كائن `colors` واحدًا مسطّحًا (`window_bg` و`text_muted` و`diff_add_bg` وما إلى ذلك). لم تعد هذه الملفات تُحمَّل. تغيّر أمران:

1. **أصبح `schema_version` مطلوبًا الآن.** دونه يعرض GitComet الرسالة `missing schema_version; expected 2` ويتخطى الملف. يُجرى هذا التحقق قبل أي شيء آخر، فهو أول خطأ يظهر حتى لو كانت بقية الملف بحاجة إلى تحديث أيضًا.
2. **انتقلت الألوان إلى مجموعات بحسب المعنى.** لم يتغيّر اسم كل لون مسطّح بقدر ما حلّ محله لون أكثر تحديدًا، وأصبح بعضها كائنات.

أقرب المقابلات في الإصدار 2:

| اللون في الإصدار 1 | الموضع في الإصدار 2 |
| --- | --- |
| `window_bg` | `surface.canvas` |
| `surface_bg` | `surface.chrome` و`surface.panel` |
| `surface_bg_elevated` | `surface.raised` |
| `active_section` | `interaction.selected_background` |
| `border` | `stroke.default` |
| `hover` | `interaction.hover_background` |
| `active` | `interaction.pressed_background` |
| `focus_ring` | `interaction.focus_ring` |
| `focus_ring_bg` | `interaction.focus_background` |
| `text` | `foreground.primary` |
| `text_muted` | `foreground.secondary` |
| `input_placeholder` | `foreground.placeholder` |
| `emphasis_text` | `foreground.emphasis` |
| `accent` | `accent.foreground` و`accent.solid` |
| `accent_text` | `accent.on_solid` |
| `danger`, `warning`, `success` | `status.danger` و`status.warning` و`status.success`؛ وأصبح كل منها كائنًا يحوي `foreground` و`background` و`border` |
| `diff_add_bg`, `diff_add_text` | `diff.added.background`, `diff.added.foreground` |
| `diff_remove_bg`, `diff_remove_text` | `diff.removed.background`, `diff.removed.foreground` |
| `tooltip_bg`, `tooltip_text` | `tooltip.background`, `tooltip.foreground` |
| `scrollbar_thumb` | `scrollbar.thumb` |
| `scrollbar_thumb_hover` | `scrollbar.thumb_hover` |
| `scrollbar_thumb_active` | `scrollbar.thumb_pressed` |

المجموعات والألوان التي لا مقابل لها إطلاقًا في الإصدار 1 (`editor` و`diff.modified` و`status.info` و`stroke.subtle` و`stroke.control` و`interaction.hover_overlay` و`interaction.pressed_overlay` و`interaction.selected_foreground` و`interaction.selected_indicator` و`accent.subtle_background` و`shadow`) يجب اختيارها، ولا يمكن تحويلها. وحتى يحدث ذلك، تؤخذ من المظهر المدمج المطابق لقيمة `appearance`.

## الاستبدال والتحقق من الصحة

- تبقى مظاهر النظام المدمجة مضمّنة في الملف التنفيذي لـ GitComet ولا تُحمَّل من مجلد المظاهر المخصصة.
- يحمّل GitComet ملفات `.json` المخصصة من مجلد المظاهر، لكنه يتجاهل الملفات التي يطابق اسمها الأساسي ملف مظهر نظام مدمج، مثل `gitcomet.json` أو `github.json` أو `nord.json` أو `catppuccin.json`. ولتحميل ملف مخصص متعارض تلزم إعادة تسميته.
- يمكن للمظاهر المخصصة إضافة مفاتيح مظاهر جديدة، لكن لا يمكنها استبدال مفاتيح مظاهر النظام المدمجة. ويُتجاهل أي إدخال مظهر يعيد استخدام مفتاح مدمج أثناء التشغيل.
- يُتجاهل الملف الذي تتعذّر قراءته أو تحليله ويُبلَّغ عنه مع مساره والسبب. يسرد Global Settings ← **Appearance** هذه المشكلات، بما فيها أسماء الملفات المحجوزة ومفاتيح المظاهر التي تتعارض مع المظاهر المدمجة.
- يتحقق GitComet من بنية المظاهر المخصصة وأنواعها، لكنه لا يقيس ألوانها ولا يحذّر منها ولا يرفضها ولا يغيّرها بناءً على التباين.
- لا يوفّر GitComet حاليًا ملف JSON Schema منفصلًا قابلًا للقراءة آليًا؛ والمرجع هو [تنفيذ المظاهر](https://github.com/Auto-Explore/GitComet/blob/main/crates/gitcomet-ui-kit/src/theme.rs).
