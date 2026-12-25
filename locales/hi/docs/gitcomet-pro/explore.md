---
title: "Explore"
description: "GitComet Pro के Explore workspace में लोकल repository के मंज़ूर remotes के pull requests देखें, filter करें, बनाएँ और merge करें, issues पर काम करें, और workflow runs शुरू करें, उन पर नज़र रखें और उन्हें दोबारा चलाएँ।"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 5
reviewedVersion: "1.1.0"
origin: ai
---

Explore दिखाता है कि खुली हुई repository के लिए होस्टिंग सेवा पर क्या चल रहा है: उसके pull requests, issues और workflow runs। इसे History और Review के बगल के **Explore** टैब से खोलें।

Explore के लिए repository की होस्टिंग सेवा से [कनेक्शन](../forge-connections/) चाहिए, और repository इस डिवाइस पर मंज़ूर होनी चाहिए। तब तक Explore **Repository approval required** दिखाता है, साथ में इसे ठीक करने का बटन।

आपको कौन से काम दिखते हैं, यह डेस्कटॉप ऐप के build और होस्टिंग सेवा के version पर निर्भर करता है। पुराने GitHub Enterprise Server releases और हर सेवा की सुविधाओं के लिए [होस्टिंग सेवाओं की सुविधा तालिका](../forge-support-matrix/) देखें।

## संक्षेप में

Explore **Overview** पर खुलता है, जो लोकल repository के हर मंज़ूर remote के खुले pull requests, issues और runs दिखाता है। Sidebar में **Overview**, फिर **Pull requests**, **Issues** और **Actions** होते हैं, हर एक के साथ उसकी गिनती। GitLab पर ये **Merge requests** और **Pipelines** दिखते हैं।

- Sidebar का **Remotes** हर सूची को **All remotes** से घटाकर एक remote तक सीमित करता है।
- **Saved groups** वह filter सहेजकर रखता है जो आप अक्सर इस्तेमाल करते हैं, जैसे **Opened by me** या **Review requested**। समूह इस repository और खाते के लिए इसी डिवाइस पर रहता है।
- ऊपर का **New** pull request या issue बनाता है।

किसी पंक्ति को चुनकर उसे **Details** पैनल में देखें। पूरा पेज देखने के लिए **Open** चुनें या `Enter` दबाएँ। Back और Forward आपकी खोली हुई सूचियों, खोजों और पेजों के बीच ले जाते हैं, चाहे वे Explore में हों, Review में या History में।

### सूची में खोजना और filter करना

**Search**, या `/`, सूची में लोड हुई पंक्तियों को filter करता है। Command palette का **Search forge** भी उसी field पर ले जाता है। सहेजे हुए समूह में खोज का text हो सकता है, जिसे समर्थन होने पर होस्टिंग सेवा खुद खोजती है।

Pull requests की सूची के ऊपर एक view मेन्यू होता है, जिसमें **Open**, **Yours**, **Review requested**, **Drafts**, **Merged** और **Closed** हैं। **Filters** बटन लोड हुई पंक्तियों को **Author**, **Label**, **Milestone**, **Reviews** और **Assignee** से सीमित करता है, और **Clear filters** उन्हें हटा देता है। कोई filter तभी दिखता है जब होस्टिंग सेवा की सूची में वह जानकारी हो।

लोड हुई पंक्तियों को क्रम में लगाने के लिए कॉलम के शीर्षक पर क्लिक करें। चौड़ाई बदलने के लिए कॉलम का किनारा खींचें, और उसे वापस पहले जैसा करने के लिए किनारे पर डबल-क्लिक करें। **Status** कॉलम कुल में से पास हुए checks से शुरू होता है; अंत में `+` का मतलब है कि और नतीजे अभी आ रहे हैं।

## Pull requests

Pull request के पेज पर **Overview**, **Commits** और **Checks** टैब होते हैं। बदली हुई फ़ाइलें पढ़ने के लिए **Review** चुनें, जो pull request को [Review](../review/) में खोलता है।

Pull request पर कौन से काम उपलब्ध हैं, यह आपकी होस्टिंग सेवा, permissions और pull request की स्थिति पर निर्भर करता है।

- टिप्पणी करना, और मंज़ूरी देना या बदलाव माँगना;
- होस्टिंग सेवा पर उसे merge करना, जहाँ सेवा के ज़रूरी checks और branch नियम फिर भी लागू रहते हैं;
- **Mark pull request ready** या **Convert pull request to draft**, **Close pull request** या **Reopen pull request**, और उसका शीर्षक और विवरण बदलने के लिए **Edit**;
- खोजी जा सकने वाली सूचियों से labels लगाना, assignees बदलना और समीक्षा माँगना;
- **Check out** से pull request को उसके मौजूदा revision पर checkout करना; पहले लोकल बदलावों को commit या stash करें;
- उसे **Open on GitHub**, या आपकी होस्टिंग सेवा के नाम वाले विकल्प से browser में खोलना।

GitHub पर आप किसी टीम से समीक्षा माँग सकते हैं। आपका token टीमें पढ़ सकता हो, तो **Load teams** उनकी सूची दिखाता है; नहीं तो reviewer field में `@organization/team` लिखें।

### Pull request बनाना

**New** → **Create a pull request** से form खुलता है। GitLab पर यह **Create a merge request** दिखता है।

