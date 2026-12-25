---
title: "Fetch, pull और push"
reviewedVersion: "0.4.0"
description: "समझें कि लोकल repository और remote के बीच बदलावों के लेन-देन में fetch, pull और push कैसे अलग हैं।"
section: Getting Started
sectionTitle: "शुरुआत करें"
sectionOrder: 3
order: 14
origin: ai
---

Fetch (फ़ेच), pull (पुल) और push (पुश) वे मुख्य काम हैं जिनसे Git आपकी लोकल [repository](../repository/) और [remote](../repository/) के बीच बदलावों का लेन-देन करता है।

सुनने में ये मिलते-जुलते लगते हैं, लेकिन अलग-अलग काम करते हैं। फ़र्क समझना ज़रूरी है, क्योंकि एक सिर्फ़ पढ़ता है, एक remote के काम को आपकी मौजूदा [branch](../branch/) में मिलाता है, और एक आपके अपने [commits](../commit/) प्रकाशित करता है।

## Fetch

**Fetch** remote repository से नई जानकारी डाउनलोड करता है, जैसे नए commits या अपडेट हुई remote branches, लेकिन आपकी मौजूदा working files अपने आप नहीं बदलता।

Fetch तब उपयोगी है जब आप आगे का फ़ैसला लेने से पहले देखना चाहते हों कि remote पर क्या बदला है।

Fetch के बाद आप:

- नए डाउनलोड हुए commits देख सकते हैं।
- अपनी लोकल branch की तुलना remote branch से कर सकते हैं।
- तय कर सकते हैं कि [merge](../merge/) करना है, [rebase](../rebase/) करना है या रुकना है।

Remote की जानकारी अपडेट करने का सबसे सुरक्षित तरीका fetch है, क्योंकि यह आपकी मौजूदा branch को सीधे नहीं बदलता।

## Pull

**Pull** remote के बदलावों को आपकी मौजूदा लोकल branch में लाता है।

कई सेटअप में pull का मतलब है:

1. Remote से बदलाव fetch करना।
2. उन बदलावों को अपनी मौजूदा branch में मिलाना।

यह [merge](../merge/) के रूप में हो सकता है या, कुछ सेटअप में, [rebase](../rebase/) के रूप में।

Pull सुविधाजनक है, लेकिन इसका असर fetch से ज़्यादा होता है, क्योंकि यह आपकी मौजूदा लोकल branch को बदलता है और worktree को भी अपडेट कर सकता है।

GitComet में Pull के लिए ज़रूरी है कि मौजूदा branch की किसी नाम वाले remote पर fetch की हुई upstream branch हो। अगर Pull उपलब्ध नहीं है, तो पहले upstream सेट करें; उसका tooltip कारण बताता है। Pull उसी upstream branch को fetch करके मिलाता है, पहले सभी branches fetch किए बिना और refs की छँटाई किए बिना। बाकी remote branches अपडेट करने और छँटाई की अपनी पसंद लागू करने के लिए **Fetch all** का इस्तेमाल करें।

### किसी दूसरी branch से pull करना

**Pull** मेन्यू में **Pull from remote branch…** fetch की हुई remote branches की खोजने लायक सूची खोलता है। किसी एक को चुनने पर वह checkout की हुई branch में merge हो जाती है, और जहाँ संभव हो वहाँ fast-forward होता है। Sidebar में किसी branch के मेन्यू का **Pull into current** उस branch के लिए यही करता है। दोनों के लिए checkout की हुई branch चाहिए, upstream किसी के लिए नहीं चाहिए।

