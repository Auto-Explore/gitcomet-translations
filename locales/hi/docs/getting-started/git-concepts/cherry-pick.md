---
title: "Cherry-pick"
description: "जानें कि किसी खास commit को दूसरी branch पर कॉपी करने के लिए git cherry-pick का इस्तेमाल कब करें।"
section: Getting Started
sectionTitle: "शुरुआत करें"
sectionOrder: 3
order: 18
origin: ai
---

Cherry-pick (चेरी-पिक) किसी मौजूदा [commit](../commit/) के बदलावों को दूसरी branch पर नए commit के रूप में लागू करता है।

इससे आप किसी खास बदलाव को कॉपी कर सकते हैं, बिना उस पूरी [branch](../branch/) को merge किए जहाँ से वह बदलाव आया था।

## Cherry-pick कब उपयोगी है

Cherry-pick तब उपयोगी है जब आपको कोई एक खास commit चाहिए, उसके पीछे के विकास की पूरी दिशा नहीं।

जैसे, आप cherry-pick तब कर सकते हैं जब:

- एक branch का bug fix दूसरी branch पर भी लागू करना हो।
- आप कोई छोटा, अलग बदलाव release branch में कॉपी करना चाहते हों।
- आपको किसी साथी का एक commit चाहिए, लेकिन उसकी branch का बाकी हिस्सा merge के लिए तैयार न हो।

## Cherry-pick, merge से कैसे अलग है

[Merge](../merge/) पूरी branches के इतिहास को मिलाता है।

Cherry-pick का दायरा छोटा है। वह एक खास commit के बदलाव को लेता है और उसे आपकी मौजूदा branch पर फिर से लागू करता है।

इसका मतलब है:

- Merge, branches पर काम करता है।
- Cherry-pick, commits पर काम करता है।

अगर आपको सिर्फ़ एक या दो खास commits चाहिए, तो पूरी branch को merge करने से cherry-pick आसान हो सकता है।

## Cherry-pick नया commit बनाता है

Cherry-pick भले ही मौजूदा commit को स्रोत की तरह इस्तेमाल करता है, आपकी मौजूदा branch पर नतीजा एक नया commit होता है जिसकी अपनी पहचान होती है।

यह अहम है, क्योंकि मूल commit और cherry-pick से बना commit इतिहास की एक ही entry नहीं हैं। दोनों एक ही तार्किक बदलाव दिखा सकते हैं, लेकिन Git के इतिहास में वे अलग-अलग commits हैं।

## Conflict का जोखिम

अगर मूल commit के समय के मुकाबले target branch बहुत ज़्यादा बदल चुकी है, तो cherry-pick से conflicts हो सकते हैं।

जैसे, Git को इन हालात में मुश्किल हो सकती है:

- वही lines पहले ही अलग तरह से बदली जा चुकी हैं।
- आसपास का कोड अब मेल नहीं खाता।
- Target branch में वे पुराने बदलाव नहीं हैं जिन पर यह commit निर्भर था।

ऐसे में conflict लगभग उसी तरह सुलझाया जाता है जैसे merge या rebase के दौरान।

## ध्यान रखने की बात

Cherry-pick ताकतवर है, लेकिन लापरवाही से इस्तेमाल करने पर इतिहास में दोहराव या ओवरलैप आ सकता है।

अगर वही तार्किक बदलाव बाद में मूल branch के ज़रिए भी merge हो जाए, तो repository में मिलते-जुलते काम के दो अलग commits हो सकते हैं। यह हमेशा गलत नहीं है, लेकिन cherry-pick और merge में से चुनते समय इसे ध्यान में रखें।
