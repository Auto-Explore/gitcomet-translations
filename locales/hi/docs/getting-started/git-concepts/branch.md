---
title: "Branch"
description: "समझें कि Git branches क्या हैं, वे कैसे आगे बढ़ती हैं और लोकल और remote branch की tracking कैसे काम करती है। Branch को checkout किए बिना अपडेट या push करें, और GitComet में Git Flow का इस्तेमाल करें।"
section: Getting Started
sectionTitle: "शुरुआत करें"
reviewedVersion: "0.4.0"
sectionOrder: 3
order: 12
origin: ai
---

Branch (ब्रांच) किसी [repository](../repository/) में विकास की एक नाम वाली दिशा है। व्यवहार में, branch एक लेबल है जो किसी commit की ओर इशारा करता है। उस branch पर नए commits जोड़ने पर लेबल भी उनके साथ आगे बढ़ता है।

Branches, Git के मुख्य विचारों में से एक हैं, क्योंकि इनसे आप एक बदलाव पर काम करते हुए दूसरे को छेड़ते नहीं हैं। स्थिर साझा काम आम तौर पर `main` पर रहता है, जबकि नए फ़ीचर `feature/login` पर और bug fixes `fix/startup-crash` पर हो सकते हैं। हर branch उस काम को commit इतिहास में अपनी जगह देती है।

## Branches क्यों होती हैं

Branches से ये काम आसान हो जाते हैं:

- फ़ीचर, सुधार या प्रयोगों पर अलग-अलग काम करना
- अधूरे काम को स्थिर कोड से अलग रखना
- साथ मिलकर काम करना, बिना इसके कि सब लोग सीधे इतिहास की एक ही धारा में commit करें
- साझा branch में merge होने से पहले बदलावों की समीक्षा करना

Branches न हों, तो हर बदलाव को एक ही लगातार इतिहास में होना पड़ेगा। इसे सँभालना जल्दी ही मुश्किल हो जाता है, खासकर जब एक ही repository में कई लोग काम कर रहे हों।

## Branch को कैसे समझें

Branch को एक ऐसा नाम समझें जो आगे बढ़ सकता है और किसी काम के सबसे नए commit से जुड़ा रहता है।

```text
A --- B --- C  main
            ^
            HEAD
```

इस उदाहरण में `main`, commit `C` की ओर इशारा करता है, और `HEAD` दिखाता है कि अभी `main` branch checkout की हुई है।

मौजूदा branch पर नया commit जोड़ने पर भी यही होता है। जैसे, अगर `main` अभी commit `A` की ओर इशारा करता है और आप उसके ऊपर नया commit `B` बनाते हैं, तो:

- `A`, `B` का parent commit है
- `B` वह नया commit बनता है जिसकी ओर branch `main` इशारा करती है
- `HEAD`, `main` के साथ आगे बढ़ता है और अब `B` की ओर इशारा करता है

```text
Before:

A  main
^
HEAD

After committing B on main:

A --- B  main
      ^
      HEAD
```

जैसे:

1. आप `main` पर शुरू करते हैं।
2. आप `feature/login` नाम की नई branch बनाते हैं।
3. शुरू में दोनों branch नाम एक ही commit की ओर इशारा करते हैं।
4. आप `feature/login` पर दो नए commits करते हैं।
5. `feature/login` उन नए commits तक आगे बढ़ती है, जबकि `main` वहीं रहती है जहाँ थी।

```text
Before new work:

A --- B  main, feature/login

After two commits on feature/login:

A --- B  main
       \
        C --- D  feature/login
                 ^
                 HEAD
```

इसी वजह से Git में branches हल्की होती हैं। Branch बनाने पर Git पूरी repository की कॉपी नहीं बनाता। असल में वह उसी commit graph में एक और pointer बनाता है।

## मौजूदा branch

किसी भी समय आप आम तौर पर एक मौजूदा branch पर काम करते हैं। नए commits उसी branch में जुड़ते हैं।

जब आप एक branch से दूसरी पर जाते हैं, तो Git आपके worktree को checkout की गई branch के मुताबिक बदल देता है। इसलिए branch बदलने पर लोकल रूप से दिखने वाली फ़ाइलें बदल सकती हैं।

```text
HEAD -> main

or after switching:

HEAD -> feature/login
```

मौजूदा branch और `HEAD` का संबंध [इतिहास और HEAD](../history-and-head/) में समझाया गया है। संक्षेप में, `HEAD` आम तौर पर उस branch की ओर इशारा करता है जो अभी checkout की हुई है।

