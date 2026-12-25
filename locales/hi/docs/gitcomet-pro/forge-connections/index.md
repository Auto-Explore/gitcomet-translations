---
title: "होस्टिंग सेवाओं से कनेक्शन"
navTitle: "होस्टिंग सेवाओं से कनेक्शन"
description: "GitComet Pro को browser sign-in या personal access token से GitHub, GitLab, Azure DevOps, Bitbucket, Gitea या Forgejo से जोड़ें, और वे repositories मंज़ूर करें जिन्हें होस्टिंग सेवा वाली सुविधाएँ इस डिवाइस पर इस्तेमाल कर सकती हैं।"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 4
origin: ai
---

होस्टिंग सेवा से कनेक्शन GitComet Pro को कोड होस्टिंग सेवा के आपके खाते से जोड़ता है। इसके साथ GitComet Pro आपकी repositories के pull requests, समीक्षा threads और pipeline runs दिखा सकता है, और आप ऐप छोड़े बिना टिप्पणी, vote और merge कर सकते हैं।

GitComet Pro इन होस्टिंग सेवाओं का समर्थन करता है:

| होस्टिंग सेवा | Hosted सेवा | Self-hosted |
| --- | --- | --- |
| GitHub | github.com, और data residency वाला GitHub Enterprise Cloud (`*.ghe.com`) | GitHub Enterprise Server |
| GitLab | gitlab.com | GitLab self-managed |
| Azure DevOps | dev.azure.com | Azure DevOps Server |
| Bitbucket | bitbucket.org | Bitbucket Data Center |
| Gitea और Forgejo | gitea.com, codeberg.org | आपका अपना instance |

किसी ख़ास server version को जाँचने या होस्टिंग सेवाओं के कामों की तुलना करने के लिए [होस्टिंग सेवाओं की सुविधा तालिका](../forge-support-matrix/) देखें।

## कनेक्शन आपके डिवाइस पर ही रहते हैं

GitComet Pro होस्टिंग सेवा से सीधे आपके कंप्यूटर से बात करता है। होस्टिंग सेवा का credential आपके ऑपरेटिंग सिस्टम के keychain में रखा जाता है और GitComet Pro के servers तक कभी नहीं पहुँचता। कनेक्शन डिवाइसों के बीच sync नहीं होते, इसलिए हर कंप्यूटर पर फिर से जोड़ना होता है।

सिर्फ़ कनेक्शन से आपकी repositories GitComet Pro के लिए नहीं खुल जातीं। हर repository को पहले **इस डिवाइस पर मंज़ूरी** देनी होती है। तब तक GitComet Pro होस्टिंग सेवा से उसके बारे में कुछ लोड नहीं करता, चाहे आपका token उसे पढ़ सकता हो। मंज़ूरी सिर्फ़ होस्टिंग सेवा वाली सुविधाओं पर लागू होती है: Git से fetch, pull और push पहले की तरह काम करते हैं।

होस्टिंग सेवा से कनेक्शन खुद Git के लिए इस्तेमाल नहीं होता। SSH से fetch और push करने के लिए [Git होस्टिंग सेवाओं के लिए SSH keys](/getting-started/ssh-keys-for-git-hosts/) में बताए तरीके से अपने होस्टिंग सेवा के खाते में SSH key जोड़ें।

## कनेक्शन बनाना

1. Global Settings (macOS पर `Cmd+,`, Windows और Linux पर `Ctrl+,`) खोलें और **Forge connections** चुनें।
2. **Create connection** चुनें, फिर अपनी होस्टिंग सेवा चुनें।
3. इन दो तरीकों में से किसी एक से जोड़ें:
   - **Browser sign-in:** होस्टिंग सेवा के नाम वाला **Connect** बटन चुनें। GitComet Pro या तो सेवा का sign-in पेज खोलता है या वहाँ भरने के लिए एक code दिखाता है। Browser sign-in सिर्फ़ उन hosted सेवाओं के लिए उपलब्ध है जिनके लिए GitComet Pro का रजिस्टर किया हुआ ऐप है। आपके server के लिए यह उपलब्ध न हो, तो connect बटन बंद रहता है और form में **Browser sign-in is unavailable for this host in this build** लिखा होता है। इसकी जगह token इस्तेमाल करें; token से हर होस्टिंग सेवा जुड़ सकती है।
   - **Token:** **Use a token** चुनें, फिर form भरें। **Create token in browser** आपके लिए होस्टिंग सेवा का token पेज खोलता है। Token paste करें और **Connect with token** चुनें।
