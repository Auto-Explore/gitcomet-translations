---
title: "Bitbucket"
description: "GitComet Pro को scopes वाले Atlassian API token से Bitbucket Cloud से, या HTTP access token से Bitbucket Data Center से जोड़ें। इस पेज पर हर सुविधा के लिए ज़रूरी सटीक scopes और token बनाने की जगह दी गई है।"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 4
origin: ai
---

GitComet Pro **Bitbucket Cloud** (`bitbucket.org`) और **Bitbucket Data Center** के साथ काम करता है। दोनों पर आप pull requests की समीक्षा कर सकते हैं, मंज़ूरी दे सकते हैं, बदलाव माँग सकते हैं और merge कर सकते हैं। Explore, Cloud पर और Data Center 8.0 या नए version पर समीक्षा के tasks दिखाता है। Cloud पर आप Bitbucket Pipelines पर नज़र रख सकते हैं, उन्हें शुरू कर सकते हैं और रोक सकते हैं। Data Center पर आप commits के build statuses पढ़ सकते हैं, और jobs और logs के लिए अपनी बाहरी CI सेवा खोल सकते हैं। [होस्टिंग सेवाओं की सुविधा तालिका](../../forge-support-matrix/)

Bitbucket सिर्फ़ token से जुड़ता है; browser sign-in नहीं है। App passwords समर्थित नहीं हैं।

