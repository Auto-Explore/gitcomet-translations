---
title: "GitHub"
description: "GitComet Pro को github.com, data residency वाले GitHub Enterprise Cloud (GHE.com) या GitHub Enterprise Server से जोड़ें। इस पेज पर हर सुविधा के लिए ज़रूरी fine-grained token permissions और GHE.com पते का रूप बताया गया है।"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 2
origin: ai
---

GitComet Pro **github.com**, **data residency वाले GitHub Enterprise Cloud** (ऐसा पता जो `.ghe.com` पर ख़त्म होता है) और **GitHub Enterprise Server** के साथ काम करता है। आपके पास इनमें से कौन सा है, उसी से तय होता है कि आप कैसे जुड़ेंगे:

| आपका GitHub | उसका पता | क्या इस्तेमाल करें |
| --- | --- | --- |
| github.com, वहाँ host किए गए Enterprise Cloud संगठनों समेत | `github.com` | Browser sign-in, या [personal access token](#create-a-fine-grained-token) |
| Data residency वाला GitHub Enterprise Cloud (GHE.com) | `SUBDOMAIN.ghe.com`, जैसे `octocorp.ghe.com` | [Personal access token](#connect-to-ghe-com)। GitComet Pro 1.0.6 या नया version चाहिए। |
| GitHub Enterprise Server | आपके server का अपना पता | Personal access token। [समर्थित versions](../../forge-support-matrix/#opening-a-private-pull-request-on-github-enterprise-server) देखें। |

पता नहीं कि आपके पास कौन सा है? Browser में किसी repository का पता देखें। वह `https://github.com/` से शुरू होता हो, तो github.com इस्तेमाल करें, चाहे आपकी कंपनी GitHub Enterprise के लिए भुगतान करती हो। वह `.ghe.com` पर ख़त्म होता हो, तो [GHE.com से जुड़ना](#connect-to-ghe-com) के कदम अपनाएँ।

## Browser से sign in करना

Browser sign-in सिर्फ़ github.com के लिए काम करता है।

1. Global Settings (macOS पर `Cmd+,`, Windows और Linux पर `Ctrl+,`) खोलें और **Forge connections** चुनें।
2. **Create connection** चुनें, फिर **GitHub**, फिर **Connect GitHub**।
3. GitComet Pro एक code दिखाता है। तैयार होने पर GitHub खोलें, code भरें, और GitComet Pro को authorize करें।
4. GitComet Pro पर लौटें। कनेक्शन सहेजा जा चुका है और आपकी repositories की सूची दिखाता है।

GitHub App की पहुँच और लोकल मंज़ूरी अलग-अलग हैं। **Choose repositories on GitHub** यह बदलता है कि ऐप किन repositories तक पहुँच सकता है, और हर एक को इस डिवाइस पर मंज़ूरी फिर भी आपको देनी होती है।

## Fine-grained token बनाना

Fine-grained personal access token आपकी चुनी हुई repositories और permissions तक सीमित होता है। GitComet Pro इसके साथ github.com, GHE.com और GitHub Enterprise Server की उन रिलीज़ पर काम करता है जिनमें यह उपलब्ध है।

1. GitComet Pro में **Create connection** चुनें, फिर **GitHub**, फिर **Use a token**। GHE.com या GitHub Enterprise Server के लिए पहले **Instance URL (HTTPS)** में अपना पता भरें।
2. **Create token in browser** चुनें। उसी पते पर GitHub का **New fine-grained personal access token** पेज खुलता है। आप अपनी GitHub profile की तस्वीर से भी वहाँ पहुँच सकते हैं: **Settings → Developer settings → Personal access tokens → Fine-grained tokens**।
3. कोई नाम भरें, जैसे `GitComet Pro`, और expiration तय करें।
4. **Resource owner** में वह खाता या संगठन चुनें जो repositories का मालिक है। Fine-grained token एक ही owner की repositories तक पहुँचता है। संगठन यह शर्त रख सकता है कि token के काम करने से पहले कोई owner उसे मंज़ूरी दे।
5. **Repository access** में **All repositories** या **Only select repositories** चुनें।
6. **Permissions → Repository permissions** में अगले section की permissions सेट करें। बाक़ी हर पंक्ति को **No access** पर रहने दें।
7. **Generate token** चुनें, फिर token को तुरंत copy करें। GitHub उसे सिर्फ़ एक बार दिखाता है।

### Token permissions

| Repository permission | Access | GitComet Pro इसे किस लिए इस्तेमाल करता है |
| --- | --- | --- |
| **Metadata** | **Read-only** | आपकी repositories की सूची देखना और उनकी settings पढ़ना। GitHub इसे आपके लिए खुद चुन देता है। |
| **Contents** | **Read and write** | फ़ाइलें, commits, branches और diff पढ़ना। Write access में merge करना, pull request की branch अपडेट करना, सुझाया गया बदलाव लागू करना, और merge हो चुके pull request की branch मिटाना शामिल है। |
| **Pull requests** | **Read and write** | Pull requests, समीक्षाओं और समीक्षा threads की सूची देखना और उन्हें खोलना। Write access में pull requests बनाना और बदलना, टिप्पणियाँ, समीक्षाएँ, labels और reviewers के अनुरोध शामिल हैं। |
| **Issues** | **Read and write** | Issues, labels और assignees की सूची देखना और उन्हें खोलना। Write access में issues बनाना, बदलना और बंद करना, और टिप्पणियाँ, labels और assignees शामिल हैं। |
| **Actions** | **Read and write** | Workflows, runs, jobs, logs और artifacts की सूची देखना। Write access में runs शुरू करना, दोबारा चलाना और रद्द करना शामिल है। |
| **Commit statuses** | **Read-only** | वे statuses दिखाना जो दूसरी सेवाएँ pull request के commits पर बताती हैं। |

एक और permission सिर्फ़ ज़रूरत होने पर जोड़ें:

- **Workflows: Read and write**: तब चाहिए जब GitComet Pro से किया गया आपका बदलाव `.github/workflows` की किसी फ़ाइल को छूता हो, जैसे किसी workflow पर सुझाया गया बदलाव लागू करना। इसके बिना GitHub ऐसे बदलाव मना कर देता है।
- **Administration: Read-only**: reviewers से समीक्षा माँगते समय repository की टीमें दिखाना। इसके बिना भी आप टीम का नाम खुद भर सकते हैं।
- **Administration: Read and write**: साथ ही लोकल repository को GitHub पर नई repository के रूप में प्रकाशित करना।

कम सुविधाएँ चाहिए, तो और कम permissions चुनें:

- **सिर्फ़ देखना:** **Contents**, **Pull requests**, **Issues** और **Actions** को **Read-only** पर सेट करें। आप pull requests, issues और runs देख सकते हैं, लेकिन कुछ भी बदलने वाला हर काम GitHub की permission error के साथ विफल हो जाता है।

Token से आपको GitHub पर अपनी permissions से ज़्यादा कभी नहीं मिलता। आप browser में किसी pull request को merge नहीं कर सकते, तो **Contents: Read and write** वाला token भी आपको ऐसा नहीं करने देगा।

### Fine-grained token के साथ checks

GitHub fine-grained personal access tokens के लिए **Checks** permission नहीं देता, इसलिए check run माँगने वाले fine-grained token को मना कर देता है। GitComet Pro 1.0.6 और नए version इसकी जगह pull request के checks **Actions** permission से पढ़ते हैं:

- **GitHub Actions के jobs** **Checks** टैब पर अपनी स्थिति, अवधि और logs के साथ दिखते हैं, ठीक वैसे ही जैसे किसी भी दूसरे token के साथ।
- **Commit statuses** हमेशा की तरह दिखते हैं।
- **दूसरे GitHub Apps के checks**, जैसे code scanning या deployment सेवा के, सूची में नहीं आ सकते। Pull request में ऐसे checks हों, तो **Checks** टैब यह बता देता है।
- Review में **checks की annotations** उपलब्ध नहीं हैं।

आपको दूसरे ऐप के checks या annotations चाहिए, तो [classic token](#use-a-classic-token) से जुड़ें।

Fine-grained token के साथ GitComet Pro 1.0.5 और पुराने version **Checks** टैब पर error दिखाते हैं।

## Classic token इस्तेमाल करना

**Personal access token (classic)** वहाँ काम करता है जहाँ आपका संगठन या enterprise classic tokens की अनुमति देता है। **Settings → Developer settings → Personal access tokens → Tokens (classic)** में इन scopes के साथ एक token बनाएँ:

| दायरा | GitComet Pro इसे किस लिए इस्तेमाल करता है |
| --- | --- |
| `repo` | [Permissions तालिका](#token-permissions) की हर चीज़, check runs समेत, हर उस repository के लिए जिस तक आपका खाता पहुँच सकता है। |
| `workflow` | `.github/workflows` की फ़ाइलें बदलना। इसे सिर्फ़ ज़रूरत होने पर जोड़ें। |

आपका संगठन SAML single sign-on इस्तेमाल करता हो, तो GitHub पर token के बगल में **Configure SSO** चुनें और उसे संगठन के लिए authorize करें। जब तक ऐसा न करें, GitHub उस संगठन की repositories को token से छिपाए रखता है।

## Token से जुड़ना

1. **Forge connections** में **Create connection** चुनें, फिर **GitHub**, फिर **Use a token**।
2. Form भरें:
   - **Instance URL (HTTPS):** github.com के लिए खाली छोड़ें। GHE.com के लिए अपने enterprise का पता भरें, जैसे `https://octocorp.ghe.com`। GitHub Enterprise Server के लिए अपने server का पता भरें।
   - **Personal / API / access token:** token paste करें।
   - **Repository URL (optional):** खाली छोड़ें।
3. **Connect with token** चुनें।

GitComet Pro GitHub से यह पूछकर token जाँचता है कि वह किसका है, फिर उसे आपके ऑपरेटिंग सिस्टम के keychain में सहेजता है। Token GitHub को भेजे जाने के अलावा कभी आपके डिवाइस से बाहर नहीं जाता।

कनेक्शन सहेजे जाने पर उसकी **Repository access** सूची आपकी repositories दिखाती है। GitComet Pro में जिस-जिस repository का इस्तेमाल करना है उसे चुनकर इस डिवाइस पर मंज़ूरी दें।

## GHE.com से जुड़ना

Data residency वाला GitHub Enterprise Cloud आपके enterprise को उसका अपना पता देता है, `SUBDOMAIN.ghe.com`। GitComet Pro 1.0.6 और नए version उससे token के ज़रिए जुड़ते हैं।

1. Browser में `https://SUBDOMAIN.ghe.com` पर अपने enterprise में sign in करें।
2. वहाँ [fine-grained token बनाएँ](#create-a-fine-grained-token), या [classic token](#use-a-classic-token)। github.com का token GHE.com पर काम नहीं करता: ये दो अलग सेवाएँ हैं और इनके खाते भी अलग हैं।
3. [Token से जुड़ें](#connect-with-the-token), और **Instance URL (HTTPS)** में `https://SUBDOMAIN.ghe.com` भरें। वही पता भरें जो browser में दिखता है, बिना किसी path के। GitComet Pro API को `api.SUBDOMAIN.ghe.com` पर खुद ढूँढ लेता है।

GHE.com पर क्या अलग है:

- **Browser sign-in उपलब्ध नहीं है।** Connect बटन बंद रहता है और form में **Browser sign-in is unavailable for this host in this build** लिखा होता है। Token इस्तेमाल करें।
- **खाते आपका enterprise संभालता है।** आपके username में आपके enterprise का छोटा code होता है, जैसे `mona_octocorp`। आप उन्हीं repositories तक पहुँच सकते हैं जो आपका enterprise उस खाते को देता है।
- **GitHub के अपने pull request stacks** सिर्फ़ github.com पर पढ़े जाते हैं।
- बाक़ी सब कुछ [होस्टिंग सेवाओं की सुविधा तालिका](../../forge-support-matrix/) के **GitHub.com** कॉलम के अनुसार है।

आपका network सिर्फ़ सूची में दिए hosts की अनुमति देता हो, तो GitComet Pro को HTTPS से `SUBDOMAIN.ghe.com` और `api.SUBDOMAIN.ghe.com` तक पहुँच चाहिए।

इनमें से किसी बात का खुद Git पर असर नहीं पड़ता। GHE.com की repository को clone, fetch और push करने में आपके Git credentials या SSH key इस्तेमाल होते हैं, चाहे होस्टिंग सेवा से कनेक्शन हो या न हो।

## Token की अवधि ख़त्म होने या उसके रद्द होने पर

GitHub ऐसे token को नहीं मानता जिसकी अवधि ख़त्म हो गई हो या जिसे रद्द कर दिया गया हो, और कनेक्शन पर **Reconnect required** दिखता है। इसे ठीक करने के लिए:

1. उन्हीं permissions के साथ नया token बनाएँ, या GitHub पर पुराने token के बगल में **Regenerate token** चुनें।
2. GitComet Pro में कनेक्शन का मेन्यू खोलें और **Reconnect** चुनें।
3. **Use a token** चुनें, नया token paste करें, और **Reconnect with token** चुनें।
4. अपनी repositories को दोबारा मंज़ूरी दें। फिर से जोड़ने पर मंज़ूरियाँ मिट जाती हैं।

## समस्याएँ सुलझाना

**"This host uses GitHub Enterprise Cloud on GHE.com. … This edition currently has no GitComet forge integration."** GitComet Pro 1.0.5 हर `.ghe.com` पते को मना कर देता था, 1.0.4 से बने कनेक्शनों को भी। GitComet Pro 1.0.6 या नए version पर अपडेट करें। पहले से सहेजा हुआ कनेक्शन फिर से जोड़े बिना दोबारा काम करने लगता है।

**Token तुरंत अस्वीकार हो जाता है।** जाँचें कि token उसी पते पर बनाया गया था जो आपने भरा है। github.com का token GHE.com या GitHub Enterprise Server पर काम नहीं करता, और इसका उलटा भी सही है।

**कोई repository सूची में नहीं है।** Fine-grained token सिर्फ़ अपने **Resource owner** की वही repositories दिखाता है जिन्हें आपने **Repository access** में चुना था। GitHub पर token बदलें, फिर **Refresh repositories** चुनें। Owner कोई संगठन हो, तो हो सकता है कि संगठन के किसी owner को अभी token को मंज़ूरी देनी हो। Classic token को अपने संगठन के single sign-on के लिए authorize करें।

**Checks टैब कहता है कि कुछ checks नहीं दिखाए गए।** GitHub में fine-grained tokens के लिए Checks permission नहीं है, इसलिए GitHub Actions के अलावा दूसरे ऐप के checks सूची में नहीं आ सकते। [Fine-grained token के साथ checks](#checks-with-a-fine-grained-token) देखें।

**Checks टैब पर Actions का नाम लेने वाली permission error दिखती है।** Token में **Actions: Read-only** या उससे ऊपर की permission नहीं है। GitHub पर token बदलकर उसे जोड़ें। फिर से जोड़ने की ज़रूरत नहीं है।

**Pull requests लोड होते हैं, लेकिन टिप्पणी करना, label लगाना या नया बनाना विफल होता है।** Token में **Pull requests** या **Issues**, **Read-only** पर है। उन्हें **Read and write** पर सेट करें।

**Merge करना या branch अपडेट करना विफल होता है।** Token को **Contents: Read and write** चाहिए, और आपके खाते को GitHub पर वही काम करने की अनुमति चाहिए।

**Run शुरू करना, दोबारा चलाना या रद्द करना विफल होता है।** Token को **Actions: Read and write** चाहिए।

**Workflow फ़ाइल का बदलाव मना कर दिया जाता है।** Fine-grained token में **Workflows: Read and write** जोड़ें, या classic token में `workflow` scope।

**Error में server के version का ज़िक्र है।** GitHub Enterprise Server की पुरानी रिलीज़ में वह सब नहीं है जो GitComet Pro माँगता है। [होस्टिंग सेवाओं की सुविधा तालिका](../../forge-support-matrix/) देखें।