4. कनेक्शन सहेजे जाने पर repositories की सूची दिखती है। जिस-जिस repository का इस्तेमाल करना है उसे चुनकर इस डिवाइस पर मंज़ूरी दें।

हर setup form में **Setup guide** बटन होता है, जो इस साइट पर उस होस्टिंग सेवा के निर्देश खोलता है।

### Token form

| Field | क्या भरें |
| --- | --- |
| **Instance URL (HTTPS)** | Hosted सेवा के लिए खाली छोड़ें। Self-hosted server के लिए उसका पता भरें, जैसे `https://git.example.com`। Data residency वाले GitHub Enterprise Cloud के लिए अपने enterprise का पता भरें, जैसे `https://octocorp.ghe.com`। |
| **Organisation or workspace** | सिर्फ़ Azure DevOps और Bitbucket: वह संगठन, collection या workspace जिसमें आपकी repositories हैं। |
| **Email or server username (optional)** | सिर्फ़ Bitbucket। API token के लिए अपने Atlassian खाते का email भरें। ऐसे token के लिए खाली छोड़ें जिसे Bitbucket अकेले ही मान लेता है, जैसे Data Center का HTTP access token। |
| **Personal / API / access token** | आपका बनाया हुआ token। GitLab के लिए इस field का नाम **Personal access token (Legacy token in GitLab)** है। |
| **Repository URL (optional)** | उन tokens के लिए जिनसे उनके मालिक का पता नहीं चलता, जैसे project access token। तब GitComet Pro token को इस repository से जाँचता है। Repository को जाँचने से उसे मंज़ूरी नहीं मिल जाती। |

Token को सिर्फ़ ज़रूरत भर की permissions के साथ बनाएँ। GitComet Pro कुछ भी दिखाए, token अपने scopes की अनुमति से ज़्यादा कभी नहीं कर सकता।

## Repositories को मंज़ूरी देना

किसी कनेक्शन की **Repository access** सूची देखने के लिए उसे खोलें। Repository को मंज़ूरी देने के लिए उसे चुनें, और मंज़ूरी हटाने के लिए दोबारा चुनें। कोई repository न दिखे, तो **Refresh repositories** चुनें, या **Verify repository URL** चुनकर उसका clone URL paste करें।

होस्टिंग सेवा की अपनी permissions और लोकल मंज़ूरी अलग-अलग चीज़ें हैं। सिर्फ़ होस्टिंग सेवा की permission से कोई repository मंज़ूर नहीं होती, और मंज़ूरी से आपको ऐसा कुछ नहीं मिलता जो आपका होस्टिंग सेवा का खाता पहले से न कर सकता हो।

## कनेक्शन को फिर से जोड़ना, बंद करना या हटाना

- **Reconnect** (कनेक्शन के मेन्यू में) credential को बदल देता है। यह तब करें जब token की अवधि ख़त्म हो गई हो या उसे रद्द कर दिया गया हो। फिर से जोड़ने पर कनेक्शन की repository मंज़ूरियाँ मिट जाती हैं, इसलिए उसके बाद repositories को दोबारा मंज़ूरी दें।
- **Enabled** switch कुछ मिटाए बिना कनेक्शन को बंद करता है। जब तक आप उसे फिर से चालू न करें, उसका credential, मंज़ूरियाँ और लोकल समीक्षाएँ बनी रहती हैं।
- **Remove connection** आपके keychain से credential और कनेक्शन की मंज़ूरियाँ मिटा देता है। यह होस्टिंग सेवा पर token को रद्द नहीं करता। अब उसकी ज़रूरत न हो, तो उसे वहाँ भी रद्द करें।

## हर होस्टिंग सेवा का setup

### GitHub

