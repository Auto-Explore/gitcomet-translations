---
title: "Azure DevOps"
description: "GitComet Pro को personal access token या Microsoft sign-in से Azure DevOps Services या Azure DevOps Server से जोड़ें। इस पेज पर हर सुविधा के लिए ज़रूरी सटीक token scopes और token बनाने की जगह दी गई है।"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 3
origin: ai
---

GitComet Pro **Azure DevOps Services** (`dev.azure.com`, पुराने `*.visualstudio.com` पतों समेत) और REST API 7.1 वाले **Azure DevOps Server** की Git repositories के साथ काम करता है। जुड़ने के बाद आप pull requests और उनके threads की समीक्षा कर सकते हैं, vote दे सकते हैं, pull requests को complete या abandon कर सकते हैं, और YAML pipelines शुरू कर सकते हैं। Auto-complete सेट करने या classic pipeline शुरू करने के लिए Azure DevOps को browser में खोलें। [होस्टिंग सेवाओं की सुविधा तालिका](../../forge-support-matrix/)

Azure DevOps के work items नहीं दिखाए जाते। GitComet Pro सिर्फ़ Azure Repos और Azure Pipelines के साथ काम करता है, और Team Foundation Version Control (TFVC) repositories समर्थित नहीं हैं।

## जुड़ने का तरीका चुनना

