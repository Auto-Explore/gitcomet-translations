---
title: "समीक्षा"
description: "GitComet Pro में pull requests, branches और बिना commit किए काम की फ़ाइल-दर-फ़ाइल समीक्षा करें। इनबॉक्स दिखाता है कि आपका इंतज़ार किसे है, निशान आपके पढ़े हुए content को याद रखते हैं, और Finish review आपका फ़ैसला पोस्ट करता है।"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 6
reviewedVersion: "1.1.0"
origin: ai
---

Review में आप GitComet की अपनी फ़ाइल सूची और diff दृश्य में किसी बदलाव को फ़ाइल-दर-फ़ाइल पढ़ सकते हैं, और वह याद रखता है कि आपने क्या पढ़ लिया है। इसे History के बगल के **Review** टैब से खोलें।

Review आपकी लोकल Git repository से बदलाव पढ़ता है। समीक्षा करने से कभी कुछ stage, commit या merge नहीं होता।

## समीक्षा इनबॉक्स

Review एक इनबॉक्स के साथ खुलता है, जिसमें इस repository का वह सब कुछ होता है जिसकी आप समीक्षा कर सकते हैं। Sidebar का **Inbox** समूह सूची को filter करता है:

| Filter | क्या दिखता है |
| --- | --- |
| **Everything** | नीचे की हर पंक्ति। |
| **Your turn** | वे pull requests जिनमें आपसे समीक्षा माँगी गई है, आपकी वे समीक्षाएँ जिनमें नए commits आए हैं, और आपके अपने pull requests जिन्हें आपकी ज़रूरत है, जैसे कोई check fail होने या बदलाव माँगे जाने के बाद। |
| **In progress** | आपकी शुरू की हुई समीक्षाएँ, आपके अपने draft pull requests, और लोकल काम: base branch से आगे की branches, working tree और जुड़े हुए worktrees। |
| **Waiting on others** | बाक़ी सभी खुले pull requests। |

Pull requests लोकल repository के हर उस मंज़ूर remote से आते हैं जिसका [होस्टिंग सेवा से कनेक्शन](../forge-connections/) है। सिर्फ़ एक remote देखने के लिए **All remotes** की जगह उसे चुनें। Merge हो चुके pull requests नहीं दिखते।

**Search reviews**, या `/`, सूची को filter करता है। सूची के ऊपर के दो icon बटन उसे **Needs attention** या **Changed since review** तक सीमित करते हैं। आपके पढ़ने के बाद जिस पंक्ति के pull request या branch में बदलाव आया हो, उसके **Status** कॉलम में **New commits** दिखता है।

किसी पंक्ति को चुनकर उसे **Details** पैनल में देखें, फिर **Start review** या **Resume review** चुनें, या `Enter` दबाएँ।

### किसी और चीज़ की समीक्षा शुरू करना

Sidebar में **Start a review** के नीचे:

- **Working tree**, `HEAD` के मुक़ाबले staged, unstaged और untracked बदलावों की समीक्षा करता है।
- **A branch or range** किसी भी base और head की तुलना करता है। तुलना वहीं से शुरू होती है जहाँ head, base से अलग हुआ था, जैसे pull request में होता है।
- **PR by number**, या `Cmd+K` / `Ctrl+K`, वह pull request खोलता है जो सूची में लोड नहीं हुआ है। GitLab पर यह **MR by number** दिखता है।

## फ़ाइलें पढ़ना और चिह्नित करना

किसी फ़ाइल को चुनकर उसका diff देखें। पढ़ लेने पर हर फ़ाइल को देखी हुई चिह्नित करें। निशान आपके पढ़े हुए content को दर्ज करता है: फ़ाइल बाद में बदल जाए, तो उस पर **Changed since review** दिखता है और उसकी दोबारा समीक्षा करनी होती है।

Diff toolbar में **Scroll through all files** चालू हो, तो Review सभी फ़ाइलों को एक ही scroll होने वाले दृश्य में दिखाता है। हर फ़ाइल के ऊपर एक checkbox होता है जो उसे वहीं चिह्नित कर देता है, और `R` मौजूदा फ़ाइल को बिना scroll किए चिह्नित करता है।

Diff के निचले bar में **Auto-mark** चालू हो, तो फ़ाइल का हर बदलाव देख लेने पर वह देखी हुई चिह्नित हो जाती है। Global Settings → **Code Review** → **Automatically mark viewed files reviewed** तय करता है कि Auto-mark शुरू से चालू रहे या नहीं।