## Branches बनाना और बदलना

एक आम workflow ऐसा होता है:

1. `main` जैसी किसी branch से शुरू करें।
2. जो काम आप करने जा रहे हैं, उसके लिए नई branch बनाएँ।
3. अपने बदलाव उस branch पर commit करें।
4. बाद में टीम के workflow के हिसाब से उस काम को merge या rebase करें।

Branch बनाने पर वह मौजूदा commit से शुरू होती है, जब तक आप कोई और जगह साफ़ तौर पर न चुनें। यह शुरुआती जगह अहम है, क्योंकि इसी से तय होता है कि आपकी branch किस इतिहास से शुरू होगी।

Branch बदलने से आपके commits नहीं हटते। इससे सिर्फ़ विकास की वह दिशा बदलती है जिसे आप देख रहे हैं और आगे बढ़ा रहे हैं। अगर Git branch बदलने से रोकता है, तो आम तौर पर इसलिए कि commit न किए गए बदलाव मिट जाते। पहले उन्हें commit या stash करना होगा, या हटाना होगा।

## Clone के बाद की branches

जब आप किसी repository को [clone](../clone/) करते हैं, तो Git आपकी मशीन पर उसके इतिहास की लोकल कॉपी बनाता है और काम करने के लिए एक branch checkout करता है।

सामान्य clone में:

- आपको एक मौजूदा लोकल branch मिलती है, अक्सर `main`
- Git remote repository की branches की जानकारी भी दर्ज करता है
- उस remote का नाम आम तौर पर `origin` होता है

यानी clone के बाद आप हमेशा के लिए एक ही branch तक सीमित नहीं रहते। आपको शुरुआत के लिए एक लोकल branch मिलती है और repository की बाकी branches तक पहुँच भी।

## लोकल branches

लोकल branch वह branch है जो repository की आपकी कॉपी में मौजूद है।

यह वह branch है:

- जिस पर आप काम बदलते समय जाते हैं
- जिस पर आप अपनी मशीन पर सीधे commit करते हैं
- जिसे आप फ़ीचर, सुधार या प्रयोगों के लोकल काम के लिए इस्तेमाल करते हैं

अगर आप `feature/login` लोकल रूप से बनाते हैं, तो वह branch तब तक सिर्फ़ आपकी मशीन पर रहती है जब तक आप उसे किसी remote repository पर push न करें।

## Remote branches और tracking

GitHub जैसी सेवा पर साझा की गई repositories में remote branches भी होती हैं। Git के रोज़ के इस्तेमाल में वे आम तौर पर `origin/main` या `origin/feature/login` जैसे नामों से दिखती हैं।

इन नामों से ऐसे सवालों के जवाब मिलते हैं:

- remote पर कौन सी branch मौजूद है
- आपकी लोकल branch आगे है या पीछे
- आपका अगला push या pull कहाँ होगा

Tracking branch वह लोकल branch है जिसे किसी remote की branch के साथ चलने के लिए सेट किया गया है। जैसे, आपकी लोकल `main` branch, `origin/main` को track कर सकती है।

```text
Local repository           Remote repository

main  ------------------>  origin/main
feature/login ---------->  origin/feature/login
experiment                 (no remote branch yet)
```

ऊपर के तीर tracking का संबंध दिखाते हैं, पूरी repository की कॉपियाँ नहीं।

जब लोकल branch किसी remote branch को track करती है, तो Git जानता है कि:

- `git pull` को उस remote branch के बदलाव आपकी लोकल branch में लाने हैं
- `git push` को आपके लोकल commits उस remote branch पर भेजने हैं
- आगे और पीछे की गिनती उसी remote branch से तुलना करके होनी चाहिए

पहले सेटअप के बाद Git का रोज़ का काम जो अपने आप चलता हुआ लगता है, उसकी एक वजह यही tracking संबंध है।

## लोकल branch और tracking branch

ये शब्द आपस में जुड़े हैं, लेकिन इनका मतलब एक नहीं है:

- लोकल branch आपकी लोकल repository की कोई भी branch है।
- Tracking branch वह लोकल branch है जिसके लिए एक upstream remote branch सेट की गई है।

इसका मतलब है:

- हर tracking branch एक लोकल branch है
- हर लोकल branch, tracking branch नहीं होती

