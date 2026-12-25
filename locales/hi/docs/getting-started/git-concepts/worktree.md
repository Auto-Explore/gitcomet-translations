---
title: "Worktree"
reviewedVersion: "0.4.0"
description: "जानिए कि Git worktree क्या है, वह repository के इतिहास और staging area से कैसे अलग है, और GitComet में जुड़े हुए worktrees को अलग-अलग टैब में कैसे खोलें।"
section: Getting Started
sectionTitle: "शुरुआत करें"
sectionOrder: 3
order: 6
origin: ai
---

Worktree (वर्कट्री) आपकी checkout की हुई [repository](../repository/) की फ़ाइलों का वह मौजूदा समूह है जो डिस्क पर है।

आसान शब्दों में, यह प्रोजेक्ट का वह संस्करण है जिसे आप अभी अपने editor में देख और संपादित कर सकते हैं।

## Worktree में क्या आता है

Worktree में ये शामिल हैं:

- वे फ़ाइलें जो पहले से repository का हिस्सा हैं।
- नई फ़ाइलें जिन्हें आपने बनाया है पर अभी commit नहीं किया है।
- वे फ़ाइलें जिन्हें आपने लोकल तौर पर बदला या हटाया है।

जब आप repository का फ़ोल्डर खोलते हैं, तो आप उसका worktree देख रहे होते हैं। फ़ाइल में कुछ लिखने, उसे सहेजने, किसी चीज़ का नाम बदलने या उसे हटाने पर वे बदलाव सबसे पहले worktree में होते हैं।

## Worktree बनाम repository का इतिहास

डिस्क की फ़ाइलों को Git में सहेजे गए इतिहास से अलग समझना मददगार होता है।

Repository में commit इतिहास और Git का डेटा होता है। Worktree उस repository की फ़ाइलों का सिर्फ़ मौजूदा checkout है, साथ में वे लोकल बदलाव जो आपने पिछले commit के बाद किए हैं।

इसका मतलब है:

- Worktree में अधूरे बदलाव हो सकते हैं।
- Repository के इतिहास में सहेजे गए commits होते हैं।
- फ़ाइल बदलने से Git का इतिहास तुरंत नहीं बदलता।

जब तक आप अपने बदलावों को stage और commit नहीं करते, वे सिर्फ़ worktree के लोकल बदलाव हैं।

## Worktree का staging area से संबंध

Worktree और [staging area](../staging-area/) का गहरा संबंध है, पर वे एक ही चीज़ नहीं हैं।

Worktree में वह सब होता है जो आपने डिस्क पर बदला है। Staging area में सिर्फ़ वे बदलाव होते हैं जिन्हें आपने अगले commit के लिए चुना है।

जैसे:

```text
Worktree
  file-a.txt   modified
  file-b.txt   modified
  file-c.txt   modified
       |
       | stage file-b.txt
       v
Staging area
  file-b.txt   staged

Still only in worktree
  file-a.txt   unstaged
  file-c.txt   unstaged
```

इसी अलगाव की वजह से Git आपके मौजूदा काम के सिर्फ़ एक हिस्से से commit बना सकता है।

## साफ़ worktree क्यों ज़रूरी है

**साफ़ worktree** का मतलब है कि commit न किए गए कोई लोकल बदलाव नहीं हैं।

यह इसलिए मायने रखता है क्योंकि worktree साफ़ होने पर Git की कुछ कार्रवाइयाँ ज़्यादा सुरक्षित या आसान होती हैं। उदाहरण के लिए, branches बदलना, rebase करना या बदलाव pull करना तब आसान होता है जब Git को लोकल बदलावों के मिट जाने या किसी दूसरे काम में मिल जाने की चिंता न करनी पड़े।

## GitComet में worktree

GitComet में फ़ाइलें बदलने पर आम तौर पर सबसे पहले worktree पर ही नज़र जाती है।

GitComet आपको दिखा सकता है:

- आपके worktree में कौन सी फ़ाइलें बदली हैं।
- कौन से बदलाव अभी भी unstaged हैं।
- कौन से बदलाव commit के लिए पहले से staged हैं।
- ऐसे diffs जो worktree की तुलना staged या committed स्थिति से करते हैं।

## जुड़े हुए worktrees

Git अतिरिक्त जुड़े हुए worktrees भी देता है: अलग-अलग checkout फ़ोल्डर जो एक ही repository का इतिहास साझा करते हैं। हर एक की अपनी checkout की हुई branch, फ़ाइलें और staging area होता है। इससे आप एक feature branch को खुला रखते हुए किसी दूसरे फ़ोल्डर में दूसरी branch की समीक्षा या मरम्मत कर सकते हैं।

