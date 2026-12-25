---
title: "होस्टिंग सेवाओं की सुविधा तालिका"
navTitle: "होस्टिंग सेवाओं की सुविधा तालिका"
description: "GitComet Pro डेस्कटॉप ऐप के कामों की होस्टिंग सेवा और server version के हिसाब से तुलना करें, पुरानी self-hosted रिलीज़ समेत।"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 4
origin: ai
---

**GitComet Pro 1.0.5** में हर होस्टिंग सेवा के लिए उपलब्ध कामों की तुलना करें। यह तालिका 25 नवंबर 2026 को जाँची गई थी। **GHE.com** कॉलम Pro 1.0.6 के बारे में है और 8 दिसंबर 2026 को जाँचा गया था: Pro 1.0.5, data residency वाले GitHub Enterprise Cloud से नहीं जुड़ता। **Merge हो चुके pull request की branch हटाना** वाली पंक्ति Pro 1.1.0 के बारे में है। आप GitHub Enterprise Server के साथ Pro 1.0.4 इस्तेमाल करते हों, तो [रिलीज़ की तुलना](#opening-a-private-pull-request-on-github-enterprise-server) देखें।

**1.26+** जैसा link वाला version होस्टिंग सेवा की वह पहली रिलीज़ बताता है जिस पर GitComet वह काम देता है। जानकारी के लिए version पर pointer ले जाएँ या उसे चुनें।

<a href="./forge-support-matrix.csv" download>पूरी तालिका डाउनलोड करें (CSV, अंग्रेज़ी में)</a>। Spreadsheet में शीर्षक वाली पंक्ति और **Area** और **Operation** कॉलम को freeze कर दें।

## ज्ञात समस्याएँ

{% include "forge-support/known-issues.njk" %}

## आम कामों की तुलना

{% include "forge-support/common-operations.njk" %}

## होस्टिंग सेवा के हिसाब से सभी काम

अपनी होस्टिंग सेवा खोलें, फिर सुविधा का क्षेत्र चुनें। "Pull request" में GitLab का merge request भी शामिल है। `github.com` पर GitHub Enterprise Cloud खातों के लिए **GitHub.com** इस्तेमाल करें। `.ghe.com` पर ख़त्म होने वाले enterprise पते के लिए **GHE.com** इस्तेमाल करें, जिसे Pro 1.0.6 या नया version चाहिए। Gitea.com और Codeberg के लिए पहचाना गया Gitea या Forgejo version इस्तेमाल करें।

{% include "forge-support/all-operations.njk" %}

## GitHub Enterprise Server पर private pull request खोलना

**Pro 1.0.4** में Explore pull requests लोड करने से पहले GitHub Enterprise Server (GHES) का version जाँचता है। Pro 1.0.5 तब भी पढ़ने की कोशिश करता है जब Global Settings में version की चेतावनी दिख रही हो। यह तालिका मानकर चलती है कि आपने सही instance जोड़ा है, private repository को इस डिवाइस पर मंज़ूरी दी है और credential को पढ़ने की अनुमति दी है। पूरी तालिका का **3.23.0-rc.1** release candidate के बारे में है। [होस्टिंग सेवा से कनेक्शन का setup](../forge-connections/#approve-repositories) · [Pro 1.0.4 के release notes](https://gitcomet.dev/pro/changelog/#v1.0.4)

{% include "forge-support/private-pull-requests.njk" %}

## खानों को कैसे पढ़ें

{% from "forge-support/macros.njk" import status with context %}

| खाना | मतलब |
| --- | --- |
| {{ status("Yes") }} | GitComet चुने हुए उत्पाद और version के लिए यह काम देता है। आपका लाइसेंस, लोकल repository मंज़ूरी, खाते की पहुँच, token के scopes, repository की settings और pull request या run की स्थिति इस पर असर डाल सकती है। |
| {{ status("No") }} | इस होस्टिंग सेवा और version पर इस build में उस काम के लिए अपनी सुविधा नहीं है। होस्टिंग सेवा फिर भी उसे अपनी वेबसाइट या API से दे सकती है। |
| [1.26+](#from-gitea-1-26) | इस काम के लिए उसी होस्टिंग सेवा की नई रिलीज़ चाहिए। इस उदाहरण में GitComet यह काम Gitea 1.26 से देता है। |
| {{ status("Known issue") }} | GitComet यह काम देता है, लेकिन उसकी request होस्टिंग सेवा के API से मेल नहीं खाती या किसी configure किए हुए server पर विफल हुई। प्रभावित versions और क्या करना है, यह जानने के लिए highlight किया हुआ खाना चुनें। |
| **{{ "Browser" | supportLabel }}** / **{{ "N/A" | supportLabel }}** | "ब्राउज़र" इस काम के लिए होस्टिंग सेवा की वेबसाइट खोलता है। "लागू नहीं" का मतलब है कि वह पंक्ति किसी दूसरे उत्पाद के लिए है, जैसे GitHub की inputs की सीमा। |
| **{{ "Best effort" | supportLabel }}** | GHES का version, Pro 1.0.5 की न्यूनतम सीमा 3.20 से पुराना है या पता नहीं है। GitComet काम करने की कोशिश करता है, और वह सफल होगा या नहीं, यह server तय करता है। इन रिलीज़ के लिए दिए गए modes और सीमाओं पर भी यही शर्त लागू है। |
| **{{ "Adapter only" | supportLabel }}** | GitComet request बना सकता है, लेकिन यह काम देने से पहले Explore को इस pull request के लिए साफ़ अनुमति चाहिए। यहाँ कनेक्शन से वह अनुमति नहीं मिलती। होस्टिंग सेवा की वेबसाइट इस्तेमाल करें। |
| **{{ "If enabled" | supportLabel }}** / **{{ "Licensed feature" | supportLabel }}** | Repository में auto-merge, GitHub merge queue या GitLab merge train, जो भी लागू हो, चालू होना चाहिए। GitComet समीक्षा का उससे जुड़ा फ़ैसला तभी देता है जब GitLab अपनी लाइसेंस वाली सुविधा की पुष्टि भी कर दे। |
| **{{ "Local" | supportLabel }}** / **{{ "Synced" | supportLabel }}** | लोकल ड्राफ़्ट या देखी हुई फ़ाइलों के निशान इसी डिवाइस पर रहते हैं। Sync होने वाले निशान GitHub का देखी हुई फ़ाइलों वाला API इस्तेमाल करते हैं, और server पर ज़रूरी fields न हों, तो प्रगति लोकल रूप से सहेजी जाती है। |
| **{{ "Native review" | supportLabel }}** / **{{ "Draft notes" | supportLabel }}** | सेवा की अपनी अधूरी समीक्षा जमा होने तक होस्टिंग सेवा पर रहती है। GitLab ड्राफ़्ट notes को अलग-अलग तब तक रखता है जब तक आप उन्हें प्रकाशित न करें। |
| **{{ "Server search" | supportLabel }}** / **{{ "Loaded rows" | supportLabel }}** | "Server पर खोज" होस्टिंग सेवा से पूछती है। "लोड की हुई पंक्तियाँ" सिर्फ़ उन नतीजों में खोजता है जो GitComet पहले ही ला चुका है। |
| **{{ "Registered app" | supportLabel }}** / **{{ "Hosted only" | supportLabel }}** | Browser sign-in के लिए डेस्कटॉप build में रजिस्टर किया हुआ ऐप होना चाहिए। Gitea के लिए यह Gitea.com पर और Forgejo के लिए Codeberg पर उपलब्ध है। Self-hosted instances token इस्तेमाल करते हैं। |
| **{{ "Per-PR REST" | supportLabel }}** / **{{ "Batched GraphQL" | supportLabel }}** | GitComet checks का सारांश एक-एक pull request के लिए लाता है, या कई pull requests के लिए एक ही query में। |
| **{{ "Run ID" | supportLabel }}** / **{{ "Run lookup" | supportLabel }}** / **{{ "Server dependent" | supportLabel }}** | GitHub workflow शुरू करने के बाद GitComet लौटाई गई ID से run खोलता है, या नए run को खोजता है। "Server पर निर्भर" का मतलब है कि वह दोनों में से किसी भी जवाब को संभाल लेता है। जिस GHES का version पता न चले, उसके लिए माना जाता है कि वह हाथ से भरे 25 inputs की अनुमति देता है। |
| **{{ "No inputs" | supportLabel }}** / **{{ "YAML only" | supportLabel }}** / **{{ "Project upload" | supportLabel }}** | Bitbucket Cloud के **Run again** को ऐसी पिछली pipeline चाहिए जिसके inputs पता हों और खाली हों। Azure में YAML pipelines ऐप में शुरू होती हैं और classic pipelines के लिए वेबसाइट खुलती है। GitLab प्रोजेक्ट में अपलोड के लिए Markdown reference लौटाता है। |
| **{{ "Needs REST 7.1" | supportLabel }}** | GitComet REST 7.1 requests भेजता है। Microsoft, Azure DevOps Server 2022 के लिए REST 7.0 और Server 2022.1 के लिए 7.1 बताता है। [Microsoft की API version तालिका](https://learn.microsoft.com/en-us/rest/api/azure/devops/#api-and-tfs-version-mapping) |

## होस्टिंग सेवाओं के न्यूनतम version

{% include "forge-support/versions.njk" %}

## Tests में क्या शामिल है

यह तालिका डेस्कटॉप ऐप के कामों के बारे में है। Adapter tests जाँचते हैं कि वह हर उत्पाद और version के लिए कौन से काम बताता है। दूसरे tests जाँचते हैं कि client असमर्थित writes को भेजने से पहले रोक देता है। सिर्फ़ इन जाँचों से यह साबित नहीं होता कि होस्टिंग सेवा कौन से endpoints देती है।

- **GitHub.com.** डेस्कटॉप ऐप के एक असली session में token से जुड़ना और repository की मंज़ूरी जाँची गई। एक असली repository के test में pull requests पढ़ना, ड्राफ़्ट और तैयार स्थिति के बीच बदलना, branch अपडेट करना और merge करना शामिल था। Pro 1.0.5 का CI merge queue की दोनों requests को GitHub के GraphQL schema से भी मिलाता है। Pro 1.0.4 queue छोड़ते समय ग़लत input भेजता है। उस रिलीज़ में queue छोड़ने के लिए pull request को GitHub पर खोलें। [GitHub का dequeue input](https://docs.github.com/en/graphql/reference/pulls#dequeuepullrequestinput)
- **Data residency वाला GitHub Enterprise Cloud (GHE.com).** एक trial enterprise पर, fine-grained token और private repository के साथ, डेस्कटॉप ऐप के एक असली session में ये काम जाँचे गए: token से जुड़ना, repository की मंज़ूरी, pull request, issue और Actions की सूचियाँ, pull request खोलना, और issue बनाना, उस पर टिप्पणी करना, label लगाना, किसी को सौंपना, बंद करना और फिर से खोलना। डेस्कटॉप ऐप के tests इन sessions की recordings दोहराते हैं। Pull request में लिखने वाले काम, workflow runs, logs और artifacts वहाँ नहीं आज़माए गए, और वे खाने GitHub.com के अनुसार हैं। Fine-grained token किसी भी GitHub host पर pull request के check runs नहीं पढ़ सकता। [Token permissions](../forge-connections/github/#token-permissions)
- **GitHub Enterprise Server.** हर रिलीज़ के लिए अलग tests ने REST requests और GraphQL को 3.18, 3.19, 3.20, 3.21, 3.22 और 3.23.0-rc.1 के लिए GitHub के प्रकाशित schemas से मिलाया। Tests में चुने हुए काम शामिल हैं, जिनमें मंज़ूर repository का private pull request पढ़ना भी है। वे mocks पर चलाए गए। Version 3.6 और बिना पहचाने installations के लिए fixtures पर आधारित tests हैं। मिसाल के लिए, GitHub के दस्तावेज़ GHES 3.20 पर merge queue बताते हैं, जबकि GitComet वहाँ queue के controls नहीं देता। [GHES 3.20 merge queues](https://docs.github.com/en/enterprise-server@3.20/repositories/configuring-branches-and-merges-in-your-repository/configuring-pull-request-merges/managing-a-merge-queue)
- **Gitea और Forgejo.** CI डेस्कटॉप adapter को Gitea 1.25.0, 1.26.0 और 1.27.1 और Forgejo 17.0.2 पर चलाता है। वह repositories खोजना, मंज़ूर private pull requests पढ़ना, और issue लिखकर उसे अलग से वापस पढ़ना जाँचता है। Gitea पर वह 1.25.0 में thread सुलझाने की error और दो नई रिलीज़ में स्थिति के दोनों बदलाव भी जाँचता है। सीधे API tests ने दिखाए गए सभी नौ versions पर pull request reactions जोड़ीं और हटाईं, हालाँकि डेस्कटॉप ऐप में reaction का कोई control नहीं है। [Gitea API](https://docs.gitea.com/api/1.27/) · [Forgejo API](https://forgejo.org/docs/latest/user/api/usage/)
- **GitLab और Azure DevOps.** CI GitLab adapter के project खोजने, merge requests की सूची और pipeline jobs की सूची को GitLab 19.5.1 schema से मिलाता है। अलग से किए गए सीधे API tests ने GitLab self-managed और Azure DevOps Services से build artifacts डाउनलोड किए। GitComet दोनों पर artifacts डाउनलोड करने की अपनी सुविधा नहीं देता। असली GitLab server ने अपनी रिलीज़ नहीं बताई। Azure DevOps Server की ज़रूरतें डेस्कटॉप ऐप की requests और Microsoft की version तालिका से ली गई हैं। [GitLab job artifacts API](https://docs.gitlab.com/api/job_artifacts/#download-job-artifacts-by-job-id) · [Azure build artifacts API](https://learn.microsoft.com/en-us/rest/api/azure/devops/build/artifacts/list?view=azure-devops-rest-7.1)
- **Bitbucket.** CI repository खोजने, pull requests की सूची और version के साथ pull request बदलने को Data Center 8.18 और 10.2 के schemas से मिलाता है। अलग mocks ने Cloud की pull request सूची जाँची और Data Center 10.2 में repository बनाने की वह request स्वीकार की जो डेस्कटॉप ऐप नहीं देता। एक असली Cloud repository ने अपने बंद हो चुके issue tracker के लिए HTTP 410 लौटाया, जबकि repository की जानकारी ने 200 लौटाया। [Cloud issue tracker का बंद होना](https://developer.atlassian.com/cloud/bitbucket/changelog/#CHANGE-3401) · [Data Center 10.2 OpenAPI](https://dac-static.atlassian.com/server/bitbucket/10.2.swagger.v3.json)

बाक़ी खाने डेस्कटॉप ऐप के implementation और version की जाँचों के बारे में हैं। Tests में चुनी हुई requests, fixtures और असली installations शामिल हैं। वे यह साबित नहीं करते कि होस्टिंग सेवा हर रिलीज़ पर हर काम का समर्थन करती है या उसे मना करती है।
