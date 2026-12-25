---
title: "शुरुआत करें"
description: "GitComet में repository खोलें या clone करें, बदलावों की समीक्षा करें, अपना पहला commit stage करें और remote से sync करें। Git, अपनी पहचान और वर्कस्पेस सेट करें।"
section: Getting Started
sectionTitle: "शुरुआत करें"
sectionOrder: 3
order: 1
origin: ai
---

[GitComet इंस्टॉल करने](/installation/) के बाद एक repository खोलें और समीक्षा, stage और commit का एक पूरा चक्र करके देखें।

## Git और अपनी पहचान जाँचें

GitComet को Git 2.53 या उससे नया चाहिए। macOS पर `Cmd+,` या Windows और Linux पर `Ctrl+,` से Global Settings खोलें, फिर मिला हुआ संस्करण और path देखने के लिए **Executables** चुनें। आपकी पसंद का Git ऐप के `PATH` में न हो, तो custom executable चुनें।

Git commits में आपका सेट किया हुआ नाम और ईमेल इस्तेमाल करता है। अगर ये सेट नहीं हैं, तो उस repository के लिए सेट करने को ये commands उसके अंदर चलाएँ:

```bash
git config user.name "Your Name"
git config user.email "you@example.com"
```

सभी repositories में यही पहचान डिफ़ॉल्ट रखनी हो, तो इसकी जगह `git config --global` इस्तेमाल करें।

## Repository खोलें या clone करें

- **मौजूदा repository खोलें:** `Cmd+O` या `Ctrl+O` दबाएँ और उसका फ़ोल्डर चुनें। Repository का फ़ोल्डर GitComet में खींचकर भी छोड़ा जा सकता है।
- **Remote repository clone करें:** **Clone repository** चुनें, फिर remote URL और जगह दें। Clone का dialog प्रगति दिखाता है और उसे रद्द करने देता है।
- **नई repository शुरू करें:** **Initialize repository** चुनें, या [Init](/getting-started/git-concepts/init/) के चरण पूरे करके फ़ोल्डर को GitComet में खोलें।

**Open repository**, **Clone repository** और **Initialize repository** ऐप मेन्यू में और repository टैब के बाद वाले **+** मेन्यू में हैं। ये command palette (`Cmd+P` या `Ctrl+P`) में भी हैं।

अगर आपके terminal में `gitcomet` command उपलब्ध है, तो repository सीधे खोली जा सकती है:

```bash
gitcomet /path/to/repo
```

Linux और macOS पर GitComet की window खुलते ही command पूरा हो जाता है, और terminal बंद करने के बाद भी ऐप चलता रहता है। GitComet को terminal से जुड़ा रखने के लिए, जैसे log देखने या window बंद होने तक script को रोकने के लिए, `--foreground` दें या `GITCOMET_FOREGROUND=1` सेट करें:

```bash
gitcomet --foreground /path/to/repo
```

`git difftool` और `git mergetool` के sessions हमेशा टूल की window बंद होने का इंतज़ार करते हैं।

GitComet repositories को टैब में खोलता है। खुली हुई और हाल में बंद की गई repositories ढूँढने के लिए `Cmd+Shift+O` या `Ctrl+Shift+O` इस्तेमाल करें; सूची में सबसे हाल की 150 repositories रहती हैं।

## वर्कस्पेस और windows

वर्कस्पेस एक window की repositories को एक साथ रखता है। `Cmd+N` या `Ctrl+N` से नई window खोलें, फिर उसमें repositories खोलें। Global Settings → **Workspaces** में सहेजे हुए वर्कस्पेस, उनके नाम, रंग और अलग थीम सँभाली जाती हैं।

वर्कस्पेस में कोई repository खोलते ही वह सहेज लिया जाता है। उसे नाम, title bar का रंग या थीम देने पर वह आख़िरी repository बंद होने के बाद भी बना रहता है।

सहेजा हुआ वर्कस्पेस खोलने के लिए `Cmd+Shift+R` या `Ctrl+Shift+R` दबाएँ। ख़ाली window में वह वहीं खुलता है; वरना GitComet उस वर्कस्पेस की अपनी window सामने लाता है या खोलता है। टैब को नए सिरे से जमाने के लिए repository टैब पर राइट-क्लिक करें, **Move** खोलें और **Move to new window** या कोई नाम वाला वर्कस्पेस चुनें।

