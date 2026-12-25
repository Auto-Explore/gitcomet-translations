---
title: "Staging area"
description: "समझें कि Git का staging area क्या है, वह क्यों है और अगले commit में क्या जाएगा, यह कैसे तय करता है।"
section: Getting Started
sectionTitle: "शुरुआत करें"
sectionOrder: 3
order: 8
origin: ai
---

Staging area (स्टेजिंग एरिया) में वे बदलाव होते हैं जिन्हें आपने अगले commit के लिए चुना है।

इसे **index** भी कहते हैं।

## Git में staging area क्यों है

Git यह ज़रूरी नहीं करता कि [worktree](../worktree/) का हर फ़ाइल बदलाव अगले [commit](../commit/) में जाए।

इसकी जगह वह बदलने और commit करने के बीच एक कदम जोड़ता है। वही कदम staging area है।

यह उपयोगी है क्योंकि इससे आप:

- देख सकते हैं कि अगले commit में क्या जाएगा।
- अपने मौजूदा काम का सिर्फ़ एक हिस्सा commit कर सकते हैं।
- असंबंधित बदलावों को अलग-अलग commits में बाँट सकते हैं।
- ज़्यादा साफ़ और सोचा-समझा इतिहास बना सकते हैं।

Staging area न हो, तो हर commit में worktree के सभी मौजूदा बदलाव एक साथ जाते।

## Worktree और staging area

आपके worktree में डिस्क पर मौजूद लोकल बदलाव होते हैं।

Staging area में ठीक वे बदलाव होते हैं जिनसे Git अगला commit बनाएगा।

यानी कोई फ़ाइल ऐसी हो सकती है:

- worktree में बदली हुई, लेकिन अभी staged नहीं
- commit के लिए staged
- आंशिक रूप से staged

यह अलगाव Git के काम करने के तरीके का मुख्य हिस्सा है।

## सारे बदलाव या सिर्फ़ चुने हुए बदलाव stage करना

कभी आप सारे बदलाव stage करना चाहते हैं, और कभी सिर्फ़ उनका कुछ हिस्सा।

जैसे, आप ये कर सकते हैं:

- सभी फ़ाइलें stage करें, जब आपने एक काम पूरा किया हो और सब कुछ एक-दूसरे से जुड़ा हो।
- सिर्फ़ एक फ़ाइल stage करें, अगर बाकी फ़ाइलें उससे जुड़ी नहीं हैं।
- फ़ाइल का एक हिस्सा stage करें, अगर आपने एक ही फ़ाइल में दो अलग बदलाव किए हैं और अलग-अलग commits चाहते हैं।

जब हर commit में एक साफ़ बदलाव हो, तो commits समझना आम तौर पर आसान होता है। Staging area आपको commits इसी तरह बनाने में मदद करता है।

## Commit करने पर क्या होता है

जब आप commit बनाते हैं, तो Git पूरे worktree का नहीं, बल्कि staged सामग्री का इस्तेमाल करता है।

इसका मतलब है:

- Staged बदलाव नए commit में जाते हैं।
- Unstaged बदलाव आपके worktree में रहते हैं।
- Commit करने के बाद आप अपने unstaged बदलाव खोए बिना काम जारी रख सकते हैं।

## GitComet में stage करना

GitComet में बदलावों को staging area में डालने और उससे निकालने के controls हैं।

आप ये कर सकते हैं:

- पूरी फ़ाइल stage करें।
- diff के किनारे (gutter) से सीधे अलग-अलग hunks या lines stage करें।
- ऐसी फ़ाइल को unstage करें जिसे अब आप अगले commit में नहीं चाहते।
- चुने हुए hunks या lines unstage करें और बदलावों को worktree में बनाए रखें।
- Commit करने से पहले staged diff देखें।

अगर पक्का न हो कि commit में क्या जाएगा, तो staged स्थिति देखना सबसे सुरक्षित है, क्योंकि Git commit बनाते समय उसी का इस्तेमाल करता है।

Working tree के मूल diff में `Space` मौजूदा फ़ाइल को stage या unstage करता है और पास की फ़ाइल पर चला जाता है। पूरा workflow देखने के लिए [बदलावों की समीक्षा](/getting-started/reviewing-changes/#stage-only-what-belongs-in-the-commit) देखें।