जो branch checkout नहीं है, उसे अपडेट करने के लिए [Checkout किए बिना branch को अपडेट या push करना](../branch/#update-or-push-a-branch-without-checking-it-out) देखें।

### प्रगति और रद्द करना

Progress card में मौजूदा काम दिखता है। **Details** से **Git activity** खुलता है और **Stop** से काम रद्द होता है। रद्द करने से वह काम वापस नहीं होता जो Git पूरा कर चुका है, इसलिए आगे बढ़ने से पहले repository देख लें। अटकी हुई commands के लिए [remote कामों की समस्याएँ सुलझाना](/troubleshooting/#fetch-pull-push-or-clone-fails) देखें।

## Push

**Push** आपके लोकल commits को remote repository पर भेजता है।

आम तौर पर आप push तब करते हैं जब अपना काम साथियों से साझा करना हो या GitHub जैसे साझा remote पर उसका backup रखना हो।

Push सिर्फ़ वे commits भेजता है जो लोकल रूप से मौजूद हैं और प्रकाशित होने के लिए तैयार हैं। Worktree के commit न किए गए बदलाव अपने आप शामिल नहीं होते।

GitComet में मौजूदा branch का सिर्फ़ एक हिस्सा प्रकाशित करने के लिए इतिहास में उसके किसी commit पर राइट-क्लिक करें और **Push up to here** चुनें। GitComet उस commit और उससे पहले के commits push करता है और नए commits लोकल रखता है।

Submodules वाली repository में push तब रुक जाता है जब उससे ऐसा submodule commit प्रकाशित होता जो submodule के remote पर नहीं है। [Submodules के साथ commit और push](../submodules/#commit-and-push-with-submodules) देखें।

## याद रखने का आसान तरीका

- **Fetch**: "मेरी मौजूदा branch बदले बिना remote के अपडेट डाउनलोड करो।"
- **Pull**: "Remote के अपडेट मेरी मौजूदा branch में लाओ।"
- **Push**: "मेरे लोकल commits remote पर भेजो।"

## एक आम workflow

साथ मिलकर काम करने का सामान्य क्रम ऐसा होता है:

1. Fetch करें और देखें कि remote पर नया काम है या नहीं।
2. जब आप remote के बदलाव मिलाने के लिए तैयार हों, तब pull करें।
3. लोकल बदलाव करें, उन्हें stage करें और commits बनाएँ।
4. साझा करने के लिए अपने commits push करें।

असल में टीमों के workflow थोड़े अलग हो सकते हैं, लेकिन इन तीनों कामों का बुनियादी मकसद वही रहता है।

## GitComet में यह कैसे दिखता है

GitComet sidebar में और हर [repository टैब](#pull-and-push-marks-on-tabs) पर दिखाता है कि आपकी branch अपने remote साथी से आगे है या पीछे।

इससे समझ आता है कि आपको शायद किसकी ज़रूरत है:

- Remote की जानकारी ताज़ा करने के लिए fetch।
- Upstream के बदलाव लाने के लिए pull।
- अपने लोकल commits प्रकाशित करने के लिए push।

GitComet में pull की कई policies हैं: merge, rebase, सिर्फ़ fast-forward, या जहाँ संभव हो वहाँ fast-forward। अपनी टीम के workflow से मेल खाने वाली policy चुनें। सिर्फ़ fast-forward वाला pull तब रुक जाता है जब लोकल और remote इतिहास अलग-अलग दिशाओं में जा चुके हों, merge commit नहीं बनाता।

Commit box का **Commit & Push** एक ही कदम में commit और push करता है। macOS पर `Cmd+Option+Down` pull करता है और `Cmd+Option+Up` push करता है। Toolbar से push करने पर repository का `pre-push` hook हमेशा चलता है; उसे सिर्फ़ **Skip hooks** चालू रखकर किया गया **Commit & Push** छोड़ता है। [Amend और hooks छोड़ना](/getting-started/#amend-and-skip-hooks) देखें।

Force push में lease का इस्तेमाल होता है, जो बदलने से पहले जाँचता है कि remote उम्मीद के मुताबिक स्थिति में है। प्रकाशित branch को दोबारा लिखने का असर फिर भी साथियों पर पड़ता है, इसलिए इस्तेमाल से पहले branch और remote देख लें।

Sign-in के संदेशों और SSH remotes के लिए [SSH keys](/getting-started/ssh-keys/) देखें।

## अपने आप fetch

खुली repositories की remote जानकारी ताज़ा रखने के लिए Global Settings → **Remotes** में **Automatically fetch repositories** चालू करें। यह डिफ़ॉल्ट रूप से बंद रहता है। **Fetch interval (minutes)** का डिफ़ॉल्ट 30 है और यह 5 से 1,440 तक के पूर्णांक लेता है। अपने आप होने वाला fetch, **Fetch all** के remotes के चुनाव और छँटाई की पसंद का इस्तेमाल करता है; यह pull, merge, rebase या फ़ाइलों का checkout नहीं करता।

यह सेटिंग सभी खुली workspace विंडो पर लागू होती है, निष्क्रिय repository टैब पर भी, और GitComet को minimize करने पर भी fetch चलता रहता है। बंद workspace विंडो इसमें शामिल नहीं होतीं। एक जैसी fetch सेटिंग वाले जुड़े हुए worktrees का fetch schedule एक ही होता है। जिन निष्क्रिय repositories में remote के नए बदलाव नहीं हैं, उनकी जाँच कम बार होती है।

अपने आप हुए fetch का नतीजा, पिछले सफल fetch का समय और किसी विफलता या अगली कोशिश की जानकारी देखने के लिए **Pull** का dropdown खोलें। यह fetch सहेजे हुए credentials और अनलॉक की हुई SSH keys का इस्तेमाल करता है और sign-in के संदेश नहीं खोलता। अगर किसी remote के लिए sign-in ज़रूरी है, तो उसे **Fetch all** से पूरा करें। जिन servers तक पहुँच नहीं है, उन पर कुछ देर बाद फिर कोशिश होती है; जिन remotes को sign-in चाहिए, वे हाथ से किए गए सफल fetch तक रुके रहते हैं।

Schedule और recovery की जानकारी के लिए [अपने आप fetch का संदर्भ](https://github.com/Auto-Explore/GitComet/blob/main/docs/automatic-fetch.md) देखें।

## टैब पर pull और push के निशान

जब मौजूदा branch और उसका upstream अलग हों, तो repository टैब अपने शुरुआती अक्षरों की जगह एक निशान दिखाता है:

| निशान | मतलब |
| --- | --- |
| **↓N** | N commits pull करने हैं। |
| **↑N** | N commits push करने हैं। |
| **↓↑** | Pull और push, दोनों के लिए commits हैं। |

99 से ज़्यादा की गिनती **99+** के रूप में दिखती है। Branch, उसका upstream और हर दिशा की गिनती देखने के लिए टैब पर pointer रखें। Gray निशान आखिरी मालूम जानकारी है जो पुरानी हो सकती है।

निशान हर टैब पर दिखते हैं, चाहे वह चुना हुआ हो या नहीं, और अपने आप fetch चालू हो या बंद। GitComet ये निशान डिस्क पर मौजूद branches से पढ़ता है और remote से संपर्क नहीं करता, इसलिए remote के नए commits fetch के बाद दिखते हैं।

## Tags push करना

Push मेन्यू में tags के लिए दो अलग विकल्प हैं:

- **Push with annotated tags** Git के `--follow-tags` व्यवहार से branch और उसके commits से पहुँचे जा सकने वाले annotated tags प्रकाशित करता है।
- **Push with all tags** `--tags` के ज़रिए सभी लोकल tags प्रकाशित करता है, जिनमें lightweight tags और मौजूदा branch के बाहर के tags भी शामिल हैं।

Push करने से पहले पुष्टि वाला संदेश देख लें: उसमें नए tags और remote tags से टकराव की सूची होती है। ये विकल्प किसी मौजूदा remote tag को ज़बरदस्ती नहीं बदलते। Preview सिर्फ़ एक dry run है; असली push आपके सामान्य Git sign-in का इस्तेमाल करता है।
