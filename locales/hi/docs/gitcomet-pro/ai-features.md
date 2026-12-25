---
title: "AI सुविधाएँ"
description: "GitComet Pro की वैकल्पिक AI सुविधाएँ चालू करें, लोकल मॉडल, API endpoint या कोडिंग एजेंट के CLI को प्रोवाइडर चुनें, और AI से commit संदेश, व्याख्याएँ, AI नोट, AI समीक्षा रिपोर्ट, merge conflict में मदद और कोडिंग एजेंट के sessions की स्थिति इस्तेमाल करें।"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 7
reviewedVersion: "1.1.0"
origin: ai
---

GitComet Pro की AI सुविधाएँ वैकल्पिक हैं और **default रूप से बंद** रहती हैं। जब तक आप उन्हें चालू करके कोई प्रोवाइडर सेट न करें, AI से जुड़ा कुछ नहीं चलता और कहीं कुछ नहीं भेजा जाता। AI को request भेजने वाले हर काम पर AI का निशान होता है, ताकि आप उसे बाक़ी ऐप से अलग पहचान सकें।

## AI चालू करना और प्रोवाइडर चुनना

1. Global Settings (macOS पर `Cmd+,`, Windows और Linux पर `Ctrl+,`) खोलें और **AI Providers** चुनें।
2. **AI features** चालू करें।
3. किसी प्रोवाइडर का tile चुनें, उसकी settings भरें और **Save** चुनें। **Test connection** प्रोवाइडर को एक छोटी test request भेजता है।

| प्रोवाइडर | क्या इस्तेमाल करता है |
| --- | --- |
| **Local model** | इसी कंप्यूटर का model server। Requests इसी कंप्यूटर पर रहती हैं। |
| **OpenAI compatible** | OpenAI format समझने वाला कोई भी API। उसका **Endpoint** (base URL, जहाँ ज़रूरी हो वहाँ `/v1` के साथ), **Model name** और **API key** भरें। |
| **Anthropic Messages** | Anthropic का Messages API, आपकी अपनी API key के साथ। |
| **Claude Code CLI**, **Codex CLI**, **OpenCode CLI**, **GitHub Copilot CLI** | इस कंप्यूटर पर इंस्टॉल कोडिंग एजेंट का CLI, आपके अपने sign-in के साथ। GitComet Pro उसे आपके `PATH` में ढूँढता है; कोई दूसरा इस्तेमाल करने के लिए **Binary path** भरें। |

हर प्रोवाइडर का अपना switch है। कई चालू हों, तो requests उसे जाती हैं जिस पर **Default** लिखा है; उसे बदलने के लिए **Make default** चुनें। पेज के ऊपर की **Network** पंक्ति हमेशा बताती है कि requests कहाँ जाती हैं, जैसे **Requests stay on this machine**, या **Requests go to** और host का नाम।

API keys आपके ऑपरेटिंग सिस्टम के keychain में रखी जाती हैं, GitComet Pro की settings फ़ाइल में कभी नहीं। **Remove** प्रोवाइडर और उसकी सहेजी हुई key दोनों मिटा देता है।

**AI features** बंद करने पर AI के सारे रास्ते एक साथ रुक जाते हैं और AI वाले हिस्से खाली रहते हैं।

### Windows पर CLI प्रोवाइडर

Windows पर npm से इंस्टॉल किया गया CLI अपनी `.cmd` फ़ाइल से शुरू होता है। GitComet Pro कोई CLI शुरू न कर पाए, तो उसकी `.exe` या `.cmd` फ़ाइल का path **Binary path** में भरें।

## AI से commit संदेश

Staged बदलाव हों, तो commit box में **Previous commit messages** के बगल का AI बटन चुनें। GitComet Pro staged बदलावों के लिए संदेश लिखकर commit box में डाल देता है, जहाँ आप commit करने से पहले उसे बदल सकते हैं।

## किसी बदलाव की व्याख्या

History में किसी फ़ाइल का बदलाव खोलें, फिर command palette से **Explain this change** चलाएँ, या macOS पर `Cmd+Option+E` और Windows व Linux पर `Ctrl+Alt+E` दबाएँ। व्याख्या sidebar के **AI** टैब में दिखती है।

**Annotate this change** चुने हुए commit या आपके working tree के बदलावों के हर hunk पर एक छोटा नोट माँगता है, हर एक के जोखिम के स्तर के साथ। किसी नोट को चुनने पर उसकी फ़ाइल diff में खुलती है। नोट बताते हैं कि मॉडल ने बदलाव को कैसे समझा, वे फ़ैसला नहीं हैं।

## AI से merge conflicts सुलझाना

