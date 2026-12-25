---
title: "Gitea और Forgejo"
description: "GitComet Pro को browser sign-in या access token से Gitea, Forgejo, Codeberg या अपने server से जोड़ें। इस पेज पर हर सुविधा के लिए ज़रूरी सटीक token permissions और token बनाने की जगह दी गई है।"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 5
origin: ai
---

GitComet Pro **Gitea** और **Forgejo** के साथ काम करता है, जिनमें **gitea.com**, **Codeberg** और आपके अपने servers शामिल हैं। आप pull requests की समीक्षा कर सकते हैं, मंज़ूरी दे सकते हैं या बदलाव माँग सकते हैं, merge कर सकते हैं और labels संभाल सकते हैं। Explore में workflow को खुद शुरू करने की सुविधा Gitea 1.25 या Forgejo 15 से मिलती है। Gitea पर दोबारा चलाने की सुविधा 1.26 से मिलती है। Forgejo पर दोबारा चलाने के लिए run को अपनी होस्टिंग सेवा पर खोलें। [होस्टिंग सेवाओं की सुविधा तालिका](../../forge-support-matrix/)

| आपका server | क्या इस्तेमाल करें |
| --- | --- |
| gitea.com या codeberg.org | Browser sign-in, या access token |
| आपका अपना Gitea या Forgejo server | [Access token](#create-an-access-token) |

## Browser से sign in करना

1. Global Settings (macOS पर `Cmd+,`, Windows और Linux पर `Ctrl+,`) खोलें और **Forge connections** चुनें।
2. **Create connection** चुनें, फिर **Gitea / Forgejo** चुनें।
3. **Gitea.com** या **Codeberg** चुनें, फिर connect बटन चुनें। आपका browser sign-in पेज खोलता है। Sign in करें और GitComet Pro को authorize करें।
4. GitComet Pro पर लौटें। कनेक्शन सहेजा जा चुका है और आपकी repositories की सूची दिखाता है।

gitea.com पर GitComet Pro `read:user`, `read:organization`, `write:repository` और `write:issue` माँगता है। ये नीचे दी गई token permissions हैं, साथ में आपके संगठनों को पढ़ने की अनुमति। Codeberg एक ही बार में पूरे खाते को authorize करता है।

Connect बटन बंद हो और form में **Browser sign-in is unavailable for this host in this build** लिखा हो, तो इस build में उस सेवा के लिए रजिस्टर किया हुआ ऐप नहीं है। इसकी जगह [access token](#create-an-access-token) इस्तेमाल करें।

## Access token बनाना

1. अपने server पर **Settings → Applications** (`https://<server>/user/settings/applications`) खोलें। GitComet Pro में server का पता भर देने के बाद **Create token in browser** यही पेज खोलता है।
2. **Generate New Token** में कोई नाम भरें, जैसे `GitComet Pro`।
3. **Repository and Organization Access** में **All (public, private, and limited)** चुनें। **Public only** के साथ token आपकी या आपके संगठनों की private repositories नहीं देख सकता।
4. अगले section की permissions सेट करें। बाक़ी हर पंक्ति को **No Access** पर रहने दें।
5. **Generate Token** चुनें, फिर token को तुरंत copy करें। Server उसे सिर्फ़ एक बार दिखाता है।

पेज पर **You must select at least one permission to create a token** लिखा हो, तो अभी कोई भी पंक्ति **No Access** से ऊपर सेट नहीं है।

### Token permissions

| Permission | Access | GitComet Pro इसे किस लिए इस्तेमाल करता है |
| --- | --- | --- |
| **repository** | **Read and Write** | Repositories की सूची देखना, और pull requests, फ़ाइलें, commits, branches, tags और commit statuses पढ़ना। Write access में pull requests बनाना, बदलना और merge करना, समीक्षाएँ जमा करना और dismiss करना, reviewers से समीक्षा माँगना, और आपके version में उपलब्ध Actions के काम शामिल हैं। |
| **issue** | **Read and Write** | Issues, pull request की बातचीत, timelines और labels पढ़ना। Write access में टिप्पणियाँ, labels, subscriptions और, समर्थित versions पर, attachments शामिल हैं। Gitea pull request की बातचीत को issue मानता है, इसलिए **repository** के साथ यह भी चाहिए। |
| **user** | **Read** | जुड़ते समय यह पहचानना कि token किस खाते का है, और आपकी अपनी टिप्पणियों और समीक्षाओं पर निशान लगाना। |

एक और permission सिर्फ़ ज़रूरत होने पर जोड़ें:

- **organization: Read and Write**: लोकल repository को किसी संगठन की नई repository के रूप में प्रकाशित करना। अपने खाते में प्रकाशित करने के लिए इसकी ज़रूरत नहीं है।

कम सुविधाएँ चाहिए, तो और कम permissions चुनें:

- **सिर्फ़ देखना:** **repository: Read**, **issue: Read** और **user: Read**। आप pull requests, बातचीत और Actions runs देख सकते हैं, लेकिन कुछ भी बदलने वाला हर काम server की permission error के साथ विफल हो जाता है।

GitComet Pro **activitypub**, **misc**, **notification** या **package** इस्तेमाल नहीं करता। उन्हें **No Access** पर रहने दें।

Token से आपको server पर अपनी permissions से ज़्यादा कभी नहीं मिलता। आप browser में किसी pull request को merge नहीं कर सकते, तो **repository: Read and Write** वाला token भी आपको ऐसा नहीं करने देगा।

हर permission में क्या शामिल है, यह जानने के लिए Forgejo का [Access token scope](https://forgejo.org/docs/latest/user/authentication/token-scope/) और Codeberg का [Access token बनाना](https://docs.codeberg.org/advanced/access-token/) देखें।

## Token से जुड़ना

1. **Forge connections** में **Create connection** चुनें, फिर **Gitea / Forgejo**, फिर **Use a token**।
2. Form भरें:
   - **Instance URL (HTTPS):** आपके server का पता, जैसे `https://git.example.com`। Hosted सेवाओं के लिए `https://gitea.com` या `https://codeberg.org` भरें।
   - **Personal / API / access token:** token paste करें।
   - **Repository URL (optional):** खाली छोड़ें।
3. **Connect with token** चुनें।

GitComet Pro server से यह पूछकर token जाँचता है कि वह किसका है, फिर उसे आपके ऑपरेटिंग सिस्टम के keychain में सहेजता है। Token आपके server को भेजे जाने के अलावा कभी आपके डिवाइस से बाहर नहीं जाता।

कनेक्शन सहेजे जाने पर उसकी **Repository access** सूची आपकी repositories दिखाती है। GitComet Pro में जिस-जिस repository का इस्तेमाल करना है उसे चुनकर इस डिवाइस पर मंज़ूरी दें।

## Token की अवधि ख़त्म होने या उसके मिटाए जाने पर

Server मिटाए गए token को नहीं मानता, और कनेक्शन पर **Reconnect required** दिखता है। इसे ठीक करने के लिए:

1. उन्हीं permissions के साथ नया token बनाएँ।
2. GitComet Pro में कनेक्शन का मेन्यू खोलें और **Reconnect** चुनें।
3. **Use a token** चुनें, नया token paste करें, और **Reconnect with token** चुनें।
4. अपनी repositories को दोबारा मंज़ूरी दें। फिर से जोड़ने पर मंज़ूरियाँ मिट जाती हैं।

## समस्याएँ सुलझाना

**Token तुरंत अस्वीकार हो जाता है।** जाँचें कि **user**, **Read** पर सेट है। इसके बिना GitComet Pro token के मालिक को नहीं पहचान सकता।

**"Connected, but repositories could not be loaded."** Token के पास **repository** की पहुँच नहीं है। **repository** को **Read** या उससे ऊपर सेट करें, फिर **Refresh repositories** चुनें।

**Private repositories नहीं दिखतीं।** Token **Public only** के साथ बनाया गया था। **All (public, private, and limited)** के साथ नया token बनाएँ और फिर से जोड़ें।

**Pull requests लोड होते हैं, लेकिन बातचीत खाली है या टिप्पणी नहीं हो पाती।** Token में **issue** नहीं है, या वह **Read** पर है जबकि टिप्पणी के लिए **Read and Write** चाहिए।

**Merge, समीक्षा या workflow चलाना विफल होता है।** Token के पास सिर्फ़ **repository: Read** है। **Read and Write** के साथ नया token बनाएँ और फिर से जोड़ें।

**किसी संगठन में प्रकाशित करना विफल होता है।** Token को **organization: Read and Write** चाहिए, और आपके खाते को उस संगठन में repositories बनाने की अनुमति चाहिए।