1. **From** और **Into** में branches चुनें। बदली हुई फ़ाइलें form के नीचे दिखती हैं, और किसी एक को चुनने पर उसका diff **Details** में दिखता है।
2. Branch या उसके सबसे नए commits अभी होस्टिंग सेवा पर न हों, तो form में **Push branch** या **Push commits** चुनें।
3. शीर्षक और विवरण लिखें। विवरण में **Write** और **Preview** टैब, formatting के बटन और repository के **Templates** होते हैं।
4. **Open draft pull request** या **Open pull request** चुनें। बटन के बगल का मेन्यू **Draft** और **Ready for review** के बीच बदलता है। जहाँ होस्टिंग सेवा ड्राफ़्ट का समर्थन करती है, वहाँ ड्राफ़्ट ही default है।

AI चालू हो, तो एक ही request शीर्षक और विवरण दोनों का ड्राफ़्ट बना देती है। वह सिर्फ़ खाली fields भरती है। अधूरा pull request sidebar में **Draft** के नीचे तब तक रहता है जब तक आप उसे खोल न दें या हटा न दें।

### Merge के बाद

Merge करने के बाद डायलॉग तब तक खुला रहता है जब तक होस्टिंग सेवा merge की पुष्टि न कर दे। Merge कतार में हो, तो **Check again** दोबारा merge किए बिना नतीजा देखता है।

फिर **Clean up leftovers?** दिखाता है कि pull request के बाद क्या बचा है, हर चीज़ के साथ एक checkbox:

- लोकल branch, और वही branch checkout हो, तो पहले base branch पर जाने का विकल्प;
- remote branch;
- जुड़ा हुआ worktree। Worktree हटाने पर उसका फ़ोल्डर मिट जाता है, ignore की गई फ़ाइलों समेत।

**Delete leftovers** चुनें, या सब कुछ रखने के लिए **Done**। एक सूचना बताती है कि कितनी चीज़ें मिटाई गईं, या कौन सी नहीं मिटाई जा सकीं।

GitHub पर merge हो चुके pull request में **Delete branch** भी मिलता है। पुष्टि के बाद यह होस्टिंग सेवा पर pull request की branch मिटा देता है, और आपकी लोकल branch बनी रहती है। Token को **Contents: Read and write** चाहिए।

## Issues

GitHub, GitLab, Gitea और Forgejo पर **Issues** section में repository के issues दिखते हैं। किसी issue को खोलकर टिप्पणियाँ पढ़ें और जोड़ें, उसे बदलें, उसके labels और assignees बदलें, या उसे बंद करें और फिर से खोलें। **Create issue** नया issue खोलता है।

## विकल्प

**Actions** में runs की सूची होती है, और **Workflows** के नीचे आपकी होस्टिंग सेवा के लिए उपलब्ध workflows। इसके view मेन्यू में **All runs**, **In progress**, **Failed**, **Passed** और **Workflows** हैं। Run खोलकर वे jobs, logs या artifacts देखें जिनका आपका कनेक्शन समर्थन करता है। जब तक run चल रहा है, Explore उस पर नज़र रखता है और उसके ख़त्म होने तक उसे ताज़ा करता रहता है।

ख़त्म हो चुका job अपने पहले विफल या रद्द हुए step पर खुलता है, और बाक़ी steps चुनने पर लोड होते हैं। **Full log** पूरा job दिखाता है। 3.23 से पहले के GitHub Enterprise Server पर Explore इसके बजाय पूरे job का log लोड करता है।

होस्टिंग सेवा के हिसाब से आप किसी run पर **Re-run**, **Re-run failed jobs**, **Re-run job** और **Cancel run** इस्तेमाल कर सकते हैं, और मंज़ूरी का इंतज़ार कर रहे run पर **Approve workflow**।

### Workflow run शुरू करना

1. **Workflows** में कोई workflow चुनें और **Run workflow** चुनें।
2. जिस branch या tag पर चलाना है उसे चुनें और workflow के inputs भरें। Form इन inputs को होस्टिंग सेवा पर उसी ref की workflow फ़ाइल से पढ़ता है, क्योंकि सेवा वही फ़ाइल चलाएगी।
3. पुष्टि करें। GitComet Pro हर run से पहले पूछता है, क्योंकि run को वापस नहीं लिया जा सकता, और वह अपने आप कभी दोबारा कोशिश नहीं करता।

जहाँ GitComet नए run को पहचान पाता है, वहाँ Explore उसे चुनकर उस पर नज़र रखता है। Run form इन पर उपलब्ध है: GitHub, GitLab, Gitea 1.25 से, Forgejo 15 से, Bitbucket Cloud, और YAML pipelines के लिए Azure DevOps। Bitbucket Data Center में build शुरू करने के लिए बाहरी CI सेवा का इस्तेमाल करें।

Workflow फ़ाइल जो configuration कहीं और से include या import करती है, उसे पढ़ा नहीं जाता, और form यह बता देता है।

## Explore क्या कर सकता है, यह आपके token पर निर्भर करता है

Explore उससे ज़्यादा कभी नहीं कर सकता जितनी आपके होस्टिंग सेवा के खाते और उसके credential की अनुमति हो। कोई काम विफल हो या दिखे ही नहीं, तो [होस्टिंग सेवाओं से कनेक्शन](../forge-connections/#forge-setup) में अपनी होस्टिंग सेवा के लिए बताई गई permissions जाँचें।
