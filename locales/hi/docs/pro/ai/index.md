---
title: "क्या भेजा जाता है और AI बंद करना"
navTitle: "AI"
description: "GitComet Pro की AI सुविधाएँ शुरू में बंद रहती हैं। देखें कि आप कौन से प्रोवाइडर इस्तेमाल कर सकते हैं, हर AI काम क्या भेजता है, और AI को पूरी तरह कैसे बंद करें।"
section: pro-ai
sectionTitle: "AI"
sectionOrder: 105
order: 1
reviewedVersion: "1.1.0"
origin: ai
---

GitComet Pro बिना AI के भी चलता है। इसकी AI सुविधाएँ तब तक बंद रहती हैं जब तक आप उन्हें चालू न करें, और वे ऐसे प्रोवाइडर का इस्तेमाल करती हैं जिसे आप खुद चुनते हैं और जिसका भुगतान खुद करते हैं। GitComet के servers को आपका code या आपकी requests कभी नहीं मिलतीं।

## AI चालू या बंद करना

Global Settings → **AI Providers** खोलें। **AI features** switch AI के हर रास्ते को नियंत्रित करता है। इसके बंद रहने पर AI से जुड़ा कुछ नहीं चलता और AI के view खाली रहते हैं।

Switch के नीचे **Network** लाइन सीधे शब्दों में बताती है कि requests अभी कहाँ जाती हैं। जैसे: "AI features are off. Nothing is contacted." या "Requests go to api.example.com."

## प्रोवाइडर

हर प्रोवाइडर का अपना tile और switch होता है। एक से ज़्यादा चालू हों, तो requests उस पर जाती हैं जिस पर **Default** लिखा है; उसे चुनने के लिए **Make default** चुनें।

- **Local model**: आपके कंप्यूटर पर चलने वाला server, जैसे Ollama, llama.cpp या LM Studio। Requests इसी कंप्यूटर पर रहती हैं।
- **OpenAI compatible**: OpenAI API समझने वाला कोई भी endpoint, जैसे OpenRouter, आपकी अपनी key के साथ।
- **Anthropic Messages**: आपकी अपनी key के साथ Anthropic API।
- **Claude Code**, **Codex**, **OpenCode** और **GitHub Copilot** के कमांड लाइन टूल, जो आपने इंस्टॉल किए हैं और जिनमें आपने sign in किया है।

कमांड लाइन टूल आपके sign-in से अपने प्रोवाइडर को requests भेजता है, इसलिए उस प्रोवाइडर की शर्तें लागू होती हैं। Commit संदेशों, व्याख्याओं और ड्राफ़्ट के लिए वह हर request पर एक बार, इसी डिवाइस पर, एक खाली फ़ोल्डर में, अपने tools बंद रखकर चलता है। **Resolve using AI** और AI समीक्षा रिपोर्ट उसे आपकी लोकल repository में agent की तरह चलाते हैं, उतने एक्सेस के साथ जितना आप चुनें।

आपकी डाली हुई keys आपके ऑपरेटिंग सिस्टम के keychain में रहती हैं।

## हर AI काम क्या भेजता है

AI request भेजने वाले हर काम पर AI का निशान होता है। चुनने से पहले ही उसका tooltip बताता है कि वह क्या पूछता है, क्या भेजता है, और कौन सा प्रोवाइडर, मॉडल और effort जवाब देगा। जैसे, commit संदेश का ड्राफ़्ट staged diff और हाल के commits की subject लाइनें भेजता है।

GitComet Pro में AI के काम ये हैं:

- **Write a commit message with AI** से commit संदेश का ड्राफ़्ट बनाना,
- History के **AI** टैब में हर hunk पर नोट और **Explain this change**,
- Review के context menu में **Explain**, उन लाइनों के लिए जिन पर आपने क्लिक किया या जिन्हें चुना,
- Review के **Context** टैब में पूरे बदलाव के सारांश का ड्राफ़्ट,
- Explore में pull request के शीर्षक और विवरण का ड्राफ़्ट बनाना,
- Pull request पर [AI समीक्षा रिपोर्ट](/gitcomet-pro/ai-features/#ai-review-reports), जिसमें आपके चुने हुए कोडिंग एजेंट समीक्षा करते हैं और एक मैनेजर मॉडल उनके जवाबों को निष्कर्षों में मिला देता है,
- **Resolve using AI**, जो **Abort merge** के बगल में तब दिखता है जब merge में ऐसे conflicts हों जिन्हें GitComet खुद नहीं सुलझा पाता। यह आपके कोडिंग एजेंट को ऐसे session में चलाता है जिसे आप देख सकते हैं, और यह कभी commit नहीं करता।

पृष्ठभूमि में कुछ नहीं भेजा जाता। Request तभी शुरू होती है जब आप इस निशान वाला कोई काम चुनते हैं।