Conflicts की वजह से merge रुक जाए, तो History में **Abort merge** के बगल में **Resolve using AI** दिखता है। इसके लिए CLI प्रोवाइडरों में से कोई एक चाहिए; सिर्फ़ model endpoint फ़ाइलें नहीं बदल सकता।

1. GitComet पहले वह सुलझाता है जो सुरक्षित रूप से सुलझ सकता है, और पूरी तरह सुलझी हुई फ़ाइलों को stage करता है।
2. फिर GitComet Pro आपकी working copy में CLI को एजेंट के रूप में शुरू करता है, और उसे बचे हुए conflicts, दोनों branches का सारांश और आपके जोड़े हुए instructions देता है।
3. खुलने वाले पैनल में बातचीत पर नज़र रखें। काम चलते समय आप मॉडल, effort और access का स्तर बदल सकते हैं।

| Access | एजेंट क्या कर सकता है |
| --- | --- |
| **Sandboxed** | फ़ाइलें बदलना और commands चलाना। GitComet Pro history बदलने वाले Git commands को मना कर देता है। |
| **Ask first** | हर command और हर बदलाव आपकी मंज़ूरी का इंतज़ार करता है। |
| **Full access** (default) | वह सब जिसकी अनुमति CLI खुद देता है। GitComet Pro history की रक्षा नहीं करता। |

GitComet Pro एजेंट की सुलझाई हुई फ़ाइलों को stage करता है, और commit कभी नहीं करता। कुछ फ़ाइलें एजेंट को कभी नहीं दी जातीं और उनके नाम वजह के साथ दिखाए जाते हैं। इनमें शामिल हैं: सिर्फ़ एक तरफ़ मिटाई, जोड़ी या नाम बदली हुई फ़ाइलें, submodules, symbolic links, Git LFS फ़ाइलें, वे फ़ाइलें जिन्हें `.gitattributes` दूसरे तरीके से merge करता है, UTF-8 से अलग encoding वाला text, और वे फ़ाइलें जो merge रुकने के बाद disk पर बदल गई हों।

**Stop and close** session ख़त्म करता है। पैनल को छोटा करने पर एजेंट काम करता रहता है। Repository के टैब पर session का निशान दिखता है: काम चल रहा है, ध्यान चाहिए, पूरा हुआ या विफल। एजेंट के काम करते समय ऐप से बाहर निकलने, या window या टैब बंद करने पर पहले पूछा जाता है।

## AI समीक्षा रिपोर्ट

[Review](../review/) में खुले pull request पर **Report** टैब में AI रिपोर्ट होती है। आपके चुने हुए कोडिंग एजेंट CLI अलग-अलग pull request की समीक्षा करते हैं, और एक मैनेजर मॉडल उनके जवाबों को lines से जुड़े निष्कर्षों में मिला देता है। रिपोर्ट निष्कर्ष देती है, फ़ैसला कभी नहीं, और होस्टिंग सेवा पर कुछ पोस्ट नहीं करती।

### समीक्षा सेट करना और चलाना

1. **Report** टैब खोलें। **Reviewers** में समीक्षा करने वाले CLI चुनें, और एक **Manager** चुनें। Codex, Claude Code, GitHub Copilot और OpenCode 1 समीक्षा कर सकते हैं। Model endpoint मैनेजर हो सकता है, लेकिन reviewer नहीं।
2. इस run के लिए **Permissions** चुनें। एक ही स्तर हर reviewer पर लागू होता है।
3. **Instructions** में वे instructions चुनें जिनका पालन reviewers को करना है।
4. Run बटन के ऊपर दिख रहा worktree जाँचें, फिर **Run review** चुनें। **Full permissions** के साथ बटन पर **Run · Full access** लिखा होता है।

हर reviewer pull request के सबसे नए commit पर बने एक ही worktree में अपनी समीक्षा करता है। कोई साफ़ worktree न हो, तो GitComet Pro run के लिए एक जोड़ता है और बाद में उसे बनाए रखता है।

| Permissions | Reviewers क्या कर सकते हैं |
| --- | --- |
| **Read only** | लोकल repository की फ़ाइलें पढ़ना और जाने-पहचाने जाँच commands चलाना। GitComet Pro बदलावों को मना कर देता है और बाक़ी हर चीज़ के लिए पूछता है। |
| **Auto** | इसके अलावा लोकल repository के बाहर की फ़ाइलें बिना पूछे पढ़ना। इससे निजी फ़ाइलें सामने आ सकती हैं। |
| **Full permissions** | बिना पूछे worktree के बाहर की फ़ाइलें पढ़ना और बदलना, commands चलाना और commits push करना। इसे सिर्फ़ उन बदलावों के लिए इस्तेमाल करें जिन पर आपको भरोसा हो। |