Sign in करने के लिए **Connect GitHub** चुनें। GitComet Pro पहले एक code दिखाता है, और GitHub खोलकर उसे कब भरना है, यह आप तय करते हैं। GitHub App की पहुँच और लोकल मंज़ूरी अलग-अलग हैं: **Choose repositories on GitHub** यह बदलता है कि ऐप किन repositories तक पहुँच सकता है, और हर एक को इस डिवाइस पर मंज़ूरी फिर भी आपको देनी होती है।

Browser sign-in सिर्फ़ github.com के लिए काम करता है। GitHub Enterprise Server और data residency वाला GitHub Enterprise Cloud (GHE.com) हमेशा token से जुड़ते हैं।

Token से जोड़ने पर github.com के लिए **Instance URL** खाली छोड़ें। नहीं तो अपने GitHub Enterprise Server का पता या अपना GHE.com पता भरें, जैसे `https://octocorp.ghe.com`। GHE.com पते के लिए GitComet Pro 1.0.6 या नया version चाहिए।

**Fine-grained personal access token** को ये repository permissions चाहिए:

| Repository permission | Access |
| --- | --- |
| **Contents**, **Pull requests**, **Issues**, **Actions** | **Read and write** |
| **Metadata**, **Commit statuses** | **Read-only** |

GitHub में fine-grained tokens के लिए Checks permission नहीं है। ऐसे token के साथ GitComet Pro pull request के GitHub Actions checks और commit statuses दिखाता है; दूसरे ऐप के checks और checks की annotations के लिए `repo` scope वाला **personal access token (classic)** चाहिए, अगर आपका संगठन या server classic tokens की अनुमति देता हो। दोनों में से किसी भी token के साथ आपके खाते को repository तक पहुँच चाहिए, और आपके संगठन को SSO authorization चाहिए, तो उसे पूरा करना होगा। जुड़ जाने के बाद repository को इस डिवाइस पर मंज़ूरी दें।

