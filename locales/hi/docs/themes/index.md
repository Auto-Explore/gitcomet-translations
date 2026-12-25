---
title: "थीम"
description: "GitComet की थीम चुनें और जानें कि थीम फ़ाइलें कहाँ रखी जाती हैं।"
section: Themes
sectionTitle: "थीम"
sectionOrder: 6
order: 1
origin: ai
---

GitComet में बिल्ट-इन थीम और users की अपनी बनाई हुई थीम, दोनों चलती हैं।

बिल्ट-इन थीम GitComet के binary में ही शामिल हैं। अपनी थीम JSON bundle फ़ाइलें होती हैं, जिन्हें आप अपनी user themes directory में रखते हैं।

## थीम चुनना

1. macOS पर `Cmd+,` या Windows और Linux पर `Ctrl+,` से Global Settings window खोलें।
2. **Appearance** खोलें और कोई थीम चुनें।
3. Window के मौजूदा light या dark रूप के साथ चलने के लिए `Automatic` चुनें, या किसी थीम को नाम से चुनें, ताकि रूप कुछ भी हो, वही थीम बनी रहे।

थीम चुनते ही बदलाव लागू हो जाता है।

किसी वर्कस्पेस को अपनी अलग थीम देने के लिए Global Settings → **Workspaces** खोलें, वर्कस्पेस चुनें और उसकी अलग थीम चुनें। बाक़ी वर्कस्पेस अपना चुनाव या global थीम इस्तेमाल करते रहते हैं।

## मौजूदा बिल्ट-इन थीम

| परिवार | Dark | Light |
| --- | --- | --- |
| GitComet | GitComet Dark, Amber Dark | GitComet Light, Sunset Veil |
| Grove | Grove Dark | Grove Light |
| Ocean | Ocean Dark | Ocean Light |
| Ember | Ember Dark | Ember Light |
| Iris | Iris Dark | Iris Light |
| Rose | Rose Dark | Rose Light |
| Tokyo Night | Tokyo Night, Tokyo Night Storm | Tokyo Night Light |
| GitHub | GitHub Dark | GitHub Light |
| One Dark Pro | One Dark Pro | — |
| Solarized | Solarized Dark | Solarized Light |
| Gruvbox | Gruvbox Dark | Gruvbox Light |
| Nord | Nord | — |
| Monokai | Monokai | — |
| Catppuccin | Catppuccin Frappé, Catppuccin Mocha | Catppuccin Latte |
| Night Owl | Night Owl | Night Owl Light |
| Eldritch | Eldritch Cthulhu, Eldritch Abyss | Eldritch Dusk |

**Automatic** सिस्टम के रूप के हिसाब से GitComet Light और GitComet Dark के बीच बदलता है।

ये थीम ऐप के [theme assets](https://github.com/Auto-Explore/GitComet/tree/main/crates/gitcomet-ui-kit/assets/themes) में तय की गई हैं और binary में compile की गई हैं।

## Git log graph का gradient

Global Settings → **Git log** → **Show graph gradient** commit graph के बगल में lane के रंग वाले हल्के gradient को चालू या बंद करता है। यह डिफ़ॉल्ट रूप से चालू रहता है, और बंद करने पर भी graph की लाइनें, lanes के रंग और commits के रंगीन किनारे बने रहते हैं। Gradient हर window की थीम के हिसाब से चलता है; थीम बनाने वाले इसे [`graph_fade_opacity`](/themes/custom-themes/#graph-gradient) से बदल या बंद कर सकते हैं।

## Fonts, density और zoom

Global Settings → **Appearance** में **Compact**, **Comfortable** या **Spacious** density चुनी जा सकती है, और interface के text, एडिटर के text और Markdown के आकार अलग-अलग तय किए जा सकते हैं। Density से बीच की जगह बदलती है, font का आकार नहीं।

Zoom के लिए macOS पर `Cmd++`, `Cmd+-` और `Cmd+0`, या Windows/Linux पर `Ctrl++`, `Ctrl+-` और `Ctrl+0` इस्तेमाल करें। Zoom मौजूदा window पर लागू होता है। Global Settings → **Appearance** → **Interface** → **Default UI scale** नई windows का शुरुआती scale और Reset Zoom की value तय करता है।

## थीम फ़ाइलें कहाँ रहती हैं

अपनी थीम की `.json` फ़ाइलें अपनी user themes directory में रखें। इसे सीधे खोलने के लिए Global Settings → **Appearance** में **Open custom theme folder** है।

| प्लेटफ़ॉर्म | Themes directory |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet/themes` या `~/.local/share/gitcomet/themes` |
| macOS | `~/Library/Application Support/gitcomet/themes` |
| Windows | `%LOCALAPPDATA%\gitcomet\themes` या `%APPDATA%\gitcomet\themes` |

बिल्ट-इन थीम binary के अंदर रहती हैं और यहाँ नहीं लिखी जातीं, इसलिए इस directory में सिर्फ़ आपकी जोड़ी हुई थीम होती हैं। GitComet उन फ़ाइलों को भी अनदेखा करता है जिनका नाम किसी बिल्ट-इन थीम से मिलता है, जैसे `gitcomet.json`, `github.json`, `nord.json`, `catppuccin.json` या `eldritch.json`। अपनी थीम की keys भी बिल्ट-इन keys से अलग होनी चाहिए। Global Settings → **Appearance** छोड़ी गई फ़ाइलों और थीम की सूची वजह के साथ दिखाता है।

JSON format और fields की सूची के लिए [अपनी थीम](/themes/custom-themes/) देखें। थीम फ़ाइलों में `"schema_version": 2` लिखा होना चाहिए; जिस फ़ाइल में यह न हो, वह छोड़ दी जाती है।