GitComet इन्हें sidebar के **Worktrees** हिस्से में दिखाता है और GitComet के बाहर worktrees जोड़े या हटाए जाने पर सूची को अपडेट करता है। Worktree के context menu से **Open in new tab**, फ़ाइल मैनेजर में **Open folder location**, **Open in code editor**, **Copy worktree path** या **Remove worktree** चुनें। नया जोड़ने के लिए **Worktrees** के शीर्षक का मेनू खोलें और **Add worktree** चुनें।

**Worktrees** के शीर्षक में **Sort** आइकन सूची को **Git order** (डिफ़ॉल्ट), **Last activity**, **Branch** या **Folder** के क्रम में लगाता है। यह चुनाव हर repository और विंडो पर लागू होता है।

किसी लोकल या remote branch पर राइट-क्लिक करके **Open in new worktree** चुनें, ताकि वह branch चुनी हुई हालत में बनाने वाला डायलॉग खुले। जो branch पहले से कहीं और checkout है, उस पर इसकी जगह **Open worktree** मिलता है। नया worktree बनने के बाद एक टैब में खुलता है। GitComet मौजूदा checkout के बगल में एक फ़ोल्डर सुझाता है, जिसका नाम उस checkout और branch पर होता है।

बनाने वाले डायलॉग में **Create new branch** डिफ़ॉल्ट रूप से चालू रहता है। किसी मौजूदा branch को checkout करने के लिए इसे बंद करें। GitComet branch के नाम जाँचता है और चेतावनी देता है जब कोई चुनाव detached HEAD से शुरू होने वाला हो। Remote branch के context menu से लोकल branch बनाने पर tracking सेट हो जाती है; किसी शुरुआती revision से नई feature branch बनाने पर वह revision अपने आप उसका upstream नहीं बनता।

Worktree हटाने पर उसकी लोकल branch डिफ़ॉल्ट रूप से बनी रहती है। हटाने वाले डायलॉग में **Also delete local branch** तभी चुनें जब branch को भी हटाना हो। कोई checkout हटाने से पहले commit न किए गए काम की समीक्षा करें।

जब Git किसी worktree को हटाने से मना कर दे, उदाहरण के लिए इसलिए कि उसमें commit न किए गए बदलाव हैं, तो **Delete worktree anyway?** शीर्षक वाली सूचना ज़बरदस्ती हटाने का कमांड दिखाती है और **Delete anyway** तथा **Cancel** के विकल्प देती है। अगर आप हटाने का काम चलते समय विंडो बंद करते हैं या ऐप से बाहर निकलते हैं, तो GitComet चल रहे काम दिखाता है और उन्हें रोकने से पहले पूछता है।

GitComet जुड़े हुए worktrees और विंडो के बीच repository की पसंद साझा करता है: इतिहास का मोड, sidebar के पिन और बंद किए गए हिस्से, छिपी या ignore की गई फ़ाइलों का दिखना, और बदली हुई फ़ाइलों का क्रम। एक worktree में इनमें से कोई पसंद बदलने पर उसी repository के दूसरे खुले दृश्य भी अपडेट हो जाते हैं। हर worktree की अपनी branch, फ़ाइलें और staging area फिर भी अलग रहते हैं।

### Worktree टैब समूह

हर विंडो एक repository के खुले worktrees को एक शीर्षक के नीचे समूह में रखती है, जिस पर [repository का नाम](/getting-started/#name-a-repository) दिखता है। समूह का हर टैब अपनी branch दिखाता है। जिस repository का सिर्फ़ एक checkout खुला हो, उसका टैब सामान्य ही रहता है।

- समूह को बंद करने या खोलने के लिए शीर्षक पर क्लिक करें, और पूरे समूह को ले जाने के लिए उसे खींचें।
- **Rename group** और **Close group** के लिए शीर्षक पर राइट-क्लिक करें, या उस पर focus होने पर `Shift+F10` दबाएँ। समूह का नाम सिर्फ़ उसी workspace पर लागू होता है।
- Submodule के टैब पर षट्कोण वाला बैज होता है और वह अपने parent worktree के बगल में रहता है।

बिना समूह वाले टैब दिखाने के लिए Global Settings → **Appearance** → **Group worktree tabs** बंद करें।
