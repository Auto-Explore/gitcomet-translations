---
title: "अपनी थीम"
description: "GitComet में अपनी थीम का JSON format, उपलब्ध fields और फ़ाइलों की जगह जानें। रंग योजनाएँ बनाएँ, theme bundles लोड करें और schema version 2 पर जाएँ।"
section: Themes
sectionTitle: "थीम"
sectionOrder: 6
order: 5
origin: ai
---

GitComet आपकी user themes directory की JSON bundle फ़ाइलों से अपनी बनाई हुई थीम लोड करता है।

थीम फ़ाइलें **schema version 2** इस्तेमाल करती हैं। जिस फ़ाइल में `schema_version` न हो, वह सीधे अस्वीकार कर दी जाती है; अगर आपकी थीम इस schema के आने से पहले की है, तो [पुराने format से बदलना](#migrating-from-the-older-format) देखें।

## थीम फ़ाइल की जगह

GitComet शुरू होते ही user themes directory बनाता है और `.json` फ़ाइलें सिर्फ़ उसी जगह से लोड करता है:

| प्लेटफ़ॉर्म | Themes directory |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet/themes` या `~/.local/share/gitcomet/themes` |
| macOS | `~/Library/Application Support/gitcomet/themes` |
| Windows | `%LOCALAPPDATA%\gitcomet\themes` या `%APPDATA%\gitcomet\themes` |

बिल्ट-इन थीम GitComet के binary में शामिल हैं और इस directory में नहीं लिखी जातीं, इसलिए यह पूरी तरह आपकी है।

ऐप से इसे ढूँढने के लिए Global Settings → **Appearance** में **Open custom theme folder** इस्तेमाल करें।

## JSON schema

सूचना: GitComet का UI अब भी सक्रिय रूप से बन रहा है, इसलिए थीम का JSON format बदल सकता है।

हर थीम फ़ाइल एक bundle है, जिसमें bundle का नाम और एक या ज़्यादा थीम होती हैं। नीचे के उदाहरण में अभी उपलब्ध सभी fields हैं। इस उदाहरण को सीधे `.json` फ़ाइल के रूप में सहेजा जा सकता है; वैकल्पिक fields नीचे समझाए गए हैं।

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

आम तौर पर `graph_lane_palette` या `graph_lane_hues` में से कोई एक दें। उदाहरण में दोनों सिर्फ़ इसलिए हैं कि सभी उपलब्ध fields एक ही जगह दिखें।

एक फ़ाइल में कई थीम हो सकती हैं। फ़ाइल के अंदर हर थीम की key अलग होनी चाहिए।

## थीम के ज़रूरी fields

`themes` की हर प्रविष्टि में ये होने चाहिए:

| Field | Type | विवरण |
| --- | --- | --- |
| `key` | string | Settings और सहेजने में इस्तेमाल होने वाली स्थिर अंदरूनी पहचान |
| `name` | string | UI में दिखने वाला नाम |
| `appearance` | string | `light` या `dark` होना चाहिए |
| `colors` | object | थीम के रंग |
| `radii` | object | UI की सतहों के कोनों की radius |

Bundle के root में ये fields चलते हैं:

| Field | Type | विवरण |
| --- | --- | --- |
| `schema_version` | number | ज़रूरी। `2` होना चाहिए |
| `name` | string | ज़रूरी। Bundle का नाम |
| `author` | string | वैकल्पिक |
| `themes` | array | ज़रूरी। एक या ज़्यादा थीम प्रविष्टियाँ |

## Graph का gradient

हर थीम प्रविष्टि में commit graph के बगल के lane रंग वाले gradient के लिए `0` से `1` तक का वैकल्पिक number `graph_fade_opacity` दिया जा सकता है। न देने पर डिफ़ॉल्ट `0.10` रहता है। Graph के पीछे एक ही रंग रखने के लिए इसे `0` करें; graph की लाइनें, commits के बिंदु, lanes के रंग और commits के रंगीन किनारे बने रहते हैं। इस दायरे से बाहर की value होने पर थीम अस्वीकार कर दी जाती है, और Global Settings → **Appearance** में वजह दिखती है।

यह opacity तभी लागू होती है जब Global Settings → **Git log** → **Show graph gradient** चालू हो। यह setting बंद करने पर हर थीम से gradient हट जाता है, वर्कस्पेस की अलग थीम से भी। इस value का `colors.shadow` से कोई संबंध नहीं है।

## Colors schema

Schema version 2 रंगों को उनके मतलब के हिसाब से समूहों में रखता है। नीचे के सभी समूह और fields भरें: जो token आपकी फ़ाइल में न हो, वह आपके `appearance` से मेल खाने वाली बिल्ट-इन थीम (`gitcomet_dark` या `gitcomet_light`) से लिया जाता है। इससे नए tokens जुड़ने पर भी पुरानी फ़ाइलें लोड होती रहती हैं, पर छोड़ा गया token आपके नियंत्रण में नहीं रहता। ग़लत लिखा हुआ token अब भी error है: फ़ाइल आधी-अधूरी लागू होने के बजाय अस्वीकार कर दी जाती है।

- `surface`: `canvas`, `chrome`, `panel`, `raised`, `input`
- `foreground`: `primary`, `secondary`, `disabled`, `placeholder`, `emphasis`
- `stroke`: `subtle`, `default`, `control`
- `interaction`: `hover_overlay`, `pressed_overlay`, `hover_background`, `pressed_background`, `selected_background`, `selected_foreground`, `selected_indicator`, `focus_ring`, `focus_background`
- `accent`: `foreground`, `solid`, `on_solid`, `subtle_background`
- `status`: `info`, `success`, `warning`, `danger`; हर एक में `foreground`, `background` और `border` होते हैं
- `editor`: `background`, `foreground`, `gutter_background`, `line_number`, `cursor`, `selection_background`, `search_match_background`, `search_match_foreground`, `bracket_match_background`, `occurrence_highlight_background`, `indent_guide`
- `diff`: `added`, `removed`, `modified`; हर एक में `foreground`, `background`, `word_background` और `focused_background` होते हैं
- `tooltip`: `background`, `foreground`
- `scrollbar`: `thumb`, `thumb_hover`, `thumb_pressed` (compatibility के लिए स्वीकार किया जाता है; खींचते समय `accent.foreground` इस्तेमाल होता है)
- `notice`: `background`, `border`, `foreground`, `secondary`: "File changed on disk" जैसी inline सूचनाओं के लिए
- `interstitial`: `text`, `muted`, और `primary` तथा `secondary` बटनों के रंग (`text`, `background`, `background_hover`, `background_active`, `border`, `border_hover`, `border_active`): loading, Home और Git उपलब्ध न होने की स्क्रीन के लिए
- `shadow`
- `graph_lane_palette` और `graph_lane_hues` वैकल्पिक हैं

`surface.canvas` बीच का सामग्री वाला हिस्सा है। `surface.chrome` उसके चारों ओर का हिस्सा है: title, action bar, sidebar और status। Sidebar के शीर्षक का रंग वही है जो diff toolbar का: dark थीम में `surface.canvas` और light थीम में `surface.raised`। Input और बटनों की ज़रूरी रेखाओं के लिए `stroke.control` इस्तेमाल करें; `stroke.subtle` सजावटी विभाजक रेखाओं के लिए है।

### रंग की value का format

रंग के ज़्यादातर fields इनमें से कोई एक स्वीकार करते हैं:

- hex RGBA string, जैसे `#0d1016ff`
- `hex` और `alpha` वाला object, जैसे `{ "hex": "#5ac1feff", "alpha": 0.60 }`

रंगों की सूची ख़ुद देने के लिए `graph_lane_palette` इस्तेमाल करें, या hue values की सूची देने के लिए `graph_lane_hues`, जिसे GitComet अपने आप graph lanes के रंगों में बदल देता है।

Syntax के रंगों, graph lanes और radius के वैकल्पिक fields के अपने fallback हैं: `graph_lane_palette` और `graph_lane_hues` न देने पर lanes के रंग बिल्ट-इन थीम से कॉपी होने के बजाय आपके `appearance` के हिसाब से बनाए जाते हैं। UI के बाक़ी सभी रंग आपके `appearance` की बिल्ट-इन थीम से लिए जाते हैं। फिर भी इन सभी को लिखें: कोई component status, एडिटर, selection या control का रंग किसी असंबंधित token से नहीं निकालता, इसलिए छोड़ा गया रंग आपकी थीम का कोई शेड नहीं, बल्कि आपकी थीम में बैठा बिल्ट-इन रंग होता है।

`editor.occurrence_highlight_background` क्लिक किए हुए नाम की बाक़ी जगहों को रंग देता है। यह खोज के नतीजों और bracket matching से अलग है। पुराने bundles में यह न हो, तो UI के बाक़ी रंगों की तरह उनके appearance का बिल्ट-इन रंग लिया जाता है।

## Syntax schema

`syntax` object वैकल्पिक है। इसमें ये keys चलती हैं:

`comment`, `comment_doc`, `string`, `string_escape`, `string_regex`, `string_special`, `keyword`, `keyword_control`, `preproc`, `number`, `boolean`, `function`, `function_method`, `function_special`, `constructor`, `type`, `type_builtin`, `type_interface`, `namespace`, `variable`, `variable_parameter`, `variable_special`, `variable_builtin`, `property`, `label`, `constant`, `constant_builtin`, `operator`, `punctuation`, `punctuation_bracket`, `punctuation_delimiter`, `punctuation_special`, `punctuation_list_marker`, `tag`, `attribute`, `markup_heading`, `markup_link`, `text_literal`, `diff_plus`, `diff_minus`, `diff_delta`, `lifetime`

Type के नामों के मुख्य रंग के लिए JSON में `type` इस्तेमाल करें।

## Radii schema

`radii` object ज़रूरी है और इसमें ये होने चाहिए:

- `panel`: cards और पैनल
- `pill`: गोल बैज और चिह्न
- `row`: सूची की पंक्तियाँ

इसमें ये भी हो सकते हैं (न देने पर बिल्ट-इन डिफ़ॉल्ट इस्तेमाल होते हैं):

- `control`: बटन, input और टैब (डिफ़ॉल्ट `8.0`)
- `popover`: मेन्यू, popover और डायलॉग (डिफ़ॉल्ट `10.0`)
- `window`: client-side decorations वाली window का किनारा (डिफ़ॉल्ट `12.0`)

ये values numbers हैं और UI के मुख्य हिस्सों के कोनों की radius तय करती हैं।

## पुराने format से बदलना

Schema version 2 से पहले की थीम फ़ाइलों में एक ही सपाट `colors` object होता था (`window_bg`, `text_muted`, `diff_add_bg` वग़ैरह)। वे फ़ाइलें अब लोड नहीं होतीं। दो चीज़ें बदली हैं:

1. **`schema_version` अब ज़रूरी है।** इसके बिना GitComet `missing schema_version; expected 2` दिखाता है और फ़ाइल को छोड़ देता है। यह जाँच सबसे पहले होती है, इसलिए फ़ाइल का बाक़ी हिस्सा भी बदलना हो, तब भी सबसे पहले यही error दिखेगा।
2. **रंग अब मतलब के हिसाब से समूहों में हैं।** पुराने सपाट token का सिर्फ़ नाम नहीं बदला, बल्कि उसकी जगह ज़्यादा सटीक token आया है, और कई अब objects हैं।

Version 2 में सबसे नज़दीकी बराबर:

| Version 1 का token | Version 2 में जगह |
| --- | --- |
| `window_bg` | `surface.canvas` |
| `surface_bg` | `surface.chrome` और `surface.panel` |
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
| `accent` | `accent.foreground` और `accent.solid` |
| `accent_text` | `accent.on_solid` |
| `danger`, `warning`, `success` | `status.danger`, `status.warning`, `status.success`: अब हर एक `foreground`, `background` और `border` वाला object है |
| `diff_add_bg`, `diff_add_text` | `diff.added.background`, `diff.added.foreground` |
| `diff_remove_bg`, `diff_remove_text` | `diff.removed.background`, `diff.removed.foreground` |
| `tooltip_bg`, `tooltip_text` | `tooltip.background`, `tooltip.foreground` |
| `scrollbar_thumb` | `scrollbar.thumb` |
| `scrollbar_thumb_hover` | `scrollbar.thumb_hover` |
| `scrollbar_thumb_active` | `scrollbar.thumb_pressed` |

जिन समूहों और tokens का version 1 में कोई बराबर ही नहीं है (`editor`, `diff.modified`, `status.info`, `stroke.subtle`, `stroke.control`, `interaction.hover_overlay`, `interaction.pressed_overlay`, `interaction.selected_foreground`, `interaction.selected_indicator`, `accent.subtle_background` और `shadow`), उन्हें बदला नहीं जा सकता, ख़ुद चुनना होता है। जब तक आप न चुनें, वे आपके `appearance` की बिल्ट-इन थीम से आते हैं।

## Override और जाँच

- बिल्ट-इन system थीम हमेशा GitComet के binary में ही रहती हैं और custom themes directory से लोड नहीं होतीं।
- GitComet themes directory से आपकी `.json` फ़ाइलें लोड करता है, पर उन फ़ाइलों को अनदेखा करता है जिनका मूल नाम किसी बिल्ट-इन system थीम फ़ाइल से मिलता है, जैसे `gitcomet.json`, `github.json`, `nord.json` या `catppuccin.json`। ऐसी फ़ाइल लोड करने के लिए उसका नाम बदलें।
- अपनी थीम नई theme keys जोड़ सकती हैं, पर बिल्ट-इन system थीम की keys को override नहीं कर सकतीं। चलते समय जो थीम प्रविष्टि किसी बिल्ट-इन key को दोबारा इस्तेमाल करती है, उसे अनदेखा किया जाता है।
- जो फ़ाइल पढ़ी या parse न की जा सके, उसे अनदेखा किया जाता है और उसका path तथा वजह बताई जाती है। Global Settings → **Appearance** इन समस्याओं की सूची दिखाता है, जिनमें आरक्षित फ़ाइल नाम और बिल्ट-इन थीम से टकराने वाली theme keys भी शामिल हैं।
- GitComet अपनी थीम की संरचना और types जाँचता है, पर contrast के आधार पर उनके रंगों को न मापता है, न चेतावनी देता है, न अस्वीकार करता है और न बदलता है।
- GitComet अभी कोई अलग machine-readable JSON Schema फ़ाइल नहीं देता; सही जानकारी का स्रोत [theme implementation](https://github.com/Auto-Explore/GitComet/blob/main/crates/gitcomet-ui-kit/src/theme.rs) है।
