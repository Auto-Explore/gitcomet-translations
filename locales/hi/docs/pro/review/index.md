---
title: "समीक्षा इनबॉक्स"
navTitle: "समीक्षा"
description: "GitComet Pro में Review खोलें और देखें कि कौन से pull requests आपका इंतज़ार कर रहे हैं, आपने कौन सी समीक्षाएँ शुरू की हैं, और किन लोकल branches और worktrees की समीक्षा की जा सकती है।"
section: pro-review
sectionTitle: "समीक्षा"
sectionOrder: 104
order: 1
reviewedVersion: "1.1.0"
origin: ai
---

Review, repository के action bar में History के बगल का एक दृश्य है। यह समीक्षा इनबॉक्स के साथ खुलता है: इस repository में वह सब कुछ जिसकी आप समीक्षा कर सकते हैं।

## इनबॉक्स में क्या दिखता है

Sidebar का **Inbox** समूह सूची को filter करता है।

- **Your turn**: वे pull requests जिनमें आपसे समीक्षा माँगी गई है, आपकी वे समीक्षाएँ जिनमें नए commits आए हैं, और आपके अपने pull requests जिन्हें आपकी ज़रूरत है, जैसे कोई check fail होने या बदलाव माँगे जाने के बाद।
- **In progress**: आपकी शुरू की हुई समीक्षाएँ, आपके अपने draft pull requests और लोकल काम। लोकल काम में base branch से आगे की हर branch, working tree और हर जुड़ा हुआ worktree शामिल है।
- **Waiting on others**: बाक़ी सभी खुले pull requests।
- **Everything**: ऊपर का सब कुछ।

Pull requests इस लोकल repository के हर मंज़ूर remote से आते हैं, इसलिए उन्हें दिखाने के लिए इनबॉक्स को [होस्टिंग सेवा से कनेक्शन](/pro/forge-connections/) और [मंज़ूर की हुई repository](/pro/forge-connections/approve-repositories/) चाहिए। सिर्फ़ एक remote देखने के लिए **All remotes** की जगह उसे चुनें।

हर पंक्ति में **Status**, **Checks** और **Last activity** दिखते हैं। आपके पढ़ने के बाद जिस pull request या branch में बदलाव आया हो, उसकी समीक्षा पर **New commits** दिखता है। सूची में खोजने के लिए `/` दबाएँ।

समीक्षा के लिए कुछ न हो, तो इनबॉक्स में **Nothing new to review** लिखा होता है।

## समीक्षा खोलना

किसी पंक्ति को चुनकर उसे विवरण पैनल में देखें। **Start review** चुनें, या पहले से शुरू की हुई समीक्षा के लिए **Resume review**, या `Enter` दबाएँ।

## जो सूची में नहीं है, उसकी समीक्षा करना

Sidebar में **Start a review** के नीचे:

- **Working tree**, `HEAD` के मुक़ाबले staged, unstaged और untracked बदलावों की समीक्षा करता है।
- **A branch or range** आपके चुने हुए base और head की तुलना करता है। तुलना वहीं से शुरू होती है जहाँ head, base से अलग हुआ था, जैसे pull request में होता है।
- **PR by number**, या `Cmd+K` / `Ctrl+K`, वह pull request खोलता है जो सूची में लोड नहीं हुआ है।

## होस्टिंग सेवा के बिना समीक्षा

Branches, worktrees और ranges की समीक्षा भी pull requests की तरह ही होती है: आप फ़ाइलों को चिह्नित करते हैं, नोट्स लिखते हैं और अंत में फ़ैसला करते हैं। होस्टिंग सेवा न हो, तो टिप्पणियाँ डिवाइस पर नोट्स के रूप में रहती हैं और **Record decision** आपके पढ़े हुए content के साथ फ़ैसला सहेजता है। कहीं कुछ नहीं भेजा जाता।

## आगे

- [Pull request की समीक्षा करना](/pro/review/review-a-pull-request/)
- [टिप्पणियाँ, ड्राफ़्ट और threads](/pro/review/comments/)
- [मंज़ूरी देना या बदलाव माँगना](/pro/review/verdicts/)
- [Checks और merge](/pro/review/checks-and-merging/)
