---
title: "Submodules"
description: "जानिए कि Git submodules क्या हैं, प्रोजेक्ट उनका इस्तेमाल क्यों करते हैं और GitComet किसी submodule के checkout को उसकी parent repository के साथ कैसे मेल में रखता है।"
section: Getting Started
sectionTitle: "शुरुआत करें"
reviewedVersion: "0.4.0"
sectionOrder: 3
order: 20
origin: ai
---

Submodule (सबमॉड्यूल) एक अलग Git [repository](../repository/) है, जिसे parent repository के अंदर एक निश्चित revision पर track किया जाता है।

दूसरे शब्दों में, एक repository दूसरी repository को nested dependency के रूप में शामिल कर सकती है, और दोनों के इतिहास एक repository में नहीं मिलते।

## प्रोजेक्ट submodules का इस्तेमाल क्यों करते हैं

प्रोजेक्ट submodules का इस्तेमाल तब करते हैं जब वे किसी दूसरी repository को शामिल करना चाहते हैं और उसे एक स्वतंत्र Git प्रोजेक्ट भी बनाए रखना चाहते हैं।

यह तब उपयोगी हो सकता है जब:

- कोई प्रोजेक्ट किसी ऐसी दूसरी repository पर निर्भर हो जिसका रखरखाव अलग से होता है।
- कोई साझा component कई repositories में दोबारा इस्तेमाल होता हो।
- Parent प्रोजेक्ट ठीक-ठीक तय करना चाहता हो कि nested repository का कौन सा revision इस्तेमाल हो।

Submodules repositories को जोड़ने का एक तरीका हैं, पर वे अक्सर बुनियादी Git workflows से ज़्यादा उन्नत होते हैं।

## Parent repository क्या सहेजती है

Parent repository submodule के पूरे इतिहास को अपने सामान्य फ़ाइल इतिहास में कॉपी नहीं करती।

इसके बजाय वह submodule repository के एक निश्चित commit का reference दर्ज करती है। यानी parent repository असल में कहती है, "यहाँ nested repository का ठीक यही संस्करण इस्तेमाल करो।"

Submodule अपडेट होने पर parent repository उसके किसी नए commit का नया reference दर्ज करती है।

## Submodules उलझाने वाले क्यों हो सकते हैं

Submodules ताक़तवर हैं, पर वे Git की स्थिति की एक और परत जोड़ देते हैं जिस पर नज़र रखनी पड़ती है।

Submodules के साथ काम करते समय अक्सर याद रखना पड़ता है कि:

- Parent repository और submodule अलग-अलग repositories हैं।
- हर एक का अपना इतिहास और अपनी स्थिति होती है।
- Submodule की सामग्री अपडेट करना और parent repository में उसका reference commit करना अलग-अलग बातें हैं।

## किन बातों का ध्यान रखें

अगर कोई repository submodules का इस्तेमाल करती है, तो आम तौर पर इन बातों का ध्यान रखना होता है:

- Repository को इस तरह clone करना कि submodules भी initialize हो जाएँ।
- यह देखना कि parent repository कब submodule के ऐसे commit की ओर इशारा कर रही है जो अभी checkout किए गए commit से अलग है।
- ज़रूरत होने पर submodule के बदलाव और parent repository में अपडेट हुआ submodule reference, दोनों को commit करना याद रखना।

अगर आप Git में नए हैं, तो इतना समझ लेना काफ़ी है कि submodule किसी दूसरी repository के अंदर जुड़ी हुई repository है, और उसे सामान्य फ़ाइलों से थोड़ी ज़्यादा सावधानी से सँभालना पड़ता है।

## GitComet में submodules

Sidebar में submodules और उनकी स्थिति दिखती है, जैसे **2 ahead**, **1 behind**, **changes** या **head mismatch**। Nested repository पर काम करने के लिए **Open submodule**, initialize न होने पर **Load submodule**, या parent द्वारा track किया जाने वाला revision चुनने के लिए **Change pointer** का इस्तेमाल करें।

GitComet बदले हुए pointers के लिए submodule diff का सारांश और inline diffs दिखाता है। Submodule कमांड चलाने से पहले यह repository पर भरोसा करने की अनुमति माँगता है। Pointer बदलने के बाद अपडेट हुए submodule reference की समीक्षा करें और उसे parent repository में commit करें।

### Submodules को parent के साथ मेल में रखना

Parent repository हर submodule के लिए एक commit दर्ज करती है। जब parent उसे आगे बढ़ाती है, तो GitComet पहले स्तर के submodule का checkout उसी commit पर रखता है। ज़्यादा गहरे submodules Git पर छोड़ दिए जाते हैं।

- **Checkout, pull, merge, hard reset या stash वापस लाने के बाद**, GitComet हर उस submodule को checkout करता है जिसका दर्ज commit बदल गया हो, बशर्ते submodule पुराने commit पर रहा हो। जिस submodule में commit न किए गए बदलाव हों, वह जहाँ है वहीं रहता है और एक सूचना यह बताती है। इसे बंद करने के लिए Global Settings → **Change tracking** → **Move submodules to their new commits** का चयन हटाएँ।
- **आगे बढ़े हुए submodule को दर्ज commit पर लौटाने के लिए** उस पर राइट-क्लिक करके **Update to recorded commit** चुनें, या उसके विवरण में **Use recorded** चुनें।
- Unstaged सूची में **submodule की पंक्ति को हटाने पर** pointer पहले जैसा हो जाता है और submodule उसी commit पर checkout हो जाता है।

जब किसी अपडेट या हटाने से submodule का काम खो सकता हो, तो GitComet रुककर पहले पूछता है। आप submodule के बदलावों को stash कर सकते हैं, उसका commit एक नई `gitcomet/kept-<commit>` branch पर सहेज सकते हैं, या काम को वहीं रहने दे सकते हैं।

### Submodules के साथ commit और push

Parent में किया गया commit, submodule के अंदर के commit न किए गए बदलावों को दर्ज नहीं करता। जब किसी submodule की tracked फ़ाइलों में ऐसे बदलाव हों, तो **Commit** पूछता है कि **Shelve and commit** करना है, जो पहले उन्हें submodule में stash करता है, या **Leave and commit**।

जब parent किसी दूसरे टैब में खुली हो, तो submodule के टैब के commit बॉक्स में parent के नाम के साथ **Record in** दिखता है, जो डिफ़ॉल्ट रूप से चालू रहता है: commit करने पर submodule का नया commit parent repository में भी दर्ज हो जाता है। **Commit & Push** पहले submodule को push करता है।

किसी भी push से पहले GitComet जाँचता है कि प्रकाशित होने वाले submodule commits submodule के remote पर मौजूद हैं। अगर कुछ नहीं हैं, तो push रुक जाता है और एक संदेश पहले submodule को push करने या **Push anyway** चुनने का विकल्प देता है। जानकारी के लिए [push गाइड में submodules वाले हिस्से](https://github.com/Auto-Explore/GitComet/blob/main/docs/appearance-and-push.md#unpushed-submodule-commits) देखें।
