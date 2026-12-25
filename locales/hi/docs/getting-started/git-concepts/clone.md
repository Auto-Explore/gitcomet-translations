---
title: "Clone"
description: "जानें कि clone क्या करता है, क्या कॉपी करता है और git init से कैसे अलग है।"
section: Getting Started
sectionTitle: "शुरुआत करें"
sectionOrder: 3
order: 5
origin: ai
---

Clone (क्लोन) किसी मौजूदा Git repository की नई लोकल कॉपी बनाता है, आम तौर पर GitHub जैसी होस्टिंग सेवा या किसी दूसरी मशीन से।

अगर किसी और ने repository पहले ही बना रखी है, तो उस प्रोजेक्ट को अपने कंप्यूटर पर लाने का सामान्य तरीका clone है।

## Clone क्या कॉपी करता है

जब आप किसी [repository](../repository/) को clone करते हैं, तो Git आपके कंप्यूटर पर नई लोकल repository बनाता है और ज़रूरी डेटा उस नए फ़ोल्डर में कॉपी करता है।

इसमें आम तौर पर ये होते हैं:

- प्रोजेक्ट की मौजूदा फ़ाइलें।
- Commits का इतिहास।
- [Branches](../branch/) और tags के references।
- मूल repository से जुड़ा remote, जिसका नाम आम तौर पर `origin` होता है।

Clone करने के बाद आपके पास repository की अपनी लोकल कॉपी होती है। उस कॉपी में आप इतिहास देख सकते हैं, फ़ाइलें बदल सकते हैं, branches बना सकते हैं और commits कर सकते हैं।

## Clone क्यों उपयोगी है

किसी मौजूदा प्रोजेक्ट पर काम की शुरुआत clone से होती है।

जैसे, clone तब करें जब:

- आप GitHub या किसी दूसरे Git server पर रखे प्रोजेक्ट में योगदान देना चाहते हों।
- आपको अपने साथी की बनाई repository की लोकल कॉपी चाहिए हो।
- आप कोई repository डाउनलोड करके उसका कोड और इतिहास लोकल रूप से देखना चाहते हों।

Repository clone करने के बाद GitComet उस लोकल कॉपी को खोलकर उसका इतिहास, branches, बदली हुई फ़ाइलें और remotes दिखा सकता है।

## Clone और init

Clone और init, दोनों आपके कंप्यूटर पर repository बनाते हैं, लेकिन उनकी शुरुआत अलग जगह से होती है।

`git clone` का इस्तेमाल तब करें जब repository कहीं और पहले से मौजूद हो और आपको उसकी लोकल कॉपी चाहिए हो।

[`git init`](../init/) का इस्तेमाल तब करें जब आप किसी मौजूदा फ़ोल्डर से बिलकुल नई repository शुरू कर रहे हों, या ऐसा प्रोजेक्ट बना रहे हों जिसका अभी कोई Git इतिहास नहीं है।

संक्षेप में:

- `git clone` मौजूदा repository को कॉपी करता है।
- `git init` उसी जगह नई repository बनाता है।

## Clone के बाद क्या होता है

Clone के बाद आपकी लोकल कॉपी को आम तौर पर पता होता है कि वह कहाँ से आई है। मूल repository को remote के रूप में सहेजा जाता है, जिसका नाम अक्सर `origin` होता है।

इससे Git बाद में ये काम कर सकता है:

- मूल repository से नए बदलाव fetch करना।
- आपके commits उस repository पर push करना जिसे बदलने की आपको अनुमति है।
- आपकी लोकल branches की तुलना remote branches से करना।

Clone से शुरुआती कॉपी मिलती है। उसके बाद कॉपियों को सिंक रखने के लिए [fetch, pull और push](../fetch-pull-and-push/) का इस्तेमाल होता है।

## Clone के HTTPS और SSH URL

Repository clone करने के लिए Git को पता होना चाहिए कि मूल repository कहाँ है। यह जगह आम तौर पर URL के रूप में दी जाती है।

Clone URL के दो आम प्रकार हैं:

- **HTTPS**, जैसे `https://github.com/example/project.git`
- **SSH**, जैसे `git@github.com:example/project.git`

शुरुआत के लिए HTTPS अक्सर आसान होता है, खासकर अगर आप browser से साइन इन करते हैं या credential manager का इस्तेमाल करते हैं।

SSH उन डेवलपर में लोकप्रिय है जिन्होंने SSH keys सेट कर रखी हैं और जो कमांड लाइन से बिना पासवर्ड के प्रमाणित पहुँच चाहते हैं।

दोनों एक ही repository की ओर इशारा करते हैं। फ़र्क मुख्य रूप से जुड़ने और प्रमाणित होने के तरीके में है।

## GitComet में clone करना

ऐप के मेन्यू, टैब के बाद वाले **+** मेन्यू या command palette से **Clone repository** चुनें। Remote URL और destination भरें और clone शुरू करें। GitComet लाइव प्रगति दिखाता है और आपको इसे रद्द करने देता है।

ज़रूरत पड़ने पर sign-in और SSH host की जाँच के संदेश ऐप में ही दिखते हैं। SSH सेट करने के लिए [SSH keys](/getting-started/ssh-keys/) देखें।
