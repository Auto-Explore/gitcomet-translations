---
title: "Init"
description: "समझें कि git init क्या करता है।"
section: Getting Started
sectionTitle: "शुरुआत करें"
sectionOrder: 3
order: 6
origin: ai
---

`git init` किसी मौजूदा फ़ोल्डर में नई Git repository बनाता है।

यह सामान्य शुरुआत है जब आपके कंप्यूटर पर प्रोजेक्ट का फ़ोल्डर पहले से हो और आप चाहते हों कि Git उसे ट्रैक करना शुरू करे।

## `git init` क्या करता है

जब आप `git init` चलाते हैं, तो Git उस फ़ोल्डर में repository के लिए ज़रूरी metadata तैयार करता है।

आम तौर पर इसका मतलब है:

- छिपा हुआ `.git` फ़ोल्डर बनाना।
- Repository तैयार करना, ताकि Git commits, branches और इतिहास का बाकी डेटा ट्रैक कर सके।
- सामान्य फ़ोल्डर को Git [repository](../repository/) में बदलना।

यह अपने आप न कोई remote बनाता है, न इतिहास डाउनलोड करता है और न ही कुछ ऑनलाइन प्रकाशित करता है।

## `git init` कब इस्तेमाल करें

`git init` का इस्तेमाल तब करें जब:

- आपने प्रोजेक्ट लोकल रूप से शुरू किया हो और उसे Git से ट्रैक करना चाहते हों।
- आपको फ़ाइलों का ऐसा फ़ोल्डर मिला हो जो अभी Git repository नहीं है।
- आप पहला [commit](../commit/) करने से पहले बिलकुल नई repository बनाना चाहते हों।

अगर repository कहीं और पहले से मौजूद है, तो आम तौर पर आपको [clone](../clone/) करना चाहिए।

## Clone और init

दोनों commands से काम करने लायक लोकल repository मिलती है, लेकिन वे अलग-अलग समस्याएँ हल करते हैं।

- `git init` आपके पास मौजूद फ़ोल्डर से नई repository बनाता है।
- [Clone](../clone/) मौजूदा repository को उसके इतिहास और remote की जानकारी के साथ कॉपी करता है।

संक्षेप में, `git init` से repository शुरू होती है, और clone से पहले से मौजूद repository कॉपी होती है।

## आगे क्या करें

Repository को init करने के बाद आम तौर पर ये कदम होते हैं:

1. देखें कि आपके [worktree](../worktree/) में कौन सी फ़ाइलें हैं।
2. वे फ़ाइलें stage करें जिन्हें आप सबसे पहले शामिल करना चाहते हैं।
3. पहला [commit](../commit/) बनाएँ।
4. अगर आप repository को कहीं और [push](../fetch-pull-and-push/) करना चाहते हैं, तो बाद में remote जोड़ें।

जब फ़ोल्डर Git repository बन जाए, तो GitComet उसे खोलकर उसका इतिहास, branches और फ़ाइलों की स्थिति किसी भी दूसरी लोकल repository की तरह दिखा सकता है।

Terminal में, अपने प्रोजेक्ट के फ़ोल्डर में:

```bash
git init
gitcomet .
```

आप फ़ोल्डर को GitComet से `Cmd+O` / `Ctrl+O` के ज़रिए भी खोल सकते हैं। बदलाव देखने, stage करने और पहला commit बनाने के लिए [शुरुआत करें](/getting-started/#make-your-first-commit) के कदम अपनाएँ।
