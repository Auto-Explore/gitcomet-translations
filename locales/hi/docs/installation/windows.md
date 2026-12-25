---
title: "Windows"
description: "Windows पर Microsoft Store, signed MSI installer या x86-64 और ARM64 के portable ZIP से GitComet इंस्टॉल करें। Git की ज़रूरतें और सेटअप जाँचें।"
section: Installation
sectionTitle: "इंस्टॉलेशन"
sectionOrder: 2
order: 3
origin: ai
---

अपने PC के लिए x86-64 या ARM64 build चुनें। Git 2.53 या उससे नया भी इंस्टॉल करें; GitComet repository के कामों के लिए लोकल Git executable इस्तेमाल करता है।

## Microsoft Store

{% include "store-badge.njk" %}

## MSI installer

Signed MSI installer, Windows पर GitComet इंस्टॉल करने का आम तरीक़ा है:

1. [GitComet की रिलीज़](https://github.com/Auto-Explore/GitComet/releases) से अपने प्रोसेसर का `.msi` installer डाउनलोड करें।
2. Installer चलाएँ।
3. Setup wizard के चरण पूरे करें।
4. Start मेन्यू या डेस्कटॉप शॉर्टकट से GitComet खोलें।

## Portable ZIP

अगर आप installer नहीं चलाना चाहते, तो portable `.zip` भी है:

1. [GitComet की रिलीज़](https://github.com/Auto-Explore/GitComet/releases) से portable `.zip` फ़ाइल डाउनलोड करें।
2. Archive को अपनी पसंद के फ़ोल्डर में खोलें।
3. निकाला गया फ़ोल्डर खोलें।
4. उस फ़ोल्डर के executable से GitComet चलाएँ।

## Graphics renderer

GitComet की renderer setting **Automatic**, समर्थन होने पर DirectX 12 आज़माती है। पहचान या शुरुआत विफल हो तो ऐप DirectX 11 से खुलता है और यह compatibility पसंद आगे के लिए सहेज लेता है। GitComet चलते समय DirectX 12 विफल हो जाए, तो window बिना restart के DirectX 11 पर चली जाती है और GitComet वही पसंद सहेज लेता है।

Graphics driver अपडेट करने के बाद Global Settings → **General** → **Graphics** → **Graphics renderer** खोलें और DirectX 12 फिर से आज़माने के लिए **Automatic** चुनें। Renderer बदलने पर restart ज़रूरी है; ऐप **Restart now** या **Later** का विकल्प देता है। सिर्फ़ driver या ऐप अपडेट करने से सहेजी हुई DirectX 11 की पसंद नहीं बदलती।

## जाँच

इंस्टॉल करने के बाद जाँच लें कि GitComet ठीक से खुलता है और लोकल repository खोल पाता है।

`Ctrl+,` से Global Settings खोलें, फिर **Executables** चुनकर मिला हुआ Git संस्करण और path जाँचें। **System PATH** से आपका Git न मिले तो **Custom executable** इस्तेमाल करें।

Command line के diff और merge के लिए इंस्टॉल की गई या निकाली गई ऐप directory से `gitcomet.exe setup` चलाएँ, या executable का पूरा path दें। [Diff और merge टूल](/diff-and-merge-tools/) देखें।
