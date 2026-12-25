---
title: "मंज़ूरी देना या बदलाव माँगना"
navTitle: "मंज़ूरी देना और बदलाव माँगना"
description: "GitComet Pro में Comment, Approve या Request changes के साथ समीक्षा पूरी करें, और देखें कि हर होस्टिंग सेवा कौन से फ़ैसले स्वीकार करती है।"
section: pro-review
sectionTitle: "समीक्षा"
sectionOrder: 104
order: 4
reviewedVersion: "1.1.0"
origin: ai
---

Pull request पढ़ लेने के बाद समीक्षा पूरी करें, ताकि आपका फ़ैसला, सारांश और सभी ड्राफ़्ट एक ही समीक्षा के रूप में होस्टिंग सेवा को भेजे जाएँ।

## समीक्षा पूरी करना

1. ऊपर के हिस्से में **Finish review** चुनें। आख़िरी फ़ाइल को ख़ुद चिह्नित करने पर भी यह खुलता है।
2. सारांश देखें: कितनी फ़ाइलें अभी देखी नहीं गईं, कितने threads खुले हैं, और कितनी draft टिप्पणियाँ पोस्ट होंगी।
3. फ़ैसला चुनें: **Comment**, **Approve** या **Request changes**। सिर्फ़ वही फ़ैसले दिखते हैं जिन्हें होस्टिंग सेवा इस pull request के लिए स्वीकार करती है।
4. चाहें तो सारांश लिखें।
5. **Finish review** चुनें। फ़ैसला, सारांश और आपके ड्राफ़्ट होस्टिंग सेवा पर पोस्ट हो जाते हैं।

फ़ैसला उसी revision पर लागू होता है जिसे आप पढ़ रहे हैं। भेजने से कभी merge नहीं होता; [Checks और merge](/pro/review/checks-and-merging/) देखें।

**Exit review** समीक्षा को बिना फ़ैसले के ख़त्म करता है और कुछ पोस्ट नहीं करता।

पूरा करने के बाद **Discussion** टैब में समीक्षा का नतीजा दिखता है, जैसे **You approved this** या **You asked for changes**। **Open pull request page** pull request को Explore में खोलता है, जहाँ आप उसे merge कर सकते हैं।

फ़ैसला बदलने के लिए समीक्षा को किसी दूसरे फ़ैसले के साथ फिर से पूरा करें।

## होस्टिंग सेवा के हिसाब से फ़ैसले

किस संस्करण में क्या चलता है, इसके लिए [होस्टिंग सेवाओं की सुविधा तालिका](/gitcomet-pro/forge-support-matrix/) देखें।

| होस्टिंग सेवा | उपलब्ध फ़ैसले |
| --- | --- |
| GitHub और GitHub Enterprise | Comment, Approve, Request changes |
| GitLab | Comment, Approve। GitLab 18.11 और उसके बाद के संस्करणों पर Request changes भी। |
| Azure DevOps | Comment, Approve |
| Bitbucket Cloud | Comment, Approve, Request changes |
| Bitbucket Data Center | Comment, Approve, Request changes, जो **Needs work** के रूप में दर्ज होता है |
| Gitea और Forgejo | Comment, Approve, Request changes |

GitHub पर pull request का लेखक उस पर सिर्फ़ टिप्पणी कर सकता है, और draft pull request भी सिर्फ़ टिप्पणियाँ लेता है। दोनों स्थितियों में GitComet सिर्फ़ **Comment** देता है। वह आपको कनेक्शन के होस्टिंग खाते से पहचानता है, कनेक्शन के label से नहीं।

## होस्टिंग सेवा के बिना

Branch, worktree या range को भेजने के लिए कोई होस्टिंग सेवा नहीं होती। **Finish review** तीनों फ़ैसले देता है और **Record decision** आपके पढ़े हुए content के साथ फ़ैसला डिवाइस पर रखता है।
