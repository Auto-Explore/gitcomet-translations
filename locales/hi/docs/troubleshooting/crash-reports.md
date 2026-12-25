---
title: "Crash reports"
description: "Crash logs ढूँढें और जाँच के लिए ज़रूरी जानकारी के साथ crash की रिपोर्ट करें।"
section: Troubleshooting
sectionTitle: "समस्याएँ सुलझाना"
sectionOrder: 7
order: 2
origin: ai
---

## Crash logs

GitComet, Rust के panics, runtime errors और अचानक ख़त्म हुए sessions की recovery जानकारी दर्ज करता है। Logs यहाँ रखे जाते हैं:

- Linux: `$XDG_STATE_HOME/gitcomet/crashes/` (विकल्प: `~/.local/state/gitcomet/crashes/`)
- macOS: `~/Library/Logs/gitcomet/crashes/`
- Windows: `%LOCALAPPDATA%\gitcomet\crashes\` (विकल्प: `%APPDATA%\gitcomet\crashes\`)

| फ़ाइल | इसमें क्या है |
| --- | --- |
| `panic-*.log` | Rust panic का विवरण और backtrace। Difftastic के अंदर हुआ panic कोई log नहीं लिखता; वह फ़ाइल लाइन वाले diff से दिखाई जाती है। |
| `session-in-progress-<pid>.log` | हर process का अपना session marker। Native abort, बंद किए गए process या UI के अचानक बंद होने के बाद यह बचा रह सकता है। |
| `last-runtime-error-<pid>.log` | सबसे हाल का दर्ज runtime error, उसकी call site और उपलब्ध message के साथ। |
| `pending-startup-report.log` | Recover की गई crash जानकारी, जो अगली बार शुरू होने पर सूचना दिखाने के लिए रखी जाती है। |

Session marker किसी ऐसे GitComet का भी हो सकता है जो अभी चल रहा है। Recovery इन्हें crash मानने के बजाय अनदेखा करती है।

अधूरा session अपने आप में कोई stack या वजह दर्ज नहीं करता। Linux पर रिपोर्ट X11 या Wayland event loop से मिला error बता सकती है। Rust panic से उसी जगह का stack मिल सकता है जहाँ panic हुआ।

## Crash की रिपोर्ट करना

1. GitComet को फिर से शुरू करें। अगली बार UI खुलने पर recover की गई रिपोर्ट दिखती है। Terminal से शुरू किया हो, तो GitComet वहाँ पहले से भरे हुए issue का URL और log का path भी दिखाता है; Linux और macOS पर `gitcomet --foreground` इस्तेमाल करें, ताकि Terminal जुड़ा रहे और पूरे session का output दिखे।
2. रिपोर्ट खोलें और पहले से भरा हुआ [GitHub issue](https://github.com/Auto-Explore/GitComet/issues) देखें। उसमें ऐप का संस्करण, platform, उपलब्ध जानकारी और दर्ज backtrace होता है। GitComet Pro इसके बजाय अपना [सहायता फ़ॉर्म](/gitcomet-pro/privacy-and-support/) खोलता है।
3. Crash तक ले जाने वाले कदम और उस समय आप जो कर रहे थे, वह लिखें। इंस्टॉल करने का तरीक़ा और repository की ज़रूरी बातें भी लिखें, जैसे बड़ा diff या चलता हुआ merge।
4. Issue भेजने से पहले देख लें कि उसमें कोई path या दूसरी संवेदनशील जानकारी तो नहीं है, और ज़रूरत हो तो सही log जोड़ें।

मुफ़्त संस्करण में GitHub issue खोलने के बाद भी सूचना तब तक रहती है, जब तक आप उसे बंद न करें। Pro में रिपोर्ट सफलतापूर्वक भेजने पर देखी गई घटना निपटाई हुई मानी जाती है। इसके बाद ऐप फिर शुरू न हो पाए, तो बाक़ी रिपोर्ट सहेजी रहती है।

अगर ऐप सूचना दिखाने जितनी देर भी खुला न रहे, तो log directory सीधे खोलें और उसी जानकारी के साथ issue ख़ुद बनाएँ।
