---
title: "Pull request की समीक्षा करना"
navTitle: "Pull request की समीक्षा करना"
description: "GitComet Pro में pull request की बदली हुई फ़ाइलें पढ़ें, उन्हें देखी हुई चिह्नित करें, और Context, Evidence, Discussion और Activity टैब इस्तेमाल करें।"
section: pro-review
sectionTitle: "समीक्षा"
sectionOrder: 104
order: 2
reviewedVersion: "1.1.0"
origin: ai
---

[समीक्षा इनबॉक्स](/pro/review/) में कोई pull request चुनें और **Start review** चुनें। आप उसे Explore में उसके पेज से **Review** बटन से भी खोल सकते हैं।

GitComet pull request को आपके लोकल Git से पढ़ता है। Repository में pull request का head commit पहले से हो, तो वह तुरंत खुलता है; नहीं तो GitComet पहले सिर्फ़ वही एक commit fetch करता है। होस्टिंग सेवा pull request का विवरण, देखी हुई फ़ाइलें और चर्चा देती है, फ़ाइलों का content कभी नहीं।

## स्क्रीन की बनावट

- ऊपर के हिस्से में शीर्षक, **Draft**, **Merged** या **Closed** जैसी स्थिति, ज़रूरत होने पर **Conflicts** का निशान, मुख्य काम और किसकी तुलना हो रही है, यह दिखता है। **Finish review** भी यहीं है, और [AI समीक्षा रिपोर्ट](/gitcomet-pro/ai-features/#ai-review-reports) का **Report** टैब भी।
- Sidebar का **Changed files** टैब फ़ाइलों की सूची दिखाता है, हर फ़ाइल के समीक्षा निशान और टिप्पणियों की संख्या के साथ। सूची के शीर्ष से उसे समूहों में बाँटें और क्रम बदलें।
- Diff में चुनी हुई फ़ाइल inline या साथ-साथ दिखती है, जैसे GitComet में कहीं भी। सभी फ़ाइलें एक ही scroll वाले दृश्य में पढ़ने के लिए diff toolbar में **Scroll through all files** चालू करें।
- विवरण वाले टैब में **Context** (विवरण और code owners), **Evidence** (checks और annotations), **Discussion** (threads और ड्राफ़्ट) और **Activity** (किसने क्या और कब किया) हैं। **Impact** और **Hotspots** भी यहीं हैं।

**Open locally** वह worktree खोलता है जिसमें pull request की branch checkout है, ताकि आप उसे build करके चला सकें। किसी worktree में वह branch न हो, तो बटन पर **Open as worktree** लिखा होता है और वह एक जोड़ देता है।

## फ़ाइलों को देखी हुई चिह्नित करना

Diff के निचले bar में **Mark reviewed** चुनें, या `R` दबाएँ। एक बार में एक फ़ाइल देखते समय अगली फ़ाइल खुल जाती है। सभी फ़ाइलें scroll करते समय हर फ़ाइल के शीर्ष पर checkbox होता है, और निशान लगाने पर आप वहीं रहते हैं।

Diff के निचले bar में **Auto-mark** चालू हो, तो फ़ाइल का हर बदलाव देख लेने पर वह देखी हुई चिह्नित हो जाती है।

निशान सिर्फ़ फ़ाइल का नाम नहीं, आपका पढ़ा हुआ content दर्ज करता है। वही content rebase के बाद या किसी दूसरी branch पर आए, तो वह देखा हुआ ही रहता है।

निशान लगाने के बाद फ़ाइल बदल जाए, तो उसका निशान **Changed since review** बन जाता है। बदलाव पढ़ें और **Mark reviewed again** चुनें।

GitHub पर ये निशान pull request के **Viewed** checkboxes के साथ background में sync होते हैं, इसलिए वे github.com पर दिखने वाली स्थिति से मेल खाते हैं। बाक़ी होस्टिंग सेवाओं के निशान डिवाइस पर रहते हैं।

## कीबोर्ड शॉर्टकट

ये तब काम करते हैं जब focus Review में हो और किसी text field में न हो। इन्हें देखने के लिए Review में `?` दबाएँ।

| Key | काम |
| --- | --- |
| `J` | अगली फ़ाइल |
| `K` | पिछली फ़ाइल |
| `R` | फ़ाइल को देखी हुई चिह्नित करना या निशान हटाना |
| `U` | फ़ाइल को अनदेखी चिह्नित करना |
| `C` | चुनी हुई लाइनों पर टिप्पणी करना |
| `E` | Checks दिखाना |
| `Esc` | इनबॉक्स पर वापस जाना |

## नई revisions

आपके पढ़ते समय लेखक push करे, तो एक banner बताता है कि नई revision आई है, और GitComet वही revision दिखाता रहता है जो आपने खोली थी। आपके निशान, ड्राफ़्ट और फ़ैसला उसी revision पर लागू होते हैं जिसे आप पढ़ रहे हैं। नई revision पर जाने के लिए **Advance** चुनें; जो फ़ाइलें नहीं बदलीं, उनके निशान बने रहते हैं। **Later** banner को **Newer revision waiting** के निशान के रूप में रखता है।

## आगे

[टिप्पणियाँ, ड्राफ़्ट और threads](/pro/review/comments/)।