GitHub पर, जिन फ़ाइलों को आप देखी हुई चिह्नित करते हैं वे pull request में भी sync हो जाती हैं। दूसरी होस्टिंग सेवाओं पर निशान इसी डिवाइस पर रहते हैं।

आपके पढ़ते समय author push कर दे, तो एक banner बताता है कि नया revision उपलब्ध है। **Advance** चुनने तक आप वही revision पढ़ते रहते हैं जो आपने खोला था; जो फ़ाइलें नहीं बदलीं उन पर निशान बने रहते हैं।

| Key | काम |
| --- | --- |
| `J` | अगली फ़ाइल |
| `K` | पिछली फ़ाइल |
| `R` | फ़ाइल को देखी हुई चिह्नित करना या निशान हटाना |
| `U` | फ़ाइल को अनदेखी चिह्नित करना |
| `C` | चुनी हुई लाइनों पर टिप्पणी करना |
| `E` | Checks दिखाना |
| `Esc` | इनबॉक्स पर वापस जाना |
| `?` | ये keys दिखाना |

यही काम command palette में **Review:** के नीचे भी हैं। इनबॉक्स में `Up` / `Down` या `K` / `J` पंक्तियों के बीच ले जाते हैं, और `Home` / `End` पहली या आख़िरी पंक्ति पर।

## विवरण के टैब

खुली हुई समीक्षा के लिए **Details** पैनल में ये टैब होते हैं:

- **Context**: बदलाव किस बारे में है और कहाँ से शुरू करें, उससे जुड़ी फ़ाइलें, और चुनी हुई फ़ाइल के owners।
- **Evidence**: pull request के **Checks** और उनके annotations।
- **Impact**: चुनी हुई फ़ाइल के आस-पास का code, जैसे नई calls, उसे call करने वाला code और उससे जुड़े tests।
- **Hotspots**: बदला गया code हाल में कितनी बार बदला है।
- **Discussion**: pull request की टिप्पणियों के threads। टिप्पणियों का जवाब दें, उन्हें resolve करें, बदलें और मिटाएँ, और चुनी हुई लाइनों पर अपनी टिप्पणियाँ जोड़ें। जिन टिप्पणियों की लाइनें बदल गई हैं उन पर **Outdated** लिखा होता है।
- **Activity**: pull request के लिए होस्टिंग सेवा के दूसरे काम, जैसे उसकी सूचनाएँ।

## समीक्षा पूरी करना

**Finish review** चुनें। आख़िरी फ़ाइल को खुद चिह्नित करने पर भी यह खुल जाता है। GitComet Pro दिखाता है कि कितनी फ़ाइलों की समीक्षा बाक़ी है, कितने threads खुले हैं, और वह टिप्पणियों के कितने ड्राफ़्ट पोस्ट करेगा। **Comment**, **Approve** या **Request changes** चुनें, फिर अपनी समीक्षा और टिप्पणियों के ड्राफ़्ट होस्टिंग सेवा पर पोस्ट करने के लिए **Finish review** चुनें।

**Exit review** समीक्षा को बिना फ़ैसले के ख़त्म करता है और कुछ पोस्ट नहीं करता।

Branch, range या बिना commit किए काम के लिए पोस्ट करने को कुछ नहीं होता, इसलिए बटन पर **Record decision** लिखा होता है और फ़ैसला इसी डिवाइस पर रहता है।

पूरा करने के बाद **Discussion** दिखाता है कि समीक्षा कैसे ख़त्म हुई, जैसे **You approved this**, और [Explore](../explore/) में आगे बढ़ने के लिए **Open pull request page** देता है।

## AI के साथ समीक्षा

Pull request पर **Report** टैब में AI रिपोर्ट होती है, जिसमें आपके चुने हुए कोडिंग एजेंट pull request की समीक्षा करते हैं और एक मैनेजर मॉडल उनके जवाबों को निष्कर्षों में मिला देता है। [AI समीक्षा रिपोर्ट](../ai-features/#ai-review-reports) देखें।

## Stacked pull requests

जब pull request किसी stack का हिस्सा हो, तो Review उससे जुड़े pull requests दिखाता है और stack संभालने के काम देता है, जैसे **Rebase stack**, **Merge bottom PR** और **Open next PR**।
