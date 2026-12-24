---
title: "Git की बुनियादी बातें"
description: "Documentation का यह सेक्शन Git में नए लोगों के लिए है। इससे आपको अंदाज़ा होगा कि Git क्या है और कैसे काम करता है।"
section: Getting Started
sectionTitle: "शुरुआत करें"
sectionOrder: 3
order: 3
origin: ai
---

## Git क्या है?

संक्षेप में, Git एक distributed version control system (DVCS) है। इसका मतलब क्या है? Git समय के साथ फ़ाइलों के बदलावों का हिसाब रखता है, और repository के हर clone में प्रोजेक्ट का पूरा इतिहास होता है। इसलिए किसी केंद्रीय server पर निर्भर हुए बिना आप लोकल ही इतिहास देख सकते हैं, commits बना सकते हैं और पुराने बदलाव जाँच सकते हैं। फिर भी GitHub या GitLab जैसी सेवाएँ काम की हैं, क्योंकि वे एक साझी जगह देती हैं जहाँ टीमें repositories प्रकाशित करती हैं, बदलाव साझा करती हैं और एक ही प्रोजेक्ट पर मिलकर काम करती हैं।

## विषय

- [Repository](./repository/)
- [Clone](./clone/)
- [Init](./init/)
- [Worktree](./worktree/)
- [फ़ाइल की स्थितियाँ](./file-states/)
- [Staging area](./staging-area/)
- [Diff](./diff/)
- [Commit](./commit/)
- [इतिहास और HEAD](./history-and-head/)
- [Branch](./branch/)
- [Fetch, pull और push](./fetch-pull-and-push/)
- [Merge](./merge/)
- [Merge conflicts](./merge-conflicts/)
- [Rebase](./rebase/)
- [Cherry-pick](./cherry-pick/)
- [Stash](./stash/)
- [Submodules](./submodules/)

## Git के आम शब्द

