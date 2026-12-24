---
title: "macOS"
description: "macOS 13 या उससे नए पर Homebrew या Apple Silicon और Intel के disk image से GitComet इंस्टॉल करें। Git का सेटअप जाँचें और खुलने की आम समस्याएँ सुलझाएँ।"
section: Installation
sectionTitle: "इंस्टॉलेशन"
sectionOrder: 2
order: 2
origin: ai
---

## Homebrew

GitComet, Apple Silicon और Intel Mac पर macOS 13 Ventura या उससे नए संस्करण पर चलता है।

[Homebrew cask](https://formulae.brew.sh/cask/gitcomet) से डेस्कटॉप ऐप और `gitcomet` command इंस्टॉल करें:

```bash
brew install --cask gitcomet
```

इस cask में वह command शामिल है जिसे `gitcomet setup`, `difftool` और `mergetool` इस्तेमाल करते हैं; अलग CLI पैकेज नहीं चाहिए।

## Disk image (.dmg)

अगर आप Homebrew इस्तेमाल नहीं करना चाहते, तो macOS disk image से GitComet ख़ुद इंस्टॉल कर सकते हैं:

1. [GitComet की रिलीज़](https://github.com/Auto-Explore/GitComet/releases) से `arm64` (Apple Silicon) या `x86_64` (Intel) की `.dmg` फ़ाइल डाउनलोड करें।
2. Disk image खोलें।
3. GitComet को Applications फ़ोल्डर में खींचें।
4. Applications से GitComet खोलें।

ऐप को Applications में खींचने से कोई shell command इंस्टॉल नहीं होता। आप ऐप के अंदर के executable को सीधे चला सकते हैं:

```bash
/Applications/GitComet.app/Contents/MacOS/gitcomet --help
```

ऐप को अपने [Git diff और merge टूल](/diff-and-merge-tools/) की तरह register करने के लिए इसी path के साथ `setup` चलाएँ।

## macOS की समस्याएँ

macOS के मौजूदा सार्वजनिक डाउनलोड नोटराइज़ किए हुए disk images हैं। अगर macOS बताए कि ऐप ख़राब है या खोला नहीं जा सकता, तो अपने प्रोसेसर की सबसे नई रिलीज़ फिर से डाउनलोड करें और पुराने ऐप को बदल दें। समस्या बनी रहे तो रिपोर्ट में रिलीज़ की फ़ाइल का नाम और macOS का सटीक संदेश लिखें।

अगर GitComet को Git नहीं मिलता, तो Global Settings → **Executables** खोलकर मिला हुआ संस्करण और path जाँचें। Git 2.53 या उससे नया executable चुनें; आपके मौजूदा development टूल के साथ आया Git पुराना हो सकता है।

Finder, Dock या `open` से GitComet शुरू करने पर macOS उसे बहुत छोटा `PATH` देता है। तब GitComet वे directories जोड़ता है जो आम तौर पर terminal में होती हैं: Homebrew (`/opt/homebrew/bin`, `/usr/local/bin`), MacPorts (`/opt/local/bin`) और `/etc/paths` व `/etc/paths.d` की entries। इससे Git को `git-lfs`, credential managers और `gpg` जैसे सहायक प्रोग्राम मिल जाते हैं। जो directories सिर्फ़ आपकी shell profile जोड़ती है, जैसे `~/.cargo/bin` या किसी version manager की directory, उनके टूल फिर भी नहीं मिलते। ऐसे प्रोग्राम का पूरा path अपनी Git configuration में लिखें, या terminal से `gitcomet` चलाकर GitComet शुरू करें।

## जाँच

```bash
git --version
gitcomet --help
```

Disk image से इंस्टॉल किया है तो ऊपर दिया गया executable का path इस्तेमाल करें। जाँच पूरी करने के लिए Applications से GitComet खोलें और एक repository खोलें।
