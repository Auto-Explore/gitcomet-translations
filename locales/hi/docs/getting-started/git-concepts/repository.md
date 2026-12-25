---
title: "Repository"
reviewedVersion: "0.3.3"
description: "जानें कि Git repository में क्या होता है और यह worktree से कैसे अलग है।"
section: Getting Started
sectionTitle: "शुरुआत करें"
sectionOrder: 3
order: 4
origin: ai
---

Git repository (रिपॉज़िटरी) वह प्रोजेक्ट फ़ोल्डर है जिसे Git ट्रैक करता है, और साथ में उस प्रोजेक्ट के बदलावों का इतिहास।

जब लोग "repository" या "repo" कहते हैं, तो आम तौर पर उनका मतलब पूरे Git प्रोजेक्ट से होता है: वे फ़ाइलें जिन पर आप अभी काम कर रहे हैं, और साथ में commits का इतिहास, branches, tags और उस प्रोजेक्ट का बाकी Git डेटा।

## Repository में क्या होता है

Working tree वाली सामान्य repository के आपस में जुड़े दो हिस्से होते हैं:

- प्रोजेक्ट की वे फ़ाइलें जिन्हें आप देखते और बदलते हैं।
- वह Git डेटा जिसमें प्रोजेक्ट का इतिहास और ढाँचा रहता है।

Git डेटा में ऐसी चीज़ें होती हैं:

- [Commits](../commit/), जो प्रोजेक्ट के सहेजे गए रूप दर्ज करते हैं।
- [Branches](../branch/), जो विकास की अलग-अलग दिशाओं की ओर इशारा करती हैं।
- Tags, जो खास commits को नाम देते हैं।
- वे सेटिंग और references जिनसे Git, repository को सँभालता है।

ज़्यादातर repositories में Git डेटा प्रोजेक्ट के फ़ोल्डर के अंदर छिपे हुए `.git` फ़ोल्डर में रहता है। आम तौर पर इसमें सीधे काम करने की ज़रूरत नहीं होती, लेकिन इसी से वह फ़ोल्डर Git repository बनता है, सिर्फ़ फ़ाइलों का सामान्य फ़ोल्डर नहीं रहता।

## Repository और worktree

Repository के विचार को अभी डिस्क पर मौजूद फ़ाइलों से अलग करके समझना मददगार है।

Repository पूरा Git प्रोजेक्ट है, इतिहास के साथ। आपका [worktree](../worktree/) checkout की हुई वे मौजूदा फ़ाइलें हैं जिन्हें आप अभी बदल रहे हैं। जब आप कोई फ़ाइल बदलते हैं, तो worktree बदलता है। जब आप उन बदलावों को stage और commit करते हैं, तो Git उन्हें repository के इतिहास में दर्ज करता है।

## Bare repositories

**Bare repository** में Git का इतिहास और सेटिंग रहती हैं, लेकिन कोई सक्रिय working tree नहीं होता। GitComet उसे खोलकर इतिहास, reflog, commit की गई फ़ाइलें, diffs और blame दिखा सकता है, fetch और push कर सकता है, और branches, remotes और जुड़े हुए worktrees सँभाल सकता है।

**Git Bare** का बैज यह मोड दिखाता है। जिन कामों के लिए working files चाहिए, जैसे stage, commit, सामान्य Git pull, checkout और merge, वे बंद रहते हैं और उसका कारण दिखता है। Files sidebar में working files की जगह चुना हुआ commit या HEAD दिखता है। फ़ाइलों पर काम करने के लिए आप [जुड़ा हुआ worktree](../worktree/#linked-worktrees) बना सकते हैं।

Repository को उसी जगह बदलने के लिए **Git Bare → Disable bare mode** चुनें। GitComet पहले ढाँचा जाँचता है और असली bare repository होने पर पुष्टि माँगता है। बदलने पर फ़ोल्डर का path वही रहता है, Git डेटा `.git` में चला जाता है और working files HEAD से बनती हैं। पुष्टि करने से पहले वे दूसरे Git टूल और server jobs रोक दें जो इस repository या इसके worktrees का इस्तेमाल करते हैं, और काम पूरा होने तक उन्हें बंद रखें।

कुछ ढाँचों को सुरक्षित रूप से नहीं बदला जा सकता। तब GitComet कारण बताता है और कुछ नहीं बदलता। अगर काम बीच में रुक जाए, तो repository दोबारा खोलने पर recovery फिर शुरू होती है। Error में दिए गए backup या recovery path को सँभालकर रखें। सीमाओं, recovery और बड़ी फ़ाइलों के सपोर्ट के लिए [bare repository का संदर्भ](https://github.com/Auto-Explore/GitComet/blob/main/docs/bare-repositories.md) देखें।

## लोकल और remote repository

**लोकल repository** आपके कंप्यूटर पर मौजूद repository की कॉपी है। GitComet सीधे इसी के साथ काम करता है।

**Remote repository** उसी repository की दूसरी कॉपी है जो कहीं और रखी है, जैसे GitHub, GitLab या कंपनी के server पर। Remotes मुख्य रूप से दूसरों के साथ काम साझा करने और साथियों के बीच बदलावों को सिंक करने के काम आते हैं।

Git distributed है, इसलिए आपकी लोकल repository में सामान्य काम के लिए ज़रूरी इतिहास पहले से होता है। आप लोकल रूप से commits देख सकते हैं, branches बना सकते हैं, बदलाव stage कर सकते हैं और commits बना सकते हैं। Remote की ज़रूरत तभी पड़ती है जब repository की किसी दूसरी कॉपी के साथ बदलावों का लेन-देन करना हो।

## GitComet में क्या खोलना है

GitComet में आप आम तौर पर अपने कंप्यूटर की लोकल repository खोलते हैं। यानी वह प्रोजेक्ट फ़ोल्डर चुनते हैं जिसमें Git repository है।

Repository खुलने के बाद GitComet यह दिखा सकता है:

- आपके worktree में अभी बदली हुई फ़ाइलें।
- वे बदलाव staged हैं या unstaged।
- Repository में रखा commits का इतिहास और branches।
- उस repository से जुड़े remotes।

अगर फ़ोल्डर अभी Git repository नहीं है, तो GitComet उसका Git इतिहास तब तक नहीं दिखा सकता जब तक वहाँ Git को [init](../init/) न किया जाए या किसी मौजूदा repository से प्रोजेक्ट को [clone](../clone/) न किया जाए।
