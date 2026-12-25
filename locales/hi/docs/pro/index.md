---
title: "GitComet Pro"
navTitle: "संक्षेप में"
description: "GitComet Pro, GitComet में क्या जोड़ता है, उसे क्या चाहिए और शुरुआत कहाँ से करें। छह होस्टिंग सेवाओं के pull requests की समीक्षा और मंज़ूरी सीधे डेस्कटॉप से।"
section: pro-overview
sectionTitle: "संक्षेप में"
sectionOrder: 101
order: 1
reviewedVersion: "1.1.0"
origin: ai
---

GitComet Pro, GitComet का सशुल्क संस्करण है। यह वही डेस्कटॉप Git client है, जिसमें pull request की समीक्षा, होस्टिंग सेवाओं के workspace और वैकल्पिक AI जुड़ते हैं। [ओपन सोर्स संस्करण के दस्तावेज़ों](/) की हर बात Pro पर भी लागू होती है; इन पेजों में सिर्फ़ वही है जो Pro जोड़ता है।

## Pro क्या जोड़ता है

- **Review** किसी pull request, लोकल branch, working tree या जुड़े हुए worktree को आपके लोकल Git से पढ़कर एक ही स्क्रीन पर दिखाता है। आप फ़ाइलों को देखी हुई चिह्नित करते हैं, लाइनों पर टिप्पणी करते हैं और अंत में फ़ैसला देते हैं, जो होस्टिंग सेवा पर पोस्ट होता है। [समीक्षा इनबॉक्स](/pro/review/) देखें।
- **Explore** हर मंज़ूर remote के pull requests, issues और CI runs की सूची दिखाता है, और जहाँ होस्टिंग सेवा में सुविधा हो, वहाँ merge, auto-merge, merge queue और दोबारा चलाने के विकल्प देता है। [Checks और merge](/pro/review/checks-and-merging/) देखें।
- **Forge connections** से GitHub, GitLab, Azure DevOps, Bitbucket, Gitea और Forgejo जोड़े जाते हैं, चाहे होस्टेड हों या self-hosted। एक साथ कई खाते जोड़े जा सकते हैं। [होस्टिंग सेवा से जुड़ना](/pro/forge-connections/) देखें।
- **कोडिंग एजेंट**, जिन्हें आप पहले से चलाते हैं, जैसे Claude Code, Codex, OpenCode और Copilot CLI, आपके इतिहास के बगल में sessions के रूप में दिखते हैं।
- **वैकल्पिक AI**, आपके अपने प्रोवाइडर के साथ: commit संदेश के ड्राफ़्ट, Review में व्याख्या, pull requests पर AI की समीक्षा रिपोर्ट और merge conflicts में मदद। जब तक आप चालू न करें, AI बंद रहता है। [क्या भेजा जाता है और AI बंद करना](/pro/ai/) देखें।

## Pro को क्या चाहिए

- GitComet Pro का खाता और लाइसेंस। खाता सिर्फ़ sign-in, लाइसेंस और अपडेट के लिए इस्तेमाल होता है; [इस डिवाइस पर सक्रिय करना](/pro/get-started/activate/) देखें।
- वही Git 2.53 या उससे नया संस्करण, जो मुफ़्त संस्करण को चाहिए।
- होस्टिंग सेवा वाली सुविधाओं के लिए उस सेवा का खाता। Credentials डिवाइस पर ऑपरेटिंग सिस्टम के keychain में रहते हैं।

आपकी repositories, pull requests, टिप्पणियाँ और होस्टिंग सेवा के tokens कभी GitComet के servers से होकर नहीं जाते। डेस्कटॉप ऐप आपकी होस्टिंग सेवा से सीधे बात करता है।

## यहाँ से शुरू करें

1. [GitComet Pro इंस्टॉल करना](/pro/get-started/install/)
2. [इस डिवाइस पर सक्रिय करना](/pro/get-started/activate/)
3. [होस्टिंग सेवा से जुड़ना](/pro/forge-connections/) और [repositories को मंज़ूरी देना](/pro/forge-connections/approve-repositories/)
4. [Pull request की समीक्षा करना](/pro/review/review-a-pull-request/)

हर संस्करण के release notes [GitComet Pro के changelog](https://gitcomet.dev/pro/changelog/) में हैं।

[GitComet Pro का reference](/gitcomet-pro/) प्रोजेक्ट और प्रोफ़ाइल, single sign-on, गोपनीयता और सहायता, और [होस्टिंग सेवाओं की सुविधा तालिका](/gitcomet-pro/forge-support-matrix/) के बारे में है।
