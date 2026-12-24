---
title: "इतिहास और HEAD"
reviewedVersion: "0.4.0"
description: "Git के इतिहास और HEAD को समझें, और यह भी कि आपकी मौजूदा branch या commit का commit graph से क्या संबंध है।"
section: Getting Started
sectionTitle: "शुरुआत करें"
sectionOrder: 3
order: 11
origin: ai
---

Git का इतिहास repository के commits की कड़ी है, और HEAD उस इतिहास में आपकी मौजूदा जगह बताता है।

ये दोनों बातें Git में बुनियादी हैं, क्योंकि लगभग हर काम या तो इतिहास में आगे-पीछे जाना है या उसमें नए commits जोड़ना।

## Git का इतिहास क्या है

Git का इतिहास repository में समय के साथ सहेजे गए commits का रिकॉर्ड है।

हर [commit](../commit/) प्रोजेक्ट की एक स्थिति दर्ज करता है और आम तौर पर एक parent commit की ओर इशारा करता है। पहले commit का कोई parent नहीं होता, और merge commit के दो या ज़्यादा होते हैं। [Branches](../branch/) होने पर इतिहास को सीधी रेखा की जगह graph समझना ज़्यादा सही है, लेकिन शुरुआत में इसे प्रोजेक्ट की सहेजी हुई स्थितियों का क्रम मानना भी मददगार है।

इतिहास से आप:

- देख सकते हैं कि समय के साथ क्या बदला।
- समझ सकते हैं कि कोई बदलाव कब आया।
- प्रोजेक्ट के पुराने और नए versions की तुलना कर सकते हैं।
- ज़रूरत हो तो किसी पुराने commit पर लौट सकते हैं।

## HEAD का मतलब

`HEAD` वह नाम है जो Git repository के इतिहास में आपकी मौजूदा जगह को देता है।

ज़्यादातर समय `HEAD` उस branch की ओर इशारा करता है जो अभी checkout की हुई है। यानी नए commits उसी branch में जुड़ते हैं और `HEAD` उसके साथ आगे बढ़ता है।

जैसे:

```text
A --- B --- C  main
            ^
            HEAD
```

इस उदाहरण में `HEAD`, `main` पर है और `main`, commit `C` की ओर इशारा करता है।

## HEAD और मौजूदा branch

Branch बदलने पर `HEAD` उस branch पर चला जाता है जिसे आपने checkout किया।

```text
Before switching:

A --- B --- C  main
       \
        D --- E  feature
                ^
                HEAD

After switching to main:

A --- B --- C  main
            ^
            HEAD
       \
        D --- E  feature
```

इसीलिए branch बदलने से ये बदल सकते हैं:

- आप कौन सा commit देख रहे हैं।
- Worktree में कौन सी फ़ाइलें दिखती हैं।
- नए commits किस branch को आगे बढ़ाएँगे।

इसीलिए `HEAD` को अक्सर repository में "आप अभी कहाँ हैं" कहकर समझाया जाता है।

## Detached HEAD

कभी-कभी `HEAD` किसी branch की जगह सीधे किसी commit की ओर इशारा करता है। इसे **detached HEAD** स्थिति कहते हैं।

ऐसा तब हो सकता है जब आप branch के सिरे की जगह किसी खास commit को checkout करें।

Detached HEAD अपने आप में गलत या खतरनाक नहीं है, लेकिन इसका मतलब है कि वहाँ बनाए गए नए commits किसी सामान्य branch नाम से नहीं जुड़ते, जब तक आप एक branch न बनाएँ।

## GitComet में इतिहास और HEAD

GitComet आपको repository का इतिहास और उसमें आपकी मौजूदा जगह, दोनों दिखाता है।

इसमें ये शामिल हैं:

- Commits की सूची या graph।
- मौजूदा branch।
- अभी checkout किया हुआ commit।
- आपकी लोकल branch का remote branches से संबंध।

इतिहास और `HEAD` समझ लेने पर Git के कई दूसरे काम समझना आसान हो जाता है, खासकर [branches](../branch/) बदलना, [rebase](../rebase/) करना और [conflicts सुलझाना](../merge-conflicts/)।

## इतिहास को छाँटना और देखना

