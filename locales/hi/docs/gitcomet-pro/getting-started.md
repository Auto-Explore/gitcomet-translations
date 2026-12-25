---
title: "GitComet Pro की शुरुआत"
navTitle: "शुरुआत करें"
description: "GitComet Pro का plan चुनें, उसे डाउनलोड करके मुफ़्त संस्करण के साथ-साथ इंस्टॉल करें, अपने कंप्यूटर को अपने खाते से जोड़ें, और GitComet Pro को नया बनाए रखें।"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 2
origin: ai
---

GitComet Pro के लिए एक खाता, एक लाइसेंस और हर उस कंप्यूटर को एक बार जोड़ना ज़रूरी है जिस पर आप इसे इस्तेमाल करते हैं। आपका खाता, लाइसेंस, डिवाइस और डाउनलोड [pro.gitcomet.dev/app](https://pro.gitcomet.dev/app) पर account app में संभाले जाते हैं।

## Plans

| Plan | किसके लिए | भुगतान कैसे होता है |
| --- | --- | --- |
| **निजी लाइसेंस** | आपका अपना काम, निजी हो या व्यावसायिक। | मासिक या सालाना subscription। |
| **संगठन लाइसेंस** | टीमें। एक ही invoice, और सीटें आप खुद संभालते हैं। | हर सीट के लिए मासिक या सालाना subscription, एक ख़रीद में 2 से 500 सीटें। |
| **अर्ली ऐक्सेस लाइसेंस (Early Access License)** | वे लोग जिनके पास Early Access का invitation code है, जब तक ऑफ़र खुला है। | एक बार का भुगतान। |

[कीमतों का पेज](https://pro.gitcomet.dev/) मौजूदा कीमतें दिखाता है। हर plan में GitComet Pro की सभी सुविधाएँ शामिल हैं। हर खाते से पाँच तक कंप्यूटर जोड़े जा सकते हैं; [इस कंप्यूटर को जोड़ना](#connect-this-computer) देखें।

मासिक subscription को सालाना भुगतान में बदला जा सकता है। **Licence & billing** के नीचे **Switch to yearly** चुनें, या संगठन लाइसेंस के लिए **Organisation → Seats & billing** के नीचे। सालाना कीमत अगले नवीनीकरण से शुरू होती है, बदलते समय कुछ नहीं कटता, और तब तक आप यह बदलाव वापस ले सकते हैं।

संगठन लाइसेंस में संगठन का admin, account app के **Organisation → Invitations** से सदस्यों को बुलाता है। न्योता स्वीकार करने वाला हर सदस्य एक सीट लेता है और अपने खाते से sign in करता है। सीटें और भुगतान **Organisation → Seats & billing** के नीचे हैं।

## खाता बनाना और लाइसेंस ख़रीदना

1. [pro.gitcomet.dev](https://pro.gitcomet.dev/) खोलें और खाता बनाएँ।
2. अपना ईमेल पता सत्यापित करें। इसके बिना न लाइसेंस ख़रीदा जा सकता है, न कंप्यूटर जोड़ा जा सकता है।
3. Plan चुनें और भुगतान पूरा करें। इसके बाद आपका लाइसेंस **Licence & billing** के नीचे दिखता है।

हमारी सलाह है कि अपने खाते की security settings में दूसरा factor जोड़ें, यानी authenticator app या passkey। इससे आपका लाइसेंस और भुगतान सुरक्षित रहता है।

## डाउनलोड और इंस्टॉल करना

Account app में **Download** खोलें और अपने कंप्यूटर के लिए सही build चुनें। हर डाउनलोड लिंक दस मिनट बाद ख़त्म हो जाता है, और पेज हर फ़ाइल का SHA-256 checksum दिखाता है ताकि आप डाउनलोड की जाँच कर सकें।

| प्लेटफ़ॉर्म | Package |
| --- | --- |
| Linux x86-64 और ARM64 | `.deb`, `.rpm` या `.tar.gz` |
| macOS (Apple silicon और Intel) | `.dmg` |
| Windows x86-64 और ARM64 | `.msi` |

GitComet Pro मुफ़्त संस्करण के साथ-साथ इंस्टॉल होता है। दोनों ऐप, उनकी settings और उनके crash logs अलग-अलग रखे जाते हैं: जहाँ मुफ़्त संस्करण `gitcomet` इस्तेमाल करता है, वहाँ GitComet Pro `gitcomet-pro` इस्तेमाल करता है। Linux के packages का नाम `gitcomet-pro` है और वे `gitcomet` से नहीं टकराते।

### सिस्टम की ज़रूरतें

- macOS 13 या उससे नया।
- मुफ़्त संस्करण की तरह `git` 2.53 या उससे नया। [इंस्टॉलेशन](/installation/#requirements) देखें।
- कंप्यूटर जोड़ने के लिए और समय-समय पर लाइसेंस नया करने के लिए internet कनेक्शन।

## GitComet से अपनी settings लाना

जब GitComet Pro पहली बार शुरू होता है और उसे मुफ़्त संस्करण की settings मिलती हैं, तो वह पूछता है **Import your GitComet settings?** अपनी repository सूची, window layout और थीम कॉपी करने के लिए **Import settings** चुनें, या नए सिरे से शुरू करने के लिए **Skip** चुनें।

Import सिर्फ़ कॉपी करता है; वह कभी कुछ हटाता नहीं। आपका मुफ़्त GitComet बिल्कुल वैसा ही रहता है, और GitComet Pro उसकी फ़ाइलों में कभी कुछ नहीं लिखता। आपका लाइसेंस, डिवाइस की पहचान और credentials import नहीं होते। यह सवाल सिर्फ़ एक बार पूछा जाता है।

## इस कंप्यूटर को जोड़ना

जब तक कंप्यूटर किसी लाइसेंस वाले खाते से नहीं जुड़ता, GitComet Pro आपकी repositories की जगह **Sign in to GitComet Pro** दिखाता है।

1. **Connect this machine** चुनें। GitComet Pro आपके browser में [pro.gitcomet.dev/app/device](https://pro.gitcomet.dev/app/device) खोलता है और आठ अक्षरों का code दिखाता है।
2. पूछा जाए, तो browser में अपने खाते में sign in करें। GitComet Pro में दिखा code लिखें, या देखें कि वह पहले से भरा है, और **Connect device** चुनें। Code दस मिनट तक मान्य रहता है।
3. GitComet Pro पर लौटें। वह आपका लाइसेंस जाँचकर आपकी repositories खोलता है।

GitComet Pro कभी आपका पासवर्ड नहीं पूछता। कनेक्शन Global Settings (macOS पर `Cmd+,`, Windows और Linux पर `Ctrl+,`) → **Account** में दिखता है, जहाँ **Sign out** भी है।

एक खाते से आप पाँच तक कंप्यूटर जोड़ सकते हैं। छठा जोड़ने पर वह कंप्यूटर हट जाता है जो सबसे लंबे समय से इस्तेमाल नहीं हुआ। किसी कंप्यूटर को खुद हटाने के लिए account app में **Devices** खोलें और **Revoke** चुनें।

## लाइसेंस की जाँच और ऑफ़लाइन काम करना

GitComet Pro पृष्ठभूमि में आपका लाइसेंस जाँचता है और उसे अपने आप नया करता है। Global Settings → **Account** में लाइसेंस का प्रकार और पिछली बार नया होने का समय दिखता है। नया करना बार-बार विफल हो, तो panel बचे हुए समय के साथ **Renewing** दिखाता है।

लाइसेंस ख़त्म होने तक ऑफ़लाइन भी चलता रहता है:

- subscription, पिछली जाँच के बाद तीन दिन तक;
- अर्ली ऐक्सेस लाइसेंस, पिछली जाँच के बाद 90 दिन तक।

Subscription का भुगतान विफल हो जाए, तो भुगतान की दोबारा कोशिश होने तक लाइसेंस तीन दिन और चलता है।

जब GitComet Pro लाइसेंस इस्तेमाल नहीं कर पाता, तो वह वजह बताता है:

| संदेश | क्या करें |
| --- | --- |
| **No licence on this account** | लाइसेंस ख़रीदें, या ऐसे संगठन का न्योता स्वीकार करें जिसमें सीट खाली हो, फिर **Open account** चुनें या दोबारा जाँच करें। |
| **Licence expired** | लाइसेंस ख़त्म हो गया और नया नहीं किया जा सका। Internet से जुड़ें और **Retry now** चुनें। |
| **Licence refused** | इस कंप्यूटर पर लाइसेंस सत्यापित नहीं हो सका। नया लाइसेंस पाने के लिए फिर से sign in करें। |
| **Offline** | GitComet Pro से संपर्क नहीं हो सका और कोई सहेजा हुआ लाइसेंस उपलब्ध नहीं है। Internet से जुड़ें और **Retry now** चुनें। |

## अपडेट

कंप्यूटर sign in हो, तो GitComet Pro दिन में एक बार नया संस्करण देखता है। नया संस्करण उपलब्ध होने पर नीचे का bar यह बताता है, और Global Settings → **Account** → **Updates** में नया संस्करण **Download** बटन के साथ दिखता है। **Check now** तुरंत जाँच करता है।

**Download** अपनी प्रगति एक card में दिखाता है, जिसमें **Cancel** भी होता है। GitComet Pro पहले package का SHA-256 checksum जाँचता है, फिर **Open package** देता है, और आप installer चलाकर अपडेट पूरा करते हैं।

Linux का `.tar.gz` इंस्टॉलेशन अपनी जगह पर ही अपडेट होता है। **Replace binaries** उस फ़ोल्डर और उन फ़ाइलों के नाम दिखाता है जिन्हें वह बदलेगा। उन्हें जाँचें, फिर **Replace binaries** चुनें। नया संस्करण शुरू करने के लिए **Restart now** चुनें। पिछली executable फ़ाइल उसके बगल में `gitcomet-pro.previous` नाम से रखी रहती है। **Later** चुनने पर नीचे का bar **Restart to finish updating** दिखाता है।

## Uninstall करना

पहले Global Settings → **Account** में sign out करें, या account app के **Devices** में कंप्यूटर को रद्द करें, ताकि वह आपके पाँच कंप्यूटरों में न गिना जाए। फिर ऐप हटाएँ:

- **Linux:** `sudo apt remove gitcomet-pro` या `sudo dnf remove gitcomet-pro` चलाएँ, या `.tar.gz` इंस्टॉलेशन का निकाला हुआ फ़ोल्डर मिटाएँ।
- **macOS:** GitComet Pro को Applications से Bin में ले जाएँ।
- **Windows:** **Settings → Apps → Installed apps** से GitComet Pro uninstall करें।

GitComet Pro हटाने से मुफ़्त संस्करण या उसकी settings पर असर नहीं पड़ता। होस्टिंग सेवाओं के credentials तब तक आपके ऑपरेटिंग सिस्टम के keychain में रहते हैं जब तक आप हर कनेक्शन को न हटाएँ; [होस्टिंग सेवाओं से कनेक्शन](../forge-connections/#reconnect-disable-or-remove-a-connection) देखें।