| शब्द | मतलब |
| --- | --- |
| [Branch](./branch/) | काम की एक नाम वाली धारा। असल में branch एक खिसकने वाला label है जो उस काम के सबसे नए commit की ओर इशारा करता है। |
| [Cherry-pick](./cherry-pick/) | `git cherry-pick` command किसी मौजूदा commit के बदलाव आपके मौजूदा branch पर नए commit के रूप में लागू करता है, और वह पूरा branch merge नहीं करता जिससे commit आया है। |
| [Checkout](./history-and-head/) | दूसरे branch या commit पर जाने का Git command। Git के पुराने तरीक़ों में `git checkout` से नया branch बनाकर उस पर जाया भी जाता है। |
| [Clone](./clone/) | `git clone` command किसी मौजूदा repository की नई लोकल कॉपी बनाता है, उसके इतिहास और remote की जानकारी के साथ। |
| [Commit](./commit/) | Commit, stage किए हुए बदलावों का repository के इतिहास में सहेजा हुआ snapshot है, जो संदेश और metadata के साथ रखा जाता है। इसे आम तौर पर `git commit` command से बनाया जाता है। |
| Commit hash | वह अनोखी पहचान जो Git हर commit को देता है, जिससे प्रोजेक्ट के इतिहास की एक सटीक जगह बताई जा सके। |
| Credential manager | एक टूल जो authentication की जानकारी, जैसे tokens या passwords, सुरक्षित रखता है और Git के कामों के लिए देता है। |
| [Diff](./diff/) | वह तुलना जो दिखाती है कि किसी फ़ाइल, commit या branch के दो संस्करणों के बीच क्या बदला। Command line पर इसे आम तौर पर `git diff` से देखा जाता है। |
| Fast forward | Merge का वह रूप जिसमें Git को सिर्फ़ branch का pointer आगे बढ़ाना होता है, क्योंकि मिलाने के लिए branch का कोई अलग इतिहास नहीं होता। |
| [Fetch](./fetch-pull-and-push/) | `git fetch` command नए commits और remote branches की जानकारी डाउनलोड करता है, और आपका मौजूदा branch या worktree अपने आप नहीं बदलता। |
| [फ़ाइल की स्थितियाँ](./file-states/) | Git में फ़ाइल की मौजूदा स्थिति, जैसे untracked, modified, staged या पहले से committed। |
| Fork किया हुआ repository | Repository की अलग कॉपी, जो आम तौर पर किसी दूसरे खाते में बनाई जाती है, ताकि मूल से अलग रहकर उस पर काम हो सके। |
| [HEAD](./history-and-head/) | Repository के इतिहास में आपकी मौजूदा जगह के लिए Git का नाम, आम तौर पर वह branch या commit जो अभी checkout किया हुआ है। |
| [इतिहास](./history-and-head/) | Repository में समय के साथ सहेजे गए commits का रिकॉर्ड, जो दिखाता है कि प्रोजेक्ट कैसे बदला। |
| HTTPS | वेब का एक protocol जिससे Git remote repositories से जुड़कर नेटवर्क पर डेटा भेज और पा सकता है। |
| [Init](./init/) | `git init` command किसी directory में नया Git repository बनाता है। |
| Large File Storage | एक extension, जिसे अक्सर Git LFS कहते हैं। यह बड़ी फ़ाइलें Git के आम object storage के बाहर रखता है और repository में सिर्फ़ हल्के संदर्भ छोड़ता है। |
| [लोकल repository](./repository/) | आपके अपने कंप्यूटर पर Git repository की कॉपी, उसके इतिहास, branches और लोकल commits के साथ। |
| [Merge](./merge/) | `git merge` command काम की दूसरी धारा को आपके मौजूदा branch में मिलाता है, fast-forward करके या merge commit बनाकर। |
| [Merge conflict](./merge-conflicts/) | वह स्थिति जब Git दो बदलावों को अपने आप नहीं मिला पाता और अंतिम नतीजा आपको तय करना होता है। |
| Merge commit | वह commit जो Git इतिहास की दो धाराओं को एक करते समय बनाता है, आम तौर पर एक branch को दूसरे में merge करने के बाद। |
| [Pull](./fetch-pull-and-push/) | `git pull` command remote के बदलाव fetch करके और फिर मिलाकर आपके मौजूदा लोकल branch में लाता है। |
| Pull request | किसी branch या fork के बदलावों की समीक्षा करके उन्हें दूसरे साझे branch में merge करने का अनुरोध, जो GitHub जैसी होस्टिंग सेवाओं पर आम है। |
| [Push](./fetch-pull-and-push/) | `git push` command आपके लोकल commits remote repository पर भेजता है ताकि बाक़ी लोग उन्हें वहाँ से ले सकें। |
| [Rebase](./rebase/) | `git rebase` command commits को किसी दूसरे base commit के ऊपर फिर से लागू करता है, जिससे उस branch का इतिहास नए commits के रूप में दोबारा लिखा जाता है। |
| [Repository](./repository/) | पूरा Git प्रोजेक्ट, जिसमें disk पर दिखने वाली working फ़ाइलें और सहेजे हुए बदलावों को दर्ज करने वाला Git इतिहास, दोनों शामिल हैं। |
| [Remote repository](./repository/) | Repository की दूसरी जगह रखी कॉपी, जिससे fetch या pull और जिस पर push किया जाता है। |
| Secure Shell (SSH) | कनेक्शन का एक सुरक्षित तरीक़ा, जिससे Git remote repositories पर authentication और बातचीत कर सकता है, अक्सर SSH keys से। |
| Commits squash करना | कई commits को एक commit में मिलाना, ताकि इतिहास छोटा और साफ़ रहे। |
| Squash merge | Merge का वह तरीक़ा जो branch के सारे बदलाव लेकर लक्ष्य branch पर एक नए commit के रूप में दर्ज करता है। |
| [Staging](./staging-area/) | सारे मौजूदा बदलाव एक साथ commit करने की जगह यह चुनना कि अगले commit में कौन से बदलाव जाएँगे। |
| [Stash](./stash/) | `git stash` command आपके commit न किए हुए बदलाव कुछ समय के लिए रख देता है, ताकि आप दूसरा काम करके उन्हें बाद में लौटा सकें। |
| [Submodule](./submodules/) | एक अलग Git repository जिसे दूसरे repository के अंदर किसी ख़ास commit पर track किया जाता है। |
| Tracking branch | वह लोकल branch जो अपने जैसे remote branch के पीछे चलने के लिए सेट है, जिससे fetch, pull और तुलना आसान होती है। |
| Trunk branch | Repository का मुख्य साझा branch, जिसका नाम अक्सर `main` या `master` होता है और जिसमें प्रोजेक्ट का मुख्य इतिहास रहता है। |
| Upstream | वह remote branch जिसे आपका लोकल branch डिफ़ॉल्ट रूप से track करता है। सेट होने के बाद `git pull` और `git push` जैसे commands आम तौर पर उसी upstream branch को अपने आप इस्तेमाल करते हैं। |
| [Worktree](./worktree/) | Disk पर अभी checkout की हुई फ़ाइलें, जिन्हें आप लोकल देख और बदल सकते हैं। |
