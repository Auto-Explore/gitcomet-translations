---
title: "Projects और profiles"
navTitle: "Projects और profiles"
description: "Repositories को projects में रखें, उन्हें एक साथ खोलें, और हर project या profile के लिए वह Git नाम और ईमेल चुनें जिससे GitComet Pro commit करता है। Project file से project साझा करें।"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 3
origin: ai
---

**Project** repositories का एक नाम वाला समूह है जिसे आप एक साथ खोलते हैं। **Profile** ऐसे projects का समूह है जिसकी अपनी default Git पहचान होती है, जैसे काम के लिए एक profile और निजी repositories के लिए दूसरा, या हर ग्राहक के लिए एक।

Projects और profiles, Global Settings (macOS पर `Cmd+,`, Windows और Linux पर `Ctrl+,`) → **Pro** → **Projects and profiles** में संभाले जाते हैं।

## Project बनाना

1. **New project** चुनें और **Project name** भरें।
2. **Add repository folder** से repositories जोड़ें, या **Scan folder (absolute path)** भरकर **Scan and add repositories** चुनें, जिससे उस फ़ोल्डर की हर repository जुड़ जाए।
3. चाहें तो project के लिए **Profile**, Git पहचान, **Default editor** और **Forge connection** चुनें। **Use GitComet editor** और **Inherit connection** default बनाए रखते हैं।
4. **Save project** चुनें।

Project की एक repository को **Make primary** से **Primary repository** बनाया जा सकता है। **Remove from project** repository को disk पर छुए बिना project से हटा देता है।

Project की सभी repositories को मौजूदा window में खोलने के लिए **Open project** चुनें।

## Git पहचान

GitComet Pro में किए गए commits उस project की पहचान इस्तेमाल करते हैं जिसमें आप काम कर रहे हैं:

1. project का अपना **Git name** और **Git email**, अगर तय किए गए हों;
2. नहीं तो उसके profile का **Default Git name** और **Default Git email**;
3. नहीं तो आपकी Git configuration, बिना किसी बदलाव के।

वही मान आगे इस्तेमाल करने के लिए fields खाली छोड़ें। नीचे का bar वह पहचान दिखाता है जो मौजूदा window के commits में इस्तेमाल होगी।

## Profiles

**New profile** चुनें, **Profile name**, उसकी default Git पहचान और चाहें तो **Forge connection** भरें, और **Save profile** चुनें। Explore और Review पहले project का कनेक्शन इस्तेमाल करते हैं, और project उसे inherit करता हो तो profile का; वहाँ आप फिर भी दूसरा खाता चुन सकते हैं। Project editor से project को profile सौंपें, या उसे **Unassigned** छोड़ दें।

Profile या project मिटाने पर पुष्टि माँगी जाती है। Project मिटाने पर उसकी repositories disk पर बनी रहती हैं, और profile मिटाने पर उसके projects बने रहते हैं।

## Project साझा करना

**Export** project को GitComet project file के रूप में सहेजता है। **Import project** ऐसी फ़ाइल पढ़ता है। Import सहेजने से पहले GitComet Pro वे paths, profile और Git पहचान दिखाता है जो इस्तेमाल होंगे, ताकि आप उन्हें जाँच सकें।

हर कंप्यूटर पर repository के paths अलग होते हैं। उन्हें एक साथ ठीक करने के लिए **Move paths from folder** का इस्तेमाल करें: वह फ़ोल्डर लिखें जिससे paths अभी शुरू होते हैं, और **To folder** में वह फ़ोल्डर जिससे उन्हें शुरू होना चाहिए, फिर **Update matching paths** चुनें। हर repository का origin URL फ़ाइल में सहेजा जाता है ताकि उसे दोबारा ढूँढने में मदद मिले।