| आपका server | Token |
| --- | --- |
| Bitbucket Cloud (bitbucket.org) | [Scopes वाला Atlassian API token](#create-an-api-token-with-scopes) |
| Bitbucket Data Center | [HTTP access token](#bitbucket-data-center) |

## Scopes वाला API token बनाना

Bitbucket Cloud के tokens आपके Atlassian खाते में बनते हैं, Bitbucket में नहीं। Atlassian वहाँ दो बटन देता है: **Create API token** और **Create API token with scopes**। हमेशा **Create API token with scopes** चुनें। Bitbucket अपने API और Git के लिए सिर्फ़ scopes वाले tokens मानता है, इसलिए बिना scopes वाला token जुड़ नहीं पाता।

1. [id.atlassian.com/manage-profile/security/api-tokens](https://id.atlassian.com/manage-profile/security/api-tokens) खोलें। Bitbucket से जाने के लिए अपना avatar चुनें, फिर **Account settings**, फिर **Security** टैब, और फिर **Create and manage API tokens**।

   GitComet Pro में **Create token in browser** यही पेज खोलता है।
2. **Create API token with scopes** चुनें।
3. कोई नाम भरें, जैसे `GitComet Pro`, और expiry date तय करें, फिर **Next** चुनें। Token की अवधि ख़त्म होने पर नया token बनाकर फिर से जोड़ें।
4. ऐप के रूप में **Bitbucket** चुनें, फिर **Next**।
5. अगले section के scopes चुनें, फिर **Next**।
6. Token की जानकारी जाँचें और **Create token** चुनें। उसे तुरंत copy करें: Atlassian उसे सिर्फ़ एक बार दिखाता है।

Atlassian यही कदम [API token बनाना](https://support.atlassian.com/bitbucket-cloud/docs/create-an-api-token/) में बताता है।

### Token के scopes

Bitbucket के scopes एक-दूसरे को शामिल नहीं करते। `write` scope का मतलब `read` नहीं है, और pull request वाले scopes से repository के कोड तक पहुँच नहीं मिलती, इसलिए तालिका का हर scope चुनें।

| दायरा | GitComet Pro इसे किस लिए इस्तेमाल करता है |
| --- | --- |
| `read:user:bitbucket` | जुड़ते समय यह पहचानना कि token किस खाते का है, और आपकी अपनी टिप्पणियों और समीक्षाओं पर निशान लगाना। |
| `read:repository:bitbucket` | आपके workspace की repositories की सूची देखना, किसी repository पर आपकी permission जाँचना, और branches, फ़ाइलें, diff, merge bases और commit statuses पढ़ना। |
| `read:pullrequest:bitbucket` | Pull requests, उनके commits, बदली हुई फ़ाइलें, टिप्पणियाँ और tasks पढ़ना। इसमें टिप्पणियाँ जोड़ना, threads सुलझाना और tasks संभालना भी शामिल है। |
| `write:pullrequest:bitbucket` | Pull requests बनाना और बदलना, reviewers जोड़ना, मंज़ूरी देना या बदलाव माँगना, और merge या decline करना। |
| `read:pipeline:bitbucket` | Pipeline runs, steps और logs पढ़ना। |
| `write:pipeline:bitbucket` | Pipelines शुरू करना और रोकना। **Run again** उसी commit पर नई pipeline तब शुरू करता है जब GitComet को पता हो कि पिछले run में कोई input नहीं था। |

एक और scope सिर्फ़ ज़रूरत होने पर जोड़ें:

- `admin:repository:bitbucket`: लोकल repository को Bitbucket Cloud की नई repository के रूप में प्रकाशित करना। और किसी काम के लिए इसकी ज़रूरत नहीं है।

कम सुविधाएँ चाहिए, तो और कम permissions चुनें:

- **सिर्फ़ देखना:** user, repository और pull request के तीनों `read:` scopes, और pipelines भी चाहिए तो `read:pipeline:bitbucket`। आप pull requests पढ़ सकते हैं, उन पर टिप्पणी कर सकते हैं और pipelines देख सकते हैं, लेकिन मंज़ूरी देना, merge करना और pipelines चलाना Bitbucket की permission error के साथ विफल हो जाता है।
- **Pipelines के बिना:** pipeline के दोनों scopes न चुनें। Pull request की सुविधाएँ काम करती रहती हैं; pipeline वाले पेज Bitbucket की permission error दिखाते हैं।

GitComet Pro को workspace, project, issue, webhook, snippet, runner, SSH key या GPG key के scopes की, या किसी भी `delete:` scope की ज़रूरत नहीं है। हर scope की जानकारी के लिए Atlassian का [API token permissions](https://support.atlassian.com/bitbucket-cloud/docs/api-token-permissions/) देखें।

Token से आपको Bitbucket पर अपनी permissions से ज़्यादा कभी नहीं मिलता। आप browser में किसी pull request को merge नहीं कर सकते, तो `write:pullrequest:bitbucket` वाला token भी आपको ऐसा नहीं करने देगा।

### HTTPS से Git के लिए वही token इस्तेमाल करना

GitComet Pro इस token को Git के लिए इस्तेमाल नहीं करता: fetch, pull और push आपके अपने Git setup से चलते हैं। आपको API token से HTTPS के ज़रिए push करना हो, तो Bitbucket के लिए उस token में `read:repository:bitbucket` और `write:repository:bitbucket` होने चाहिए। इसके लिए आप अलग token रख सकते हैं, या SSH इस्तेमाल कर सकते हैं; [Git होस्टिंग सेवाओं के लिए SSH keys](/getting-started/ssh-keys-for-git-hosts/#bitbucket) देखें।

## Token से जुड़ना

1. Global Settings (macOS पर `Cmd+,`, Windows और Linux पर `Ctrl+,`) खोलें और **Forge connections** चुनें।
2. **Create connection** चुनें, फिर **Bitbucket**, फिर **Use a token**।
3. Form भरें:
   - **Instance URL (HTTPS):** bitbucket.org के लिए खाली छोड़ें।
   - **Organisation or workspace:** आपके workspace की ID, यानी `https://bitbucket.org/<workspace>/<repository>` में path का पहला हिस्सा।
   - **Email or server username (optional):** आपके Atlassian खाते का email। Scopes वाला API token उसे बनाने वाले खाते के email के साथ इस्तेमाल होता है, इसलिए उसके बिना काम नहीं करता। Field खाली हो, तो GitComet Pro सिर्फ़ token को bearer token के रूप में भेजता है।
   - **Personal / API / access token:** token paste करें।
   - **Repository URL (optional):** खाली छोड़ें।
4. **Connect with token** चुनें।

GitComet Pro Bitbucket से यह पूछकर token जाँचता है कि वह किसका है, फिर उसे आपके ऑपरेटिंग सिस्टम के keychain में सहेजता है। Token Bitbucket को भेजे जाने के अलावा कभी आपके डिवाइस से बाहर नहीं जाता।

कनेक्शन सहेजे जाने पर उसकी **Repository access** सूची workspace की वे repositories दिखाती है जिनके आप सदस्य हैं। GitComet Pro में जिस-जिस repository का इस्तेमाल करना है उसे चुनकर इस डिवाइस पर मंज़ूरी दें।

## Bitbucket Data Center

Bitbucket Data Center में आपके अपने server पर बना **HTTP access token** इस्तेमाल होता है।

1. Bitbucket Data Center में अपना avatar चुनें, फिर **Manage account → HTTP access tokens**, और **Create token** चुनें। पता `https://<server>/plugins/servlet/access-tokens/manage` है, और GitComet Pro का **Create token in browser** इसे खोलता है।
2. कोई नाम भरें और permissions सेट करें:
   - **Project permissions:** **Read**।
   - **Repository permissions:** **Write**, ताकि pull requests पर टिप्पणी की जा सके, मंज़ूरी दी जा सके और merge किया जा सके। सिर्फ़ देखने के लिए **Read** काफ़ी है।
3. Expiry date तय करें और **Create** चुनें। Token को तुरंत copy करें।
4. GitComet Pro में **Use a token** चुनें और यह भरें:
   - **Instance URL (HTTPS):** आपके server का पता, जैसे `https://bitbucket.example.com`।
   - **Organisation or workspace:** खाली छोड़ें।
   - **Email or server username (optional):** खाली छोड़ें। HTTP access token अकेला भेजा जाता है।
   - **Personal / API / access token:** token paste करें।
   - **Repository URL:** आपकी किसी एक repository का clone URL। Data Center के tokens से उनके मालिक का पता नहीं चलता, इसलिए GitComet Pro token को इस repository से जाँचता है। Repository को जाँचने से उसे मंज़ूरी नहीं मिल जाती।

Data Center पर पहले server पर repository बनाएँ। GitComet Pro का **Publish repository** Bitbucket Cloud के लिए उपलब्ध है।

Atlassian token वाले पेज के बारे में [HTTP access tokens](https://confluence.atlassian.com/bitbucketserver/http-access-tokens-939515499.html) में बताता है।

## Token की अवधि ख़त्म होने पर

Bitbucket ऐसे token को नहीं मानता जिसकी अवधि ख़त्म हो गई हो या जिसे रद्द कर दिया गया हो, और कनेक्शन पर **Reconnect required** दिखता है। इसे ठीक करने के लिए:

1. उन्हीं scopes या permissions के साथ नया token बनाएँ।
2. GitComet Pro में कनेक्शन का मेन्यू खोलें और **Reconnect** चुनें।
3. **Use a token** चुनें, नया token paste करें, और **Reconnect with token** चुनें।
4. अपनी repositories को दोबारा मंज़ूरी दें। फिर से जोड़ने पर मंज़ूरियाँ मिट जाती हैं।

## समस्याएँ सुलझाना

**Token तुरंत अस्वीकार हो जाता है।** जाँचें कि आपने उसे **Create API token with scopes** से बनाया और ऐप के रूप में **Bitbucket** चुना, कि **Email or server username** उसी Atlassian खाते का email है जिसने उसे बनाया, और कि उसकी अवधि ख़त्म नहीं हुई है।

**"Connected, but repositories could not be loaded."** Token सही है, लेकिन repositories की सूची नहीं देख सकता। पक्का करें कि उसमें `read:repository:bitbucket` है और workspace की ID सही है, फिर **Refresh repositories** चुनें।

**Pull requests लोड होते हैं, लेकिन diff या फ़ाइलें खाली हैं।** Token में `read:pullrequest:bitbucket` है, लेकिन `read:repository:bitbucket` नहीं। Pull request वाले scopes में repository का कोड शामिल नहीं है।

**मंज़ूरी देना या merge करना विफल होता है।** Token में `write:pullrequest:bitbucket` नहीं है, या branch की पाबंदियों की वजह से आपका खाता target branch में merge नहीं कर सकता।

**Pipelines लोड नहीं होतीं, या pipeline चलाना विफल होता है।** Token में `read:pipeline:bitbucket` नहीं है, या `write:pipeline:bitbucket` नहीं है, जो चलाने और रोकने के लिए चाहिए।

**नई repository प्रकाशित करना विफल होता है।** Token को `admin:repository:bitbucket` चाहिए, और आपके खाते को workspace में repositories बनाने की अनुमति चाहिए।
