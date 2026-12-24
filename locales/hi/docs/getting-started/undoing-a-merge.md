---
title: "Merge रोकना या वापस लेना"
description: "GitComet में चल रहे merge को रद्द करें, पूरे हो चुके merge को reset से वापस लें, या merge से पहले के commit से एक branch बनाएँ।"
section: Getting Started
sectionTitle: "शुरुआत करें"
sectionOrder: 3
order: 5
origin: ai
---

अगर आपने ग़लत branch merge कर दी है या इरादा बदल गया है, तो अगला क़दम इस पर निर्भर करता है कि merge अभी चल रहा है या नहीं। जब तक Git merge पूरा होने का इंतज़ार कर रहा है, **Abort merge** का इस्तेमाल करें। Merge पूरा हो जाने के बाद reset करें या पहले वाले commit से नई branch बनाएँ।

## चल रहे merge को रोकना

1. प्रभावित repository को GitComet में खोलें। जब merge चल रहा हो, और conflicts पर रुका हो तब भी, repository का action bar **MERGING** दिखाता है।
2. **MERGING** के बगल में लाल **Abort merge** बटन चुनें। Compact layout में बटन पर **Abort** लिखा होता है।
3. पुष्टि वाला संदेश पढ़ें और operation रद्द करने के लिए **Abort merge** चुनें।

GitComet `git merge --abort` जैसा ही काम करता है और repository की स्थिति को रिफ़्रेश करता है। Merge के दौरान conflicts सुलझाने का सारा काम चला जाता है। अगर वे बदलाव रखने हैं, तो पुष्टि करने से पहले उन्हें कहीं और कॉपी कर लें।

Git merge से पहले की स्थिति वापस लाने की कोशिश करता है। अगर आपने merge ऐसे समय शुरू किया था जब commit न किए गए बदलाव मौजूद थे, तो हो सकता है कि Git उन्हें पूरी तरह वापस न ला पाए; [Git में merge रोकने का तरीका](https://git-scm.com/docs/git-merge) देखें।

## पूरे हो चुके लोकल merge को वापस लेना

बिना conflicts के पूरा होने वाला merge तुरंत एक merge commit बना सकता है या branch को fast-forward कर सकता है। तब रोकने के लिए कोई चल रहा merge नहीं होता। Push करने से पहले पिछले merge को वापस लेने के लिए:

1. वह branch checkout करें जिसमें merge हुआ था। Reset **मौजूदा branch** पर काम करता है, भले ही आप किसी दूसरी branch के commit पर राइट-क्लिक करें।
2. इतिहास में वह commit ढूँढें जिसकी ओर यह branch merge से पहले इशारा कर रही थी। Merge commit के मामले में यह उसका **पहला parent** है, उस branch पर जिसमें merge हुआ था। Fast-forward के मामले में branch का मूल आख़िरी commit चुनें; वहाँ कोई merge commit नहीं होता।
3. उस पहले वाले commit पर राइट-क्लिक करें, **Reset** खोलें और नीचे दिए विकल्पों में से एक मोड चुनें।
4. पुष्टि वाले डायलॉग में लक्ष्य और मोड जाँचें, फिर **Reset** चुनें।

- **Reset soft** branch को चुने हुए commit पर ले जाता है और staging area तथा फ़ाइलों को जैसा का तैसा रखता है। अगर reset से पहले working copy साफ़ थी, तो merge के बदलाव staged रहते हैं।
- **Reset mixed** branch को ले जाता है और staging area को चुने हुए commit पर reset करता है। फ़ाइलें नहीं बदलतीं, इसलिए merge के बदलाव समीक्षा के लिए working copy में रहते हैं।
- **Reset hard** branch को ले जाता है और tracked फ़ाइलों तथा staging area को चुने हुए commit पर लौटाता है, और tracked फ़ाइलों के लोकल बदलाव हटा देता है। Tracked paths को लौटाने में आड़े आने वाली untracked फ़ाइलें भी हटाई जा सकती हैं।

**hard** का इस्तेमाल तब करें जब branch को पीछे ले जाने के साथ merge के फ़ाइल बदलाव भी हटाने हों। जिस लोकल काम की ज़रूरत है, उसे पहले commit, [stash](/getting-started/git-concepts/stash/) या कॉपी कर लें। Reset मौजूदा branch के इतिहास से बाद के सभी commits भी हटा देता है, इसलिए लक्ष्य को ध्यान से जाँचें। अंदरूनी तरीका समझने के लिए [Git के reset मोड](https://git-scm.com/docs/git-reset) देखें।

## नई branch से आगे बढ़ना

मूल branch और उसके merge को बनाए रखते हुए पहले वाली स्थिति से आगे बढ़ने के लिए:

1. उस commit पर राइट-क्लिक करें जिसकी ओर branch merge से पहले इशारा कर रही थी।
2. **Create branch from this commit** चुनें।
3. नई branch का नाम लिखें और बनते ही उस पर जाने के लिए **Checkout** चालू करें। आप पहले branch बनाकर बाद में उस पर राइट-क्लिक करके **Checkout** भी चुन सकते हैं।

नई branch merge से पहले की जगह से शुरू होती है। मूल branch में merge अब भी मौजूद है, इसलिए आप उस पर लौट सकते हैं या दोनों branches की तुलना कर सकते हैं। मूल branch को तब तक रखें जब तक यह पक्का न हो जाए कि उसके काम की ज़रूरत नहीं है।

अगर नई branch को उसी remote branch को track करना है, तो नई branch checkout करें, sidebar में उस remote branch पर राइट-क्लिक करें और **Set as tracking upstream** चुनें। इससे नई branch का [upstream](/getting-started/git-concepts/branch/#remote-branches-and-tracking) सेट होता है; remote branch का इतिहास नहीं बदलता।

## पहले से push किए गए merge को सँभालना

Reset आपकी लोकल branch को बदलता है। नई branch बनाने से भी remote में कुछ नहीं बदलता। इनमें से कोई भी कार्रवाई अकेले पहले से push किए गए merge को वापस नहीं लेती।

Reset के बाद remote का इतिहास बदलने के लिए **Force Push** चाहिए, और branch protection या repository की नीति इसे रोक सकती है। GitComet `git push --force-with-lease` का इस्तेमाल करता है, पर यह operation फिर भी प्रकाशित इतिहास को दोबारा लिखता है। आगे बढ़ने से पहले branch साझा करने वाले सभी लोगों से इस पर सहमति लें; [Git में force push का तरीका](https://git-scm.com/docs/git-push) देखें।

साझा branch के लिए इसके बजाय नए commit से [merge को revert करने](https://git-scm.com/docs/git-revert) पर विचार करें। Revert प्रकाशित इतिहास को बनाए रखता है, हालाँकि merge को revert करने से उसी branch के भविष्य के merges में आने वाली सामग्री पर असर पड़ता है।

संबंधित चर्चा: [Merge रोकना और पूरे हो चुके merge को वापस लेना](https://github.com/Auto-Explore/GitComet/issues/576)।
