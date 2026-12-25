---
title: "होस्टिंग सेवा से जुड़ना"
navTitle: "होस्टिंग सेवाओं से कनेक्शन"
description: "GitHub, GitLab, Azure DevOps, Bitbucket, Gitea या Forgejo को browser sign-in या token से GitComet Pro से जोड़ें। Hosted और self-hosted, दोनों तरह के servers चलते हैं।"
section: pro-forge-connections
sectionTitle: "होस्टिंग सेवाओं से कनेक्शन"
sectionOrder: 103
order: 1
reviewedVersion: "1.0.0"
origin: ai
---

होस्टिंग सेवा से कनेक्शन बनाने पर GitComet Pro आपकी repositories के pull requests, issues और CI runs पढ़ सकता है और उन पर काम कर सकता है। कनेक्शन डिवाइस पर ही बनते हैं, और उनके credentials आपके ऑपरेटिंग सिस्टम के keychain में रहते हैं। कनेक्शन के बारे में कुछ भी आपके GitComet खाते में नहीं रखा जाता।

## समर्थित होस्टिंग सेवाएँ

| होस्टिंग सेवा | Hosted | Self-hosted |
| --- | --- | --- |
| GitHub | github.com, और `*.ghe.com` पर data residency वाला GitHub Enterprise Cloud ([सेटअप](/gitcomet-pro/forge-connections/github/#connect-to-ghe-com)) | GitHub Enterprise Server ([समर्थित versions](/gitcomet-pro/forge-support-matrix/#opening-a-private-pull-request-on-github-enterprise-server)) |
| GitLab | gitlab.com | GitLab self-managed |
| Azure DevOps | Azure DevOps Services | Azure DevOps Server |
| Bitbucket | Bitbucket Cloud | Bitbucket Data Center |
| Gitea | gitea.com | आपका अपना Gitea server |
| Forgejo | Codeberg | आपका अपना Forgejo server |

कौन सी सुविधाएँ उपलब्ध हैं, यह होस्टिंग सेवा और server के version पर निर्भर करता है। हर version की जानकारी के लिए [होस्टिंग सेवाओं की सुविधा तालिका](/gitcomet-pro/forge-support-matrix/) देखें।

## कनेक्शन बनाना

1. Global Settings → **Forge connections** खोलें और **Create connection** चुनें।
2. होस्टिंग सेवा चुनें।
3. Browser sign-in या **Use a token** चुनें। Self-hosted server के लिए token का इस्तेमाल करें।
4. अपने चुने तरीके के लिए नीचे दिए चरण पूरे करें। कनेक्शन बन जाने पर GitComet वे repositories लोड करता है जो उसे दिखती हैं।
5. जिन [repositories को मंज़ूरी](/pro/forge-connections/approve-repositories/) देनी है, यानी जिन्हें आप इस डिवाइस पर इस्तेमाल करना चाहते हैं, उन्हें चुनें। नए कनेक्शन में शुरू में कोई repository मंज़ूर नहीं होती।

### Browser sign-in

GitHub पर GitComet कुछ भी खोलने से पहले एक code दिखाता है। **Copy code** चुनें, फिर **Open sign-in page** चुनें और वहाँ code लिखें। GitComet के इंतज़ार करने तक code दिखता रहता है; **Cancel** कोशिश रोक देता है।

GitHub का एक्सेस GitComet Pro के GitHub App से मिलता है। Sign in करने के बाद **Choose repositories on GitHub** चुनें, खाता या संगठन और **Only select repositories** चुनें, फिर GitComet में लौटकर **Refresh repositories** चुनें। संगठन में हो सकता है कि पहले किसी owner को इंस्टॉलेशन की मंज़ूरी देनी पड़े।

GitLab.com, Azure DevOps Services, gitea.com और Codeberg आपके browser में सेवा का sign-in पेज खोलते हैं और आपके अनुमति देने पर GitComet में लौट आते हैं। Browser न खुले, तो फिर से **Open sign-in page** चुनें या पता खुद लिखें। Azure DevOps आपके Microsoft के work या school account का इस्तेमाल करता है।

जिस host के लिए browser sign-in उपलब्ध नहीं है, उसके बारे में GitComet बता देता है; तब **Use a token** चुनें।

### Token

**Use a token** चुनें, फिर सेवा की token settings खोलने के लिए **Create token in browser** चुनें, या अपना मौजूदा token पेस्ट करें। सिर्फ़ उतनी ही permissions दें जितनी चाहिए:

| होस्टिंग सेवा | Token |
| --- | --- |
| GitHub | चुनी हुई repositories तक सीमित fine-grained personal access token |
| GitLab | `api` scope वाला API token। Project access token से repository का URL जाँचा जा सकता है। |
| Azure DevOps | आपके इस्तेमाल के कामों के लिए Code और Build permissions वाला personal access token |
| Bitbucket Cloud | Atlassian API token या access token। Basic authentication के साथ इस्तेमाल करने के लिए अपने Atlassian खाते का ईमेल जोड़ें। App passwords नहीं चलते। |
| Bitbucket Data Center | Username और HTTP access token |
| Gitea और Forgejo | Access token |

Self-hosted server के लिए उसका HTTPS पता लिखें, और port या path हो तो उसे भी शामिल करें, जैसे `https://git.example.com:8443/bitbucket`। Azure DevOps के लिए संगठन या collection भी चाहिए, और Bitbucket Cloud के लिए workspace। VPN से पहुँचने वाले servers भी चलते हैं, क्योंकि डेस्कटॉप ऐप उनसे सीधे जुड़ता है।

## कनेक्शन संभालना

Global Settings → **Forge connections** हर कनेक्शन को उसकी होस्टिंग सेवा, खाते, host और स्थिति के साथ दिखाता है।

- **Enabled** कनेक्शन को रोकता या फिर से चालू करता है। इसे बंद करने पर बाकी काम रद्द हो जाता है, पर उसके credentials, मंज़ूरियाँ और लोकल समीक्षाएँ बनी रहती हैं।
- कनेक्शन के context menu या action menu में **Reconnect** फिर से sign in कराता है। दोबारा जुड़ने पर शुरू में कोई repository मंज़ूर नहीं होती।
- **Remove connection** इस डिवाइस से उसके credentials, मंज़ूरियाँ और लोकल समीक्षा का डेटा हटा देता है, जिसमें न भेजे गए ड्राफ़्ट भी शामिल हैं। यह होस्टिंग सेवा पर token को रद्द नहीं करता; वह सेवा की settings में करें।

उसी होस्टिंग सेवा के उसी खाते से दोबारा sign in करने पर उसका मौजूदा कनेक्शन फिर इस्तेमाल होता है। अलग-अलग खाते और hosts अलग ही रहते हैं, और GitComet कभी अपने आप एक खाते से दूसरे पर नहीं जाता।

Linux पर कनेक्शन के लिए खुला हुआ keychain चाहिए जो Secret Service देता हो, जैसे GNOME Keyring। Keychain लॉक हो, तो GitComet कनेक्शन नहीं बना सकता।