Default **Full permissions** है। **Default permissions**, default reviewers और मैनेजर को Global Settings → **Code Review** → **AI report** में सेट करें। Report टैब में आपके चुने हुए विकल्प एक ही run पर लागू होते हैं।

Instruction लिखने के लिए Global Settings → **Code Review** → **Instructions** खोलें और **Add instruction** चुनें। उसे एक नाम दें और वह text लिखें जो reviewers को पढ़ना है। **Include by default** उसे हर नए run के लिए चुन देता है। Instructions इस डिवाइस पर सादे text के रूप में सहेजे जाते हैं, इसलिए उनमें कोई गोपनीय जानकारी न लिखें।

Pull request किसी कोडिंग एजेंट की settings बदलता हो, जैसे `.claude` या `.codex` की फ़ाइलें, तो run तब तक रुका रहता है जब तक आप **Review with these files in effect** न चुनें।

### समीक्षा चलते समय

हर reviewer की अपनी बातचीत होती है, जहाँ आप उसके सवालों और मंज़ूरी के अनुरोधों का जवाब देते हैं या उसे **Stop** से रोकते हैं। **Finish with N reviews** बाक़ी reviewers को रोककर मैनेजर को पूरी हो चुकी N समीक्षाएँ दे देता है। **Cancel review** बिना रिपोर्ट के run ख़त्म कर देता है।

समीक्षा चलते समय आप अपना काम जारी रख सकते हैं। Explore में pull request का preview और sidebar का **Coding agents** section उसकी स्थिति दिखाते हैं। Run के दौरान ऐप से बाहर निकलें, तो **Save and quit** पूरे हो चुके जवाब इस डिवाइस पर रख लेता है, ताकि आप बाद में Report टैब में **Resume review** चुन सकें, और **Discard and quit** अधूरा run हटा देता है।

### रिपोर्ट पढ़ना

रिपोर्ट के ऊपर **Where to look** में बदली हुई फ़ाइलों की सूची होती है, और हर फ़ाइल के साथ यह कि कितने निष्कर्ष उसका नाम लेते हैं, हाल के कितने commits ने उसे बदला, और उसके बदले हुए functions की complexity कैसे बदली। उसके बाद निष्कर्ष आते हैं, हर एक अपनी गंभीरता और उसे उठाने वाले reviewers की संख्या के साथ।

- **Show in code** वे lines खोलता है जिनका ज़िक्र निष्कर्ष में है, और Back आपको रिपोर्ट पर लौटाता है।
- **Comment** निष्कर्ष के text के साथ Review का टिप्पणी editor खोलता है, ताकि आप उसे बदलकर पोस्ट कर सकें।
- **Dismiss** किसी निष्कर्ष को समेट देता है, और **Undo** उसे वापस लाता है। **Copy findings** उन निष्कर्षों को copy करता है जिन्हें आपने dismiss नहीं किया है।
- **Reviewer results** हर reviewer का अपना जवाब दिखाता है।

Pull request में नए commits हों, तो रिपोर्ट बताती है कि वह किस revision के लिए बनी थी। निष्कर्ष अपनी lines के साथ चलते हैं, और जिस निष्कर्ष की lines अब नहीं रहीं, उसे फ़ाइल पर टिप्पणी के रूप में पोस्ट किया जा सकता है। **Review again** नया run शुरू करता है।

मैनेजर सारांश न दे, तो **Summarise again** उन्हीं समीक्षाओं से उसे एक बार फिर पूछता है। Pull request बदल जाने के बाद यह विकल्प नहीं मिलता।

## कोडिंग एजेंट के sessions

GitComet Pro उन कोडिंग एजेंटों को दिखाता है जिन्हें आप खुद उनके अपने ऐप या terminal में चलाते हैं, जब वे किसी repository पर काम कर रहे हों: Claude Code, Codex, OpenCode और GitHub Copilot CLI। वह न उन्हें शुरू करता है, न चलाता है।

AI चालू हो और एजेंट का CLI प्रोवाइडर भी चालू हो, तो:

- History उस commit पर निशान लगाता है जिससे हर सक्रिय session काम कर रहा है, और उसका रंग स्थिति बताता है: चल रहा है, आपका इंतज़ार कर रहा है, या निष्क्रिय है।
- Sidebar का **Coding agents** section और status bar का एक item sessions की सूची दिखाते हैं।
- Session के मेन्यू से आप उसकी window सामने ला सकते हैं या उसे एजेंट के ऐप में खोल सकते हैं, उसे terminal में फिर से शुरू कर सकते हैं, उसका resume command या session id copy कर सकते हैं, और उसका worktree खोल सकते हैं।