जैसे, आप प्रयोग के लिए ऐसी पूरी तरह लोकल branch बना सकते हैं जो किसी को track नहीं करती, या ऐसी branch बना सकते हैं जो खास तौर पर `origin/feature/login` के साथ चलने के लिए हो।

यह पेज मुख्य रूप से branch के मॉडल के बारे में है। नेटवर्क वाले हिस्से के लिए [Repository](../repository/) और [Fetch, pull और push](../fetch-pull-and-push/) देखें।

## GitComet में branches

GitComet में branch की जानकारी से कुछ अहम सवालों के जवाब जल्दी मिल जाते हैं:

- आप अभी किस branch पर हैं
- आप काम की मुख्य दिशा देख रहे हैं या कोई अलग branch
- आपके मौजूदा काम का बाकी branches और साझा इतिहास से क्या संबंध है
- आपकी लोकल branch किसी remote branch से जुड़ी है या नहीं

यह फ़र्क अहम है, क्योंकि Git के कई काम मौजूदा branch पर निर्भर करते हैं। Commits, pulls, pushes, merges और rebases, सब किसी खास branch के संदर्भ में होते हैं।

### Checkout किए बिना branch को अपडेट या push करना

मौजूदा branch को छोड़कर किसी दूसरी लोकल branch पर राइट-क्लिक करें और **Update or push** खोलें:

| काम | यह क्या करता है |
| --- | --- |
| **Fast-forward to upstream** | Branch को पिछले fetch के समय वाले upstream तक आगे बढ़ाता है। |
| **Fetch and fast-forward** | सिर्फ़ वही upstream branch fetch करता है, फिर branch को उस तक आगे बढ़ाता है। |
| **Push branch** | Branch के commits उसके upstream पर push करता है। Upstream न हो, तो एक dialog में remote और branch पूछी जाती है। |
| **Set upstream branch** या **Change upstream branch** | Branch को किसी remote branch से जोड़ता है। |

दोनों अपडेट सिर्फ़ fast-forward करते हैं, इसलिए वे कभी merge commit नहीं बनाते और लोकल commits नहीं हटाते। अगर branch किसी जुड़े हुए worktree में checkout की हुई है, तो वह उसी worktree में अपडेट होती है, और उसमें commit न किए गए बदलाव नहीं होने चाहिए। Command palette में **Fetch and Fast-Forward Branch** और **Push Branch** मिलते हैं।

किसी दूसरी branch को मौजूदा branch में लाने के लिए उस branch के मेन्यू में **Pull into current** का इस्तेमाल करें; [Fetch, pull और push](../fetch-pull-and-push/#pull-from-another-branch) देखें।

### Branch हटाना

जब Git किसी branch को हटाने से मना करता है, जैसे इसलिए कि वह merge नहीं हुई है, तो **Delete branch anyway?** शीर्षक वाली सूचना में force वाला command दिखता है और **Delete anyway** और **Cancel** के विकल्प मिलते हैं।

### Git Flow

GitComet, Git Flow को खुद चलाता है। कुछ भी इंस्टॉल नहीं करना पड़ता, और यह उन repositories पर भी काम करता है जिन्हें git-flow AVH, git-flow-next या Sourcetree ने सेट किया है।

1. **Repository Settings** → **Git Flow** खोलें, **Classic**, **GitHub flow** या **GitLab flow** जैसा कोई preset चुनें, branches देख लें और **Set up** चुनें।
2. Branch को शुरू, पूरा या अपडेट करने के लिए action bar में **Git Flow** के बैज का इस्तेमाल करें। बैज के मेन्यू में सुझाया गया अगला काम सबसे ऊपर रहता है। macOS पर `Cmd+Option+F` या Windows और Linux पर `Shift+Alt+F` से भी यही मेन्यू खुलता है।

हर command पहले fetch करता है और चलने से पहले conflicts का preview दिखाता है। Branch को पूरा करने पर merge, tag, push और branch हटाना, सब एक ही कदम में हो सकता है। अगर conflict की वजह से command रुक जाए, तो action bar में **Continue** और **Abort** मिलते हैं। पूरा करने के बाद **Undo** तब तक मिलता है जब तक कुछ push न हुआ हो और कोई worktree न हटा हो।

Presets, branch के प्रकार, hooks और साझा `.gitflow` फ़ाइल के लिए [Git Flow गाइड](https://github.com/Auto-Explore/GitComet/blob/main/docs/git-flow.md) देखें।