GitComet में इतिहास के कई modes हैं: पहुँचा जा सकने वाला सब कुछ, first-parent इतिहास, बिना merges, सिर्फ़ merges और सभी branches। नतीजे कम करने के लिए लेखक का filter या [फ़ाइल इतिहास टैब](/getting-started/reviewing-changes/#file-history) इस्तेमाल करें। किसी commit को चुनने पर आप checkout किए बिना उसकी फ़ाइलें देख सकते हैं। Focus इतिहास की सूची पर हो, तो `Up` / `Down`, `PageUp` / `PageDown` और `Home` / `End` से चुनाव आगे-पीछे होता है।

Graph में एक ही नाम की लोकल और remote branches की lane का रंग एक होता है। जो commits अभी किसी remote branch पर नहीं हैं, उनकी lanes टूटी रेखा वाली और dots खोखले होते हैं। Global Settings → **Git log** → **Highlight selected commit lane** चालू होने पर merge चुनने से उसके हर parent को भी highlight किया जाता है।

Commit का मेन्यू खोलने के लिए इतिहास की किसी row पर राइट-क्लिक करें। उस commit की branches और tags, commit के अपने विकल्पों के ऊपर समूहों में दिखती हैं; किसी ref के विकल्प देखने के लिए उसका समूह खोलें। Commit के विकल्पों में ये submenus शामिल हैं:

| Submenu | विकल्प |
| --- | --- |
| **Compare** | Commit को तुलना के लिए चुनें, या उसकी तुलना working tree या चुने हुए revision से करें। |
| **Rebase** | Commit पर सामान्य और interactive rebase। |
| **Merge** | डिफ़ॉल्ट और no-fast-forward merge; दूसरी branch पर **Squash into current** भी। |
| **Export** | **Patch**, कई commits चुनने पर **Patch multiple commits**, और **Copy changes to clipboard**। |
| **Reset** | **Reset soft**, **Reset mixed** और **Reset hard**। |

किसी लोकल branch, remote branch, remote या tag पर राइट-क्लिक करके **Focus** चुनें, तो वहाँ से पहुँचा जा सकने वाला इतिहास दिखता है। आप कई entries पर एक साथ focus कर सकते हैं; इतिहास का मौजूदा mode लागू रहता है। किसी entry को हटाने के लिए उस पर **Stop focus** चुनें, या इतिहास के filter मेन्यू से focus हटा दें।

Remote के context menu में **Hide from history graph** भी मिलता है। छिपे हुए remote या उसकी किसी branch पर focus करने से वह इतिहास फिर दिखने लगता है।

### छिपे हुए टूल refs

Global Settings → **Git log** → **Hidden refs** में **Hide tool and bookkeeping refs** है, जो डिफ़ॉल्ट रूप से चालू रहता है। **All branches** में यह वह इतिहास छिपाता है जिस तक सिर्फ़ कुछ खास refs से पहुँचा जा सकता है, जैसे कोडिंग एजेंट के checkpoints, pull request के refs, Git notes और रखरखाव के refs। HEAD और दिखाई जा रही branches से पहुँचे जा सकने वाले commits दिखते रहते हैं।

इन refs को शामिल करने के लिए मुख्य switch बंद करें, या अलग-अलग namespace के switches बदलें। Namespace जोड़ने के लिए `refs/review` जैसा मान लिखें और Enter या **Add** दबाएँ। Wildcards काम नहीं करते। Remote branches छिपाने के लिए remote के context menu का इस्तेमाल करें। ये सेटिंग सभी workspace विंडो पर लागू होती हैं। बिल्ट-इन namespaces के लिए [छिपे हुए refs का संदर्भ](https://github.com/Auto-Explore/GitComet/blob/main/docs/hidden-refs.md) देखें।

Global Settings → **Git log** → **Show graph gradient** graph के बगल में lane के रंग वाला gradient चालू या बंद करता है।

इतिहास के दो बिंदुओं के बीच के बदलाव देखने के लिए [revisions की तुलना](/getting-started/reviewing-changes/#compare-commits-branches-and-tags) का इस्तेमाल करें।

## Commit signature के बैज

Signature की जाँच **डिफ़ॉल्ट रूप से बंद** रहती है, अपग्रेड के बाद भी, क्योंकि इससे Git log धीमा हो सकता है। दिख रहे commits और चुने हुए commit की जाँच के लिए Global Settings → **Git log** → **Verify commit signatures** चालू करें। GitComet, Git से आपकी लोकल signing सेटिंग के मुताबिक signatures जाँचने को कहता है; स्क्रीन से बाहर के इतिहास की जाँच background में नहीं होती।

Git डिफ़ॉल्ट रूप से OpenPGP signatures के लिए `gpg`, X.509 signatures के लिए `gpgsm` और SSH signatures के लिए `ssh-keygen` का इस्तेमाल करता है। Global Settings → **Executables** में **GPG** और **ssh-keygen** की स्थिति दिखती है। बैज के लिए अपना verifier इस्तेमाल करने के लिए उसका program अपनी user या system Git सेटिंग में बताएँ।

Verifier को signer की public key और ज़रूरी trust सेटिंग तक पहुँच चाहिए। SSH से commit sign करने की सेटिंग, SSH remote पर sign-in से अलग है।

| बैज | मतलब |
| --- | --- |
| Verified | भरोसेमंद key का सही signature। |
| Untrusted key | Signature सही है, लेकिन इस मशीन पर key भरोसेमंद नहीं है। |
| Expired | Signature की अवधि खत्म हो चुकी है। |
| Expired key | Signing key की अवधि खत्म हो चुकी है। |
| Bad signature | Signature commit से मेल नहीं खाता। |
| Revoked key | Signing key रद्द की जा चुकी है। |
| कोई बैज नहीं | जाँच बंद है, commit पर signature नहीं है, या जाँच पूरी नहीं हो सकी, जैसे key या verifier न होने की वजह से। |

Key import करने या trust बदलने के बाद, जाँच चालू रखते हुए Global Settings → **Executables** → **Recheck** चुनें, या cached नतीजे ताज़ा करने के लिए repository दोबारा खोलें। Git का नतीजा सीधे देखने के लिए repository के अंदर यह चलाएँ और `COMMIT` की जगह उसका SHA या revision लिखें:

```bash
git log -1 --format='%G? %GK %GS' COMMIT
```

## Reflog

Reflog में references की लोकल हलचल दर्ज होती है, जिसमें branch बदलना और इतिहास दोबारा लिखना शामिल है। GitComet के निचले panel में ये entries देखने के लिए command palette खोलें और **Show Reflog** चुनें।

Reset या rebase के बाद reflog किसी पुराने commit को ढूँढने में मदद कर सकता है। यह आपकी repository तक ही सीमित है और साझा इतिहास या backup की जगह नहीं ले सकता।