### Session की स्थिति के लिए hooks

Hooks के बिना GitComet Pro स्थिति उस जानकारी से पढ़ता है जो हर एजेंट दर्ज करता है। Claude Code और Codex के लिए आप ऐसे hooks भी इंस्टॉल कर सकते हैं जो बताते हैं कि session कब आपका इंतज़ार कर रहा है। Global Settings → **AI Providers** में एजेंट चुनें और **Install hooks** चुनें। GitComet Pro उन्हें एजेंट की अपनी settings फ़ाइल में लिखता है, और उससे पहले फ़ाइल की प्रति `*.before-gitcomet-pro` नाम से रख लेता है:

- Claude Code: `~/.claude/settings.json` (या `CLAUDE_CONFIG_DIR` में दिया गया फ़ोल्डर);
- Codex: `~/.codex/hooks.json` (या `CODEX_HOME` में दिया गया फ़ोल्डर)। नए hooks चलाने से पहले Codex आपसे `/hooks` में उन पर भरोसा करने को कहता है।

हर hook GitComet Pro का अपना command चलाता है, जो सिर्फ़ session की id, फ़ोल्डर और स्थिति दर्ज करता है, prompt कभी नहीं। **Uninstall hooks** उन्हें हटा देता है। ऐप को दूसरी जगह ले जाएँ, तो hooks फिर से इंस्टॉल करें।

### GNOME पर terminal की windows

GNOME पर सिर्फ़ GNOME Shell किसी दूसरे ऐप की window सामने ला सकता है। एजेंट पर क्लिक करने से उसकी terminal window सामने आए, इसके लिए **AI Providers** में **Install GNOME extension** चुनें। यह extension windows की सूची बनाता है और वही window सामने लाता है जो GitComet Pro माँगता है, इसके अलावा कुछ नहीं। GNOME नया extension आपके log out करके फिर से log in करने के बाद शुरू करता है।

## गोपनीयता

- **Requests सीधे आपके चुने हुए प्रोवाइडर को जाती हैं।** वे GitComet Pro के servers से होकर नहीं जातीं। लोकल मॉडल के साथ वे आपके कंप्यूटर पर ही रहती हैं।
- **एजेंट के sessions से सिर्फ़ metadata पढ़ा जाता है।** एजेंट disk पर जो छोड़ते हैं, उससे GitComet Pro session ids, फ़ोल्डर, स्थिति, समय और session के शीर्षक पढ़ता है, prompts या संदेश कभी नहीं। जब तक आप hooks इंस्टॉल न करें, वह एजेंट की settings में कुछ नहीं लिखता।

CLI प्रोवाइडर क्या कर सकता है, यह सुविधा पर निर्भर करता है:

| सुविधा | CLI कहाँ चलता है, और उसकी सीमा |
| --- | --- |
| Commit संदेश, व्याख्याएँ और नोट | खाली फ़ोल्डर, हर request पर एक बार, tools बंद; वह कुछ नहीं रखता। |
| Resolve using AI | आपकी working copy। Access का स्तर उसे सीमित करता है; **Full access** सीमा CLI पर छोड़ देता है। |
| AI समीक्षा रिपोर्ट | Pull request की लोकल प्रति। **Auto** उसके बाहर की फ़ाइलें भी पढ़ता है। **Full permissions**, जो default है, उन्हें बदलता भी है। |

CLI आपका अपना sign-in और अपना प्रोवाइडर इस्तेमाल करता है।

### AI रिपोर्ट क्या भेजती और रखती है

हर reviewer का CLI pull request की लोकल प्रति खुद पढ़ता है। **GitComet's notes** में वे नोट चुनें जो reviewers को भी मिलें। शुरू में कौन से नोट चुने हुए हों, यह Global Settings → **Code Review** में सेट होता है।

नोट में pull request का शीर्षक और विवरण, commits के शीर्षक, checks, और बदली हुई फ़ाइलों के paths और lines की गिनती होती है। उनमें GitComet के अपने माप भी होते हैं, जैसे complexity, history और code owners। उनमें source का कोई text नहीं होता।

Reviewers को आपके चुने हुए हर instruction का text भी मिलता है।

मैनेजर को reviewers के जवाब और बदली हुई फ़ाइलों के paths मिलते हैं।

रिपोर्ट और reviewers के जवाब इस डिवाइस पर रखे जाते हैं। आपके sign out करने, होस्टिंग सेवा का कनेक्शन हटाने या repository की मंज़ूरी रद्द करने पर वे मिटा दिए जाते हैं।