| आपका खाता | क्या इस्तेमाल करें |
| --- | --- |
| dev.azure.com पर work या school account (Microsoft Entra ID) | [Microsoft sign-in](#sign-in-with-a-work-or-school-account), या token |
| निजी Microsoft खाता (outlook.com, hotmail.com, live.com) | [Personal access token](#create-a-personal-access-token) |
| Azure DevOps Server | [Personal access token](#create-a-personal-access-token) |

Microsoft sign-in सिर्फ़ work और school accounts के लिए काम करता है, इसलिए निजी Microsoft खाते को token चाहिए। जिस build में रजिस्टर किया हुआ Microsoft ऐप न हो, उसे भी token चाहिए। ऐसे में form में **Browser sign-in is unavailable for this host in this build** लिखा होता है।

## अपने संगठन का नाम ढूँढना

आपका संगठन आपके Azure DevOps पते में path का पहला हिस्सा है:

```text
https://dev.azure.com/contoso/Website/_git/website
                      ^^^^^^^ organization
```

`https://contoso.visualstudio.com` जैसे पुराने पते में संगठन `contoso` है।

Azure DevOps Server पर इसकी जगह **collection** भरें, जो आम तौर पर `DefaultCollection` होता है। आपका server `https://devops.example.com/tfs/DefaultCollection` जैसी virtual directory में हो, तो collection में `tfs/DefaultCollection` भरें।

## Work या school account से sign in करना

1. Global Settings (macOS पर `Cmd+,`, Windows और Linux पर `Ctrl+,`) खोलें और **Forge connections** चुनें।
2. **Create connection** चुनें, फिर **Azure DevOps**।
3. **Organisation or server collection** में अपना संगठन भरें।
4. **Connect Azure DevOps** चुनें। आपका browser Microsoft का sign-in पेज खोलता है। Sign in करें और permission का अनुरोध स्वीकार करें।
5. GitComet Pro पर लौटें। कनेक्शन सहेजा जा चुका है और आपकी repositories की सूची दिखाता है।

Browser वापस GitComet Pro पर न आ पाए, तो **Use a token** से token form खोलें और **Use device sign-in** चुनें। GitComet Pro एक code दिखाता है: sign-in पेज खोलें, code भरें और अनुरोध को मंज़ूरी दें।

हो सकता है कि आपके sign in करने से पहले आपके संगठन के Microsoft Entra administrator को GitComet Pro को अनुमति देनी पड़े। Microsoft administrator की मंज़ूरी माँगे, तो अनुरोध अपने administrator को भेजें, या इसकी जगह personal access token इस्तेमाल करें।

## Personal access token बनाना

Personal access tokens आपके संगठन के भीतर हर user के लिए अलग बनते हैं। Microsoft यही कदम [Personal access tokens का इस्तेमाल](https://learn.microsoft.com/en-us/azure/devops/organizations/accounts/use-personal-access-tokens-to-authenticate) में बताता है।

1. [dev.azure.com](https://dev.azure.com) पर sign in करें और अपना संगठन खोलें।
2. **User settings** (ऊपर दाईं ओर, आपके avatar के बगल में gear वाला व्यक्ति का icon) खोलें और **Personal access tokens** चुनें।

   आप सीधे भी वहाँ जा सकते हैं:

   ```text
   https://dev.azure.com/<organization>/_usersSettings/tokens
   ```

   Azure DevOps Server पर पता `https://<server>/<collection>/_usersSettings/tokens` है।

   GitComet Pro में अपना संगठन भर देने के बाद **Create token in browser** यही पेज खोलता है।
3. **New Token** चुनें।
4. Form भरें:
   - **Name:** `GitComet Pro`, या ऐसा कोई नाम जिससे आप उसे बाद में पहचान सकें।
   - **Organization:** वह संगठन जिसमें आपकी repositories हैं। **All accessible organizations** से बचें: एक ही संगठन का token ज़्यादा सुरक्षित है, और GitComet Pro हर कनेक्शन में एक ही संगठन इस्तेमाल करता है।
   - **Expiration (UTC):** जितनी लंबी अवधि आपके संगठन की policy दे। ज़्यादा से ज़्यादा एक साल। Token की अवधि ख़त्म होने पर नया token बनाकर फिर से जोड़ें।
   - **Scopes:** **Custom defined** चुनें और अगले section के scopes चुनें। **Full access** न चुनें।
5. **Create** चुनें, फिर token को तुरंत copy करें। Azure DevOps उसे सिर्फ़ एक बार दिखाता है।

### Token के scopes

GitComet Pro को तीन scopes चाहिए। हर scope के access के स्तर से तय होता है कि कौन सी सुविधाएँ काम करेंगी।

| दायरा | Access | GitComet Pro इसे किस लिए इस्तेमाल करता है |
| --- | --- | --- |
| **Code** | **Read & write** | Repositories, pull requests, बदली हुई फ़ाइलें, टिप्पणियों के threads और branch policy के नतीजे पढ़ना। Write access के साथ टिप्पणी करना, जवाब देना, threads सुलझाना, vote देना, reviewers जोड़ना, pull requests बनाना, बदलना और complete करना, और फ़ाइलें attach करना भी। |
| **Build** | **Read & execute** | Pipelines, runs, stages, jobs और logs पढ़ना। Execute access के साथ pipeline चलाना, run रद्द करना और विफल stages को दोबारा चलाना भी। |
| **Project and Team** | **Read** | आपके संगठन के projects की सूची देखना, जिससे GitComet Pro आपकी repositories ढूँढता है, और reviewers जोड़ते समय टीम के सदस्यों की सूची देखना। |

**Project and Team** scopes की पहली सूची में नहीं है। उसे ढूँढने के लिए form के नीचे **Show all scopes** चुनें।

कम सुविधाएँ चाहिए, तो और कम permissions चुनें:

- **सिर्फ़ देखना:** Code **Read**, Build **Read**, Project and Team **Read**। आप pull requests, threads और pipelines देख सकते हैं, लेकिन कुछ भी बदलने वाला हर काम Azure DevOps की permission error के साथ विफल हो जाता है।
- **नई repositories प्रकाशित करना:** **Read & write** की जगह Code **Read, write, & manage** इस्तेमाल करें। इसकी ज़रूरत सिर्फ़ लोकल repository को नई Azure Repos repository में प्रकाशित करने के लिए है।
- **Pipelines के बिना:** **Build** न चुनें। Pull request की सुविधाएँ काम करती रहती हैं; pipeline वाले पेज Azure DevOps की permission error दिखाते हैं।

GitComet Pro को **Work Items**, **Release**, **Test Management**, **Packaging**, **Identity**, या Code के **Full** और **Status** स्तरों की ज़रूरत नहीं है।

Token से आपको Azure DevOps में अपनी permissions से ज़्यादा कभी नहीं मिलता। आप browser में किसी pull request को complete नहीं कर सकते, तो write access वाला token भी आपको ऐसा नहीं करने देगा।

## Token से जुड़ना

1. **Forge connections** में **Create connection** चुनें, फिर **Azure DevOps**, फिर **Use a token**।
2. Form भरें:
   - **Instance URL (HTTPS):** dev.azure.com के लिए खाली छोड़ें। Azure DevOps Server के लिए server का पता भरें, जैसे `https://devops.example.com`।
   - **Organisation or workspace:** आपका संगठन, या आपके server का collection।
   - **Personal / API / access token:** token paste करें।
   - **Repository URL (optional):** खाली छोड़ें।
3. **Connect with token** चुनें।

GitComet Pro Azure DevOps से यह पूछकर token जाँचता है कि वह किसका है, फिर उसे आपके ऑपरेटिंग सिस्टम के keychain में सहेजता है। Token Azure DevOps को भेजे जाने के अलावा कभी आपके डिवाइस से बाहर नहीं जाता।

## Repositories को मंज़ूरी देना

कनेक्शन सहेजे जाने पर उसकी **Repository access** सूची संगठन के हर उस project की Git repositories दिखाती है जिसे आप पढ़ सकते हैं। GitComet Pro में जिस-जिस repository का इस्तेमाल करना है उसे चुनकर इस डिवाइस पर मंज़ूरी दें। जब तक आप किसी repository को मंज़ूरी न दें, उसके बारे में Azure DevOps से कुछ लोड नहीं होता।

GitComet Pro आपके लोकल clone को उसके remote URL से Azure DevOps के साथ मिलाता है। ये सभी रूप पहचाने जाते हैं:

```text
https://dev.azure.com/contoso/Website/_git/website
https://contoso@dev.azure.com/contoso/Website/_git/website
https://contoso.visualstudio.com/Website/_git/website
git@ssh.dev.azure.com:v3/contoso/Website/website
```

## Token की अवधि ख़त्म होने पर

Azure DevOps ऐसे token को नहीं मानता जिसकी अवधि ख़त्म हो गई हो या जिसे रद्द कर दिया गया हो, और कनेक्शन पर **Reconnect required** दिखता है। इसे ठीक करने के लिए:

1. उन्हीं scopes के साथ नया token बनाएँ, या **Personal access tokens** में पुराना token खोलकर **Regenerate** चुनें।
2. GitComet Pro में कनेक्शन का मेन्यू खोलें और **Reconnect** चुनें।
3. **Use a token** चुनें, नया token paste करें, और **Reconnect with token** चुनें।
4. अपनी repositories को दोबारा मंज़ूरी दें। फिर से जोड़ने पर मंज़ूरियाँ मिट जाती हैं।

## समस्याएँ सुलझाना

**"Enter an Azure DevOps organisation or collection."** **Organisation** field खाली है। अपने Azure DevOps पते में दिया नाम भरें।

**"Connected, but repositories could not be loaded."** Token सही है, लेकिन projects या repositories की सूची नहीं देख सकता। पक्का करें कि उसमें **Project and Team: Read** और **Code: Read** हैं, और वह इसी संगठन के लिए बना है, किसी और के लिए नहीं। फिर **Refresh repositories** चुनें।

**Token तुरंत अस्वीकार हो जाता है।** जाँचें कि token का **Organization** आपके भरे हुए संगठन से मेल खाता है, और उसकी अवधि ख़त्म नहीं हुई है। आपके संगठन के administrators policy से personal access tokens पर पाबंदी भी लगा सकते हैं। उनसे पूछें कि tokens की अनुमति है या नहीं।

**Pull requests लोड होते हैं, लेकिन टिप्पणी करना या vote देना विफल होता है।** Token में सिर्फ़ Code **Read** है। Code **Read & write** के साथ नया token बनाएँ और फिर से जोड़ें।

**Pipelines लोड नहीं होतीं, या pipeline चलाना विफल होता है।** Token में **Build** नहीं है, या Build **Read** है जबकि चलाने के लिए **Read & execute** चाहिए।

**कोई repository सूची में नहीं है।** सूची में ठीक-ठाक चल रहे projects की वे Git repositories दिखती हैं जिन्हें आप पढ़ सकते हैं। पक्का करें कि आप project के सदस्य हैं, फिर **Refresh repositories** चुनें। आप **Verify repository URL** चुनकर clone URL भी paste कर सकते हैं।
