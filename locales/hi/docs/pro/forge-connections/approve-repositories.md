---
title: "Repositories को मंज़ूरी देना"
navTitle: "Repositories को मंज़ूरी देना"
description: "चुनें कि GitComet Pro की होस्टिंग सेवा वाली सुविधाएँ इस डिवाइस पर कौन सी repositories इस्तेमाल कर सकती हैं, और जानें कि मंज़ूरी क्या सीमित करती है और क्या नहीं।"
section: pro-forge-connections
sectionTitle: "होस्टिंग सेवाओं से कनेक्शन"
sectionOrder: 103
order: 2
reviewedVersion: "1.0.0"
origin: ai
---

होस्टिंग सेवा के कनेक्शन को आम तौर पर कई repositories दिखती हैं। GitComet Pro सिर्फ़ उन्हीं का इस्तेमाल करता है जिन्हें आप इस डिवाइस पर मंज़ूरी देते हैं। शुरू में कोई repository मंज़ूर नहीं होती, और दोबारा जुड़ने पर कनेक्शन की मंज़ूरियाँ हट जाती हैं।

## Repository को मंज़ूरी देना

1. Global Settings → **Forge connections** खोलें और कनेक्शन चुनें।
2. **Repository access** के नीचे GitComet वे repositories दिखाता है जो होस्टिंग सेवा देती है। किसी repository को ढूँढने के लिए **Filter repositories** या **Load more repositories** का इस्तेमाल करें।
3. मंज़ूरी देने के लिए repository चुनें। उस पर **Approved** दिखता है।

सूची में repository न हो, तो **Verify repository URL** चुनें और उसका पता पेस्ट करें। इससे सिर्फ़ यह जाँचा जाता है कि कनेक्शन उस तक पहुँच सकता है; मंज़ूरी नहीं मिलती। मंज़ूरी देने के लिए बाद में उसे चुनें।

**Refresh repositories** सूची को फिर से लोड करता है, जैसे तब जब आपने बदला हो कि GitHub App किन repositories तक पहुँच सकता है। आपकी मंज़ूरियाँ बनी रहती हैं।

मंज़ूरी हटाने के लिए मंज़ूर की हुई repository चुनें और **Remove approval for this repository?** की पुष्टि करें।

## जब repository मंज़ूर न हो

कनेक्शन की repository सूची में, बिना मंज़ूरी वाली repository पर **Not approved on this device** दिखता है। उससे मेल खाने वाली लोकल repository के लिए Explore के Pull requests, Issues और Actions भी यही बात बताते हैं और कनेक्शन की settings का shortcut देते हैं, और Review उसकी कोई pull request नहीं दिखाता। जब तक आप मंज़ूरी नहीं देते, उस repository के बारे में होस्टिंग सेवा से कुछ नहीं माँगा जाता।

जब किसी लोकल repository के remotes एक से ज़्यादा खातों की मंज़ूर repositories से मेल खाते हैं, तो GitComet आपसे repository menu या **Choose repository** से एक चुनने को कहता है।

## मंज़ूरी में क्या शामिल है

मंज़ूरियाँ यह सीमित करती हैं कि GitComet Pro की होस्टिंग सेवा वाली सुविधाएँ क्या करें: pull requests की सूची दिखाना, समीक्षाएँ और checks पढ़ना, टिप्पणियाँ और फ़ैसले पोस्ट करना, और merge करना। इनसे ये चीज़ें नहीं बदलतीं:

- होस्टिंग सेवा पर token या app की permissions,
- वे credentials जिनसे Git fetch, pull और push करता है,
- आपके खुद चलाए हुए कोडिंग एजेंट किन चीज़ों तक पहुँच सकते हैं।

और सुरक्षा के लिए होस्टिंग सेवा पर भी एक्सेस सीमित करें: GitHub App को सिर्फ़ चुनी हुई repositories पर इंस्टॉल करें, या fine-grained या किसी एक project तक सीमित tokens का इस्तेमाल करें।