पूरे कदम, हर permission किस काम आती है, वैकल्पिक permissions और GHE.com से जुड़ने का तरीका जानने के लिए [GitHub](./github/) देखें। GitHub के निर्देश: [Fine-grained personal access token बनाना](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-fine-grained-personal-access-token) और [GitHub Enterprise Server पर classic personal access token बनाना](https://docs.github.com/en/enterprise-server@3.20/authentication/keeping-your-account-and-data-secure/managing-your-personal-access-tokens#creating-a-personal-access-token-classic)।

### GitLab

gitlab.com पर browser से sign in करने के लिए **Connect GitLab** चुनें। Browser वापस GitComet Pro पर न आ पाए, तो token form का **Use device sign-in** इसकी जगह भरने के लिए एक code दिखाता है।

Token इस्तेमाल करने के लिए `api` scope वाला personal access token बनाएँ। GitLab इसे legacy token कहता है, और form में field का नाम **Personal access token (Legacy token in GitLab)** है। **Create token in browser** GitLab का token पेज खोलता है, जिसमें यह scope पहले से चुना होता है। GitLab self-managed हमेशा token से जुड़ता है। आप **Repository URL** भी भरें, तो project access token भी काम करता है। GitLab के निर्देश: [Personal access tokens](https://docs.gitlab.com/user/profile/personal_access_tokens/) और [Project access tokens](https://docs.gitlab.com/user/project/settings/project_access_tokens/)।

### Azure DevOps

Azure DevOps Services पर, build में रजिस्टर किया हुआ Microsoft ऐप हो, तो work या school account से sign in करने के लिए **Connect Azure DevOps** चुनें। **Use a token** Services पर भी काम करता है, और निजी Microsoft खातों और Azure DevOps Server के लिए ज़रूरी है। [Azure DevOps का setup और token के scopes](./azure-devops/) · [Microsoft की personal access token गाइड](https://learn.microsoft.com/en-us/azure/devops/organizations/accounts/use-personal-access-tokens-to-authenticate)

### Bitbucket

Bitbucket सिर्फ़ token से जुड़ता है। Bitbucket Cloud के लिए **Create token in browser**, फिर **Create API token with scopes** चुनें, ऐप के रूप में **Bitbucket** चुनें, और वे scopes चुनें जो GitComet Pro को चाहिए। साधारण **Create API token** से बने token में scopes नहीं होते और वह Bitbucket के साथ काम नहीं करता। App passwords समर्थित नहीं हैं।

Bitbucket Data Center के लिए अपने server का पता भरें और HTTP access token इस्तेमाल करें। Data Center के tokens से उनके मालिक का पता नहीं चलता, इसलिए **Repository URL** भी भरें।

पूरे कदमों और सटीक scopes के लिए [Bitbucket](./bitbucket/) देखें, और Atlassian के [API token बनाना](https://support.atlassian.com/bitbucket-cloud/docs/create-an-api-token/) और [HTTP access tokens](https://confluence.atlassian.com/bitbucketserver/http-access-tokens-939515499.html) पेज भी देखें।

### Gitea और Forgejo

**Gitea / Forgejo** चुनें, फिर **Gitea.com** या **Codeberg** चुनें, और browser से sign in करें। अपने Gitea या Forgejo server के लिए **Use a token** चुनें, server का पता भरें, और उस server पर **Settings → Applications** में access token बनाएँ। **Repository and Organization Access** में **All** चुनें, **repository** और **issue** को **Read and Write** पर और **user** को **Read** पर सेट करें। **organization: Read and Write** सिर्फ़ तब जोड़ें जब नई repositories को किसी संगठन में प्रकाशित करना हो।

पूरे कदमों और हर permission के काम के लिए [Gitea और Forgejo](./gitea-and-forgejo/) देखें, और Forgejo का [Access token scope](https://forgejo.org/docs/latest/user/authentication/token-scope/) और Codeberg का [Access token बनाना](https://docs.codeberg.org/advanced/access-token/) भी देखें।

## समस्याएँ सुलझाना

**"Browser sign-in is unavailable for this host in this build."** इस build में उस server के लिए रजिस्टर किया हुआ sign-in ऐप नहीं है, इसलिए connect बटन बंद है। Self-hosted servers के लिए हमेशा ऐसा ही होता है। **Use a token** चुनें।

**"This host uses GitHub Enterprise Cloud on GHE.com. … This edition currently has no GitComet forge integration."** GitComet Pro 1.0.5 हर `.ghe.com` पते को मना कर देता था। GitComet Pro 1.0.6 या नए version पर अपडेट करें, जो GHE.com से token के ज़रिए जुड़ता है। [GHE.com से जुड़ना](./github/#connect-to-ghe-com) देखें।

**"Connected, but repositories could not be loaded."** Token मान लिया गया, लेकिन वह repositories की सूची नहीं देख सकता। अक्सर कोई scope छूटा होता है। ऊपर अपनी होस्टिंग सेवा का section जाँचें, फिर **Refresh repositories** चुनें।

**कोई error self-hosted server को अपडेट करने को कहती है।** Gitea और Forgejo के कुछ कामों के लिए Pro 1.0.5 इंस्टॉल किया हुआ version और वह version बताता है जिसमें GitComet उस काम का समर्थन करता है। कोई पुराना GitHub Enterprise Server किसी GraphQL field को न माने, तो संदेश में 3.20 लिखा होता है, यानी वह सबसे पुराना version जिसके साथ GitComet चलता है। समर्थित रिलीज़ के बारे में अपने administrator से पूछें। तब तक आप repository को होस्टिंग सेवा पर खोल सकते हैं। अपडेट के बाद Forge connections में **Refresh repositories** चुनें। [होस्टिंग सेवाओं की सुविधा तालिका](../forge-support-matrix/)

**"Reconnect required."** होस्टिंग सेवा ने सहेजा हुआ credential नहीं माना, अक्सर इसलिए कि token की अवधि ख़त्म हो गई या उसे रद्द कर दिया गया। नया token बनाएँ और कनेक्शन के मेन्यू से **Reconnect** चुनें।

**"This credential belongs to a different connection."** Token ऐसे खाते का है जो पहले से किसी दूसरे कनेक्शन में जुड़ा हुआ है। उसे नए कनेक्शन के रूप में जोड़ें, या उस दूसरे कनेक्शन को फिर से जोड़ें।