एक ही repository के खुले worktrees हर window में एक [टैब समूह](/getting-started/git-concepts/worktree/#worktree-tab-groups) में रहते हैं।

वर्कस्पेस GitComet में प्रोजेक्ट को समूह में रखते हैं। [जुड़ा हुआ worktree](/getting-started/git-concepts/worktree/#linked-worktrees) Git का अलग checkout है; worktrees को भी वर्कस्पेस के टैब में बाक़ी repositories की तरह खोला जा सकता है।

## Repository को नाम दें

GitComet repository को उसके फ़ोल्डर के नाम से दिखाता है। कोई और नाम दिखाने के लिए ऐप मेन्यू में **Repository Settings** चुनें, या repository टैब पर राइट-क्लिक करके **Repository Settings** चुनें। **Repository name** लिखें और **Save** चुनें। फ़ोल्डर के नाम पर लौटने के लिए इसे ख़ाली करके सहेजें।

यह नाम Home, repository चुनने की सूची और टैब समूह के शीर्षक में दिखता है, और उस clone के सभी वर्कस्पेस और जुड़े हुए worktrees में यही रहता है। GitComet यह नाम आपके कंप्यूटर पर रखता है। फ़ोल्डर, Git configuration और remotes जैसे थे वैसे ही रहते हैं। [Repository settings की गाइड](https://github.com/Auto-Explore/GitComet/blob/main/docs/repository-settings.md) देखें।

## ऐप में कहाँ क्या है

| जगह | किस काम के लिए है |
| --- | --- |
| Repository टैब | कोई दूसरा ऐप खोले बिना प्रोजेक्ट बदलना। |
| Sidebar | Branches, remotes, tags, worktrees, submodules, stashes और फ़ाइलें देखना, या किसी एक फ़ाइल का इतिहास देखना। |
| History | किसी commit को चुनकर उसका संदेश और बदली हुई फ़ाइलें देखना। |
| Working copy और stage की हुई फ़ाइलें | मौजूदा बदलाव देखना और चुनना कि अगले commit में क्या जाएगा। |
| Diff पैनल | बदलाव पढ़ना, चुने हुए हिस्से stage करना, फ़ाइल बदलना या conflicts सुलझाना। |
| Terminal | ग्राफ़िकल काम के साथ-साथ repository में shell commands चलाना। |
| Documents | हाल की या अलग फ़ाइलें खोलना, चाहे वे repository के बाहर हों। |

Sidebar के **Tags** सेक्शन में कोई tag चुनें तो उसका commit History में दिखता है। किसी tag पर राइट-क्लिक करके **Focus** चुनें, ताकि [उस tag से पहुँचने वाला इतिहास](/getting-started/git-concepts/history-and-head/#filter-and-inspect-history) दिखे।

Sidebar की किसी पंक्ति पर क्लिक करने से उसके नीचे विवरण और actions खुलते हैं; मेन्यू के लिए hover करने पर दिखने वाला **⋮** बटन इस्तेमाल करें। हर सेक्शन के शीर्षक के मेन्यू में उसमें कुछ जोड़ने वाले actions होते हैं, जैसे **Add worktree**, **Add branch**, **Add remote** और **Stash changes**। Global Settings → **Sidebar** में हर सेक्शन दिखाया या छिपाया जाता है और उनका क्रम तय होता है; **Reset order** डिफ़ॉल्ट क्रम लौटाता है।

**Back** और **Forward** हर window की एक ही timeline पर चलते हैं, जिसमें repository टैब, दृश्य और आपके खोले हुए commits शामिल हैं। लौटने की जगहों की सूची देखने के लिए किसी भी बटन को दबाए रखें या उस पर राइट-क्लिक करें।

Command palette में **Create Branch**, **Fetch All**, **Reload Repository** और **Open Global Settings** जैसे actions भी हैं। फ़ाइलों, commits और branches के context मेन्यू में चुने हुए item के actions मिलते हैं।

## अपना पहला commit बनाएँ

1. अपने रोज़ के एडिटर में कोई फ़ाइल बदलें, या GitComet में working tree की फ़ाइल खोलकर बिल्ट-इन एडिटर के लिए macOS पर `Option+E` या Windows और Linux पर `Alt+E` दबाएँ। एडिटर खुला हो तो `Cmd+S` या `Ctrl+S` से सहेजें।
2. Working copy में बदली हुई फ़ाइल चुनें और उसका diff देखें।
3. फ़ाइल stage करें, या diff के किनारे (gutter) से सिर्फ़ वे hunks या लाइनें stage करें जो साथ की हैं। Working tree के diff में `Space` मौजूदा फ़ाइल को stage या unstage करता है और पास की फ़ाइल पर ले जाता है।
4. Stage किया हुआ diff देखें। Git यही सामग्री commit करेगा; बाद के बिना stage किए बदलाव commit से बाहर रहते हैं।
5. **Summary** लिखें और बदलाव को ज़रूरत हो तो **Description** भी। **Commit** चुनें, या commit को तुरंत प्रकाशित करने के लिए **Commit & Push**। संदेश के बॉक्स में focus होने पर `Cmd+Enter` या `Ctrl+Enter` **Commit** चलाता है और `Cmd+Shift+Enter` या `Ctrl+Shift+Enter` **Commit & Push**, जब ये चालू हों। Commit विफल हो जाए, जैसे pre-commit hook उसे रोक दे, तो GitComet आपका संदेश बचाकर रखता है ताकि समस्या ठीक करके फिर से commit किया जा सके।

### Commit संदेश लिखें

Commit बॉक्स में दो फ़ील्ड हैं: **Summary** और **Description**। Summary में `Tab` या `Enter` दबाने से Description पर जाते हैं, और Description में `Shift+Tab` से वापस। Summary में कई लाइनें paste करने पर पहली लाइन वहीं रहती है और बाक़ी Description की शुरुआत में चली जाती हैं।

फ़ील्ड के नीचे cursor की जगह दिखती है, जैसे **Ln 1, Col 12**। Summary चेतावनी वाले कॉलम (डिफ़ॉल्ट 50) के बाद और Description लाइन की सीमा (डिफ़ॉल्ट 72) के बाद रंग बदलता है। Description में लिखा टेक्स्ट सीमा पर अगली लाइन में चला जाता है; paste किया हुआ टेक्स्ट जैसा का तैसा रहता है। Global Settings → **Change tracking** में दोनों कॉलम और **Wrap commit descriptions as you type** सेट होते हैं।

संदेश के नीचे **Author** में वह नाम और ईमेल दिखता है जो Git commit में दर्ज करेगा। **Set user.name and user.email to commit** का मतलब है कि commit के लिए Git के पास कोई पहचान नहीं है; [Git और अपनी पहचान जाँचें](#check-git-and-your-identity) देखें।

### Amend करना और hooks छोड़ना

Commit संदेश के नीचे के दो checkboxes बटनों का काम बदल देते हैं:

- **Amend previous commit** पिछले commit की जगह stage किए हुए बदलाव और नया संदेश रखता है। दोनों फ़ील्ड में पिछले commit का संदेश आ जाता है, और amend बंद करने पर आपका पहले लिखा हुआ टेक्स्ट लौट आता है। बटन **Amend** और **Amend & Push** बन जाते हैं। जो commit पहले से remote पर है, उसे amend करने पर lease के साथ force push अलग से करना पड़ता है।
- **Skip hooks** repository के `pre-commit` और `commit-msg` hooks चलाए बिना commit करता है, जैसे `git commit --no-verify`। `prepare-commit-msg` और `post-commit` जैसे बाक़ी hooks फिर भी चलते हैं। तब **Commit & Push** `pre-push` hook भी छोड़ देता है। बटन यह चुनाव दिखाते हैं, जैसे **Commit without Hooks** या **Amend & Push without Hooks**।

**Skip hooks** उसी window के बाद वाले commits के लिए भी चालू रहता है, जब तक आप इसे बंद न करें। इसे कभी सहेजा नहीं जाता, इसलिए नई window हमेशा hooks चलाती है। Toolbar का **Push** हमेशा hooks चलाता है।

Git LFS फ़ाइलों की सामग्री अपने `pre-push` hook से अपलोड करता है। जब **Commit & Push** वह hook छोड़ता है और प्रकाशित होने वाले commits में LFS फ़ाइलें हैं, तो GitComet push से पहले ख़ुद `git lfs push` चलाता है। LFS की सामग्री न मिले तो push रुक जाता है, ताकि ऐसे commits प्रकाशित न हों जिनकी फ़ाइलें remote दे ही नहीं सकता।

आंशिक staging, तुलना, preview और blame के लिए [बदलावों की समीक्षा](/getting-started/reviewing-changes/) देखें।

## Remote से sync करें

**Fetch** remote का इतिहास डाउनलोड करता है ताकि आप आने वाले बदलाव देख सकें। **Pull** remote के बदलाव आपकी मौजूदा branch में मिलाता है; GitComet merge, rebase और fast-forward के तरीक़े देता है। **Push** आपके लोकल commits को सेट किए हुए remote पर प्रकाशित करता है।

GitComet आपके Git का authentication सेटअप इस्तेमाल करता है और credentials, SSH passphrase और host की पुष्टि के सवाल ऐप में दिखा सकता है। SSH remotes के लिए [SSH keys](/getting-started/ssh-keys/) और इन कामों के फ़र्क़ के लिए [Fetch, pull और push](/getting-started/git-concepts/fetch-pull-and-push/) देखें।

## इस सेक्शन में

- [बदलावों की समीक्षा](/getting-started/reviewing-changes/)
- [Git की बुनियादी बातें](/getting-started/git-concepts/)
- [SSH keys](/getting-started/ssh-keys/)
- [Git होस्टिंग सेवाओं के लिए SSH keys](/getting-started/ssh-keys-for-git-hosts/)
- [Merge रोकना या वापस लेना](/getting-started/undoing-a-merge/)
