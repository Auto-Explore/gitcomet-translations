---
title: "GitComet Pro इंस्टॉल करना"
navTitle: "GitComet Pro इंस्टॉल करना"
description: "अपने खाते से Linux, macOS या Windows के लिए GitComet Pro डाउनलोड करें, उसे मुफ़्त संस्करण के साथ-साथ इंस्टॉल करें और नया बनाए रखें।"
section: pro-get-started
sectionTitle: "शुरुआत करें"
sectionOrder: 102
order: 2
reviewedVersion: "1.0.0"
origin: ai
---

GitComet Pro आपके खाते से डाउनलोड होता है, सार्वजनिक डाउनलोड पेज से नहीं।

## डाउनलोड करना

1. [pro.gitcomet.dev](https://pro.gitcomet.dev/) पर sign in करें और **Downloads** खोलें।
2. अपने कंप्यूटर के लिए सही build चुनें और **Download** चुनें।
3. हर build के साथ उसका SHA-256 checksum दिया है। जाँचना चाहें, तो उसे डाउनलोड की हुई फ़ाइल से मिलाएँ।

| प्लेटफ़ॉर्म | Package |
| --- | --- |
| Linux x86-64 और ARM64 | `.deb`, `.rpm` या `.tar.gz` |
| macOS, Apple silicon और Intel | `.dmg`, साइन और नोटराइज़ किया हुआ |
| Windows x86-64 और ARM64 | `.msi`, साइन किया हुआ |

मुफ़्त संस्करण की तरह GitComet Pro को भी Git 2.53 या उससे नया संस्करण चाहिए। [इंस्टॉलेशन](/installation/) में बताया गया है कि Git का संस्करण कैसे देखें और GitComet के इस्तेमाल के लिए Git executable कैसे चुनें।

## मुफ़्त संस्करण के साथ-साथ इंस्टॉल करना

GitComet Pro अपने अलग ऐप `gitcomet-pro` के रूप में इंस्टॉल होता है और हर platform पर अपनी फ़ाइलें अपने `gitcomet-pro` folder में रखता है। पहली बार शुरू होने पर यह मुफ़्त संस्करण का session, थीम और repository सूची कॉपी करने का विकल्प देता है। यह उन्हें सिर्फ़ कॉपी करता है, कभी हटाता नहीं, इसलिए मुफ़्त संस्करण वैसा ही रहता है और Pro को uninstall करने से उस पर असर नहीं पड़ता।

## अपडेट

डिवाइस sign in हो, तो Pro दिन में एक बार नया संस्करण देखता है। Global Settings → **Account** में इंस्टॉल किया हुआ संस्करण और पिछली जाँच का समय दिखता है; तुरंत देखने के लिए **Check now** चुनें।

नया संस्करण उपलब्ध होने पर **Download** चुनें। Package को उसके प्रकाशित SHA-256 से मिलाकर जाँचा जाता है। हर तरह के package का अपडेट कैसे पूरा होता है, इसके लिए [अपडेट](/gitcomet-pro/getting-started/#updates) देखें।

## अगला कदम

[इस डिवाइस पर सक्रिय करना](/pro/get-started/activate/)।
