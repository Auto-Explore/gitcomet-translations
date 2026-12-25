---
title: "Single sign-on"
navTitle: "Single sign-on"
description: "अपने संगठन के OpenID Connect identity provider को GitComet Pro से जोड़ें, अपने ईमेल domain को सत्यापित करें और single sign-on अनिवार्य करें। इसमें Microsoft Entra ID, Okta, Google Workspace और Keycloak के लिए claims और token की configuration शामिल है।"
section: GitComet Pro
sectionTitle: "GitComet Pro"
sectionOrder: 8
order: 8
origin: ai
---

Single sign-on से आपके GitComet Pro संगठन के लोग GitComet Pro पासवर्ड के बजाय आपकी कंपनी के identity provider से sign in करते हैं। आप account app में provider को ख़ुद जोड़ते हैं, साबित करते हैं कि कंपनी का ईमेल domain आपका है, और फिर हर सदस्य के लिए single sign-on अनिवार्य कर सकते हैं।

GitComet Pro ऐसे हर identity provider के साथ काम करता है जो **OpenID Connect (OIDC)** का इस्तेमाल करता है, जैसे Microsoft Entra ID, Okta, Google Workspace और Keycloak। SAML समर्थित नहीं है।

## शुरू करने से पहले

आपको चाहिए:

- सीटों वाला **संगठन लाइसेंस** ([plans](../getting-started/#plans) देखें)। जब तक संगठन के पास सीटें नहीं हैं, single sign-on पेज सिर्फ़ यह दिखाता है कि उसमें क्या मिलता है, और हर बदलाव के लिए सीटें ज़रूरी हैं।
- संगठन का **admin** होना। सदस्यों को single sign-on पेज नहीं दिखता।
- अपने खाते पर **दूसरा factor** (authenticator app या security key)। Single sign-on में बदलाव करते समय इसकी पुष्टि माँगी जाती है, और इसके बिना single sign-on अनिवार्य नहीं किया जा सकता।
- ऐप रजिस्टर करने के लिए अपने identity provider के admin console की पहुँच।
- एक TXT record जोड़ने के लिए अपने domain के DNS की पहुँच।

[pro.gitcomet.dev/app](https://pro.gitcomet.dev/app) पर account app खोलें, **Organisation** पर जाएँ और **Single sign-on** टैब चुनें। सीधा पता है [pro.gitcomet.dev/app/organisation/sso](https://pro.gitcomet.dev/app/organisation/sso)।

## यह कैसे काम करता है

1. आप अपने identity provider में GitComet Pro को एक ऐप के रूप में रजिस्टर करते हैं और उसकी जानकारी **Single sign-on** पेज पर भरते हैं।
2. आप अपनी कंपनी का ईमेल domain, जैसे `example.com`, जोड़ते हैं और DNS TXT record से साबित करते हैं कि वह आपका है।
3. जब कोई सत्यापित domain के पते से sign in करता है, तो GitComet Pro उसे आपके identity provider पर भेजता है। आपका provider उसकी पहचान जाँचता है और GitComet Pro को बताता है कि वह कौन है।
4. चाहें, तो सत्यापित domain के लोग पहली बार sign in करने पर अपने आप संगठन में जुड़ जाते हैं, जब तक सीटें बची हों।
5. चाहें, तो आप single sign-on अनिवार्य कर सकते हैं, ताकि सत्यापित domain के सदस्य पासवर्ड से sign in न कर सकें।

सत्यापित होने तक कोई domain किसी को आगे नहीं भेजता। एक सत्यापित domain सिर्फ़ एक GitComet Pro संगठन का होता है।

## चरण 1: अपने identity provider में GitComet Pro को रजिस्टर करना

अपने identity provider में इन settings के साथ एक ऐप बनाएँ (इसे अक्सर *app registration*, *app integration* या *client* कहा जाता है):

| Setting | मान |
| --- | --- |
| Protocol | OpenID Connect |
| ऐप का प्रकार | Web application, जिसे confidential client भी कहते हैं, **client secret** के साथ |
| Grant type | Authorization code. GitComet Pro हमेशा PKCE (`S256`) जोड़ता है |
| Redirect URI | Single sign-on पेज पर **Register this redirect URL with your identity provider** के नीचे दिखाया गया URL |
| Scopes | `openid`, `profile`, `email` |

Redirect URL को उसके बगल के कॉपी बटन से कॉपी करें, ताकि उसके साथ कोई ख़ाली जगह या नई पंक्ति न आए। Public clients (बिना client secret के) और implicit flow समर्थित नहीं हैं।

काम पूरा होने पर अपने provider से ये तीन मान लिख लें: **issuer URL**, **client ID** और **client secret**।

## Claims और token की configuration

Single sign-on के ज़्यादातर setup यहीं ग़लत होते हैं, इसलिए जाँच करने से पहले इसे पढ़ लेना अच्छा है।

### GitComet Pro claims कहाँ से पढ़ता है

GitComet Pro व्यक्ति के claims आपके provider के **userinfo endpoint** से पढ़ता है, यानी वह endpoint जिसका नाम provider के discovery document (`<issuer>/.well-known/openid-configuration`) में `userinfo_endpoint` है। वह ID token से profile claims **नहीं** पढ़ता।

इसलिए जो claim आप सिर्फ़ ID token में जोड़ते हैं, जैसे "optional claims" या "token configuration" स्क्रीन से, वह GitComet Pro को नहीं दिखता। पक्का करें कि `openid`, `profile` और `email` scopes मिलने पर userinfo से नीचे दिए claims लौटते हैं।

### Claims की सूची

| Claim | ज़रूरी | GitComet Pro इसका क्या करता है |
| --- | --- | --- |
| `sub` | हाँ | आपके provider पर व्यक्ति की स्थायी पहचान। यह उसके GitComet Pro खाते को आपके provider से जोड़ती है: बाद के हर sign in में वही `sub` आना चाहिए। |
| `email` | हाँ | व्यक्ति का ईमेल पता। सत्यापित domain में यही पते का सबूत है: व्यक्ति ठीक इसी पते से sign in करता है और उसे पुष्टि कोड नहीं भेजा जाता। |
| `given_name`, `family_name` | नहीं | खाते पर पहला नाम और उपनाम, जो खाता बनते समय तय होते हैं। |
| `name` | नहीं | पहला नाम और उपनाम न होने पर दिखने वाले नाम के लिए इस्तेमाल होता है। |
| `email_verified` | नहीं | सत्यापित domain में ज़रूरी नहीं। किसी दूसरे domain के पते के लिए, `true` होने पर पुष्टि कोड की ज़रूरत नहीं पड़ती; वरना GitComet Pro एक कोड ईमेल करता है। |

इससे कुछ बातें निकलती हैं:

- **पता ठीक-ठीक मेल खाना चाहिए।** सत्यापित domain में कोई उस पते से अलग पता नहीं भर सकता जो आपका provider भेजता है। ऐसा करने पर यह संदेश दिखता है: *"the address must be the one your identity provider signed in with."*
- **`email` नहीं, तो खाता नहीं।** आपका provider किसी के लिए `email` न भेजे, तो वह व्यक्ति सत्यापित domain में sign in पूरा नहीं कर सकता। जाँच लें कि GitComet Pro इस्तेमाल करने वाले हर व्यक्ति का ईमेल पता आपकी directory में है।
- **`sub` को स्थिर रखें।** कई providers हर ऐप के लिए अलग `sub` जारी करते हैं। आप ऐप को हटाकर नया रजिस्टर करें, तो मौजूदा लोगों को नया `sub` मिल सकता है और वे अपने खातों तक नहीं पहुँच पाएँगे। Credentials बदलने के लिए उसी ऐप में नया client secret बनाएँ।
- **नाम एक ही बार लाए जाते हैं।** GitComet Pro खाता बनते समय नाम कॉपी करता है। आपके provider में बाद के बदलाव कॉपी नहीं होते, इसलिए लोग GitComet Pro में अपना नाम ख़ुद बदल सकते हैं।

### Issuer URL

Issuer ऐसा `https://` URL होना चाहिए जो `/.well-known/openid-configuration` पर OpenID Connect discovery document देता हो, और उसका `issuer` मान आपके भरे मान से ठीक-ठीक मेल खाना चाहिए। GitComet Pro ऐसे issuer को मना कर देता है जिसका host किसी private network पते पर resolve होता हो, इसलिए provider तक इंटरनेट से पहुँचा जा सकना चाहिए।

## चरण 2: GitComet Pro में कनेक्शन सहेजना

**Single sign-on** पेज पर, **Connection** के नीचे, ये भरें:

- **Display name**: वह नाम जो लोगों को sign-in पेज पर दिखता है, जैसे "Example Microsoft"।
- **Issuer URL (https)**: चरण 1 से।
- **Client ID**: चरण 1 से।
- **Client secret**: चरण 1 से।

**Save connection** चुनें और अपने दूसरे factor की पुष्टि करें। जब तक कोई इस कनेक्शन से sign in न करे, इस पर **Waiting for the first sign-in** दिखता है।

Client secret, GitComet Pro की identity service को एक ही बार दिया जाता है और फिर कभी नहीं दिखाया जाता। बाद में दिखने वाला नाम, issuer या client ID बदलने के लिए fields बदलें और सहेजें; मौजूदा secret रखने के लिए **Client secret** को ख़ाली छोड़ दें। Secret बदलने के लिए अपने provider में नया secret बनाएँ, उसे यहाँ चिपकाएँ और पुराने की अवधि ख़त्म होने से पहले सहेज लें।

## चरण 3: अपने ईमेल domain को सत्यापित करना

**Company email domains** के नीचे अपना domain, जैसे `example.com`, भरें और **Add domain** चुनें। GitComet Pro एक TXT record दिखाता है जिसे आपको प्रकाशित करना है:

| Field | मान |
| --- | --- |
| नाम | `_gitcomet-verify.example.com` |
| मान | `gitcomet-verify=` और उसके बाद आपके संगठन का अपना अलग token |

हर मान को ठीक-ठीक कॉपी करने के लिए कॉपी बटन इस्तेमाल करें। Record को अपने DNS provider में जोड़ें, फिर **Verify** चुनें। Record अभी न दिख रहा हो, तो पेज **Verification failed** दिखाता है और record स्क्रीन पर बना रहता है। DNS के बदलाव फैलने में समय लग सकता है; थोड़ा इंतज़ार करके फिर कोशिश करें।

जानने लायक कुछ बातें:

- एक संगठन 20 तक domains सत्यापित कर सकता है। आपके लोगों के पतों में इस्तेमाल होने वाला हर domain जोड़ें, जैसे `example.com` और `example.co.uk`।
- आपके zone में उसी नाम पर दूसरे TXT records भी हो सकते हैं। GitComet Pro अपने मान से ठीक-ठीक मेल खाने वाला record खोजता है।
- **Record को वहीं रहने दें।** GitComet Pro हर सत्यापित domain को हर 30 दिन में फिर से जाँचता है। Record न मिले, तो domain सत्यापित नहीं रहता, अपने आप जुड़ना और अनिवार्य single sign-on बंद हो जाते हैं, और संगठन के admins को ईमेल भेजा जाता है।

## चरण 4: Sign-in की जाँच करना

कनेक्शन सहेजने के बाद पेज पर **Test sign-in** link दिखता है। वह आपके संगठन का sign-in पेज नए टैब में खोलता है। अपने identity provider के ऐसे खाते से sign in करें जिसका ईमेल पता किसी सत्यापित domain का हो।

पहला सफल sign-in कनेक्शन पर **Verified** का निशान लगा देता है। वह विफल हो, तो [आम समस्याएँ](#common-problems) देखें।

## चरण 5: तय करना कि कौन जुड़ सकता है और सदस्य कैसे sign in करें

**Access** के नीचे दो switch हैं।

### सत्यापित domain के लोगों को अपने आप जुड़ने देना

"Let people at a verified domain join automatically" switch शुरू में बंद रहता है। इसे चालू करने पर, जो व्यक्ति सत्यापित domain के पते के साथ पहली बार आपके provider से sign in करता है, वह सदस्य के रूप में संगठन में जुड़ जाता है, बशर्ते कोई सीट ख़ाली हो। अपने आप जुड़ने से कभी कोई सीट नहीं ख़रीदी जाती: सभी सीटें भरी हों, तो व्यक्ति sign in तो कर लेता है, लेकिन उसे लाइसेंस तब तक नहीं मिलता जब तक आप सीटें न जोड़ें या कोई सीट ख़ाली न करें।

यह बंद हो, तो लोगों को हमेशा की तरह **Invitations** टैब से बुलाएँ।

### सदस्यों के लिए single sign-on अनिवार्य करना

"Require single sign-on for members" चालू होने पर, सत्यापित domain के पते वाले सदस्यों को आपके identity provider से ही sign in करना होता है। GitComet Pro उनका पासवर्ड, passkey, पासवर्ड बनाना और पासवर्ड वापस पाना स्वीकार नहीं करता, और sign-in पेज पर ये विकल्प छिपा देता है। इसे चालू करते ही सदस्यों के वे मौजूदा sessions ख़त्म हो जाते हैं जो आपके provider से शुरू नहीं हुए थे।

आप इसे तभी चालू कर सकते हैं जब:

- कोई इस कनेक्शन से sign in कर चुका हो (चरण 4),
- कम से कम एक domain सत्यापित हो, और
- आपके अपने खाते पर दूसरा factor हो।

इनमें से जो अभी बाक़ी है, पेज उसे दिखाता है।

**Admins के पास दूसरा रास्ता रहता है।** Admins अब भी अपने पासवर्ड और दूसरे factor से sign in कर सकते हैं, इसलिए आपके identity provider के बंद पड़ने से आपका संगठन बाहर नहीं रह जाता। इसी वजह से, जब तक single sign-on अनिवार्य है, किसी सदस्य को admin तभी बनाया जा सकता है जब उसके पास दूसरा factor हो, और आख़िरी सत्यापित domain हटाया नहीं जा सकता।

## हर provider की गाइड

### Microsoft Entra ID

1. [Microsoft Entra admin center](https://entra.microsoft.com) में **Identity → Applications → App registrations → New registration** पर जाएँ।
2. एक नाम भरें, जैसे "GitComet Pro"।
3. **Supported account types** के नीचे **Accounts in this organizational directory only** (एक ही tenant) चुनें।
4. **Redirect URI** के नीचे platform **Web** चुनें और single sign-on पेज का redirect URL चिपकाएँ। **Register** चुनें।
5. **Certificates & secrets → Client secrets → New client secret** पर जाएँ। Secret का **Value** कॉपी करें (*Secret ID* नहीं)। Entra के secrets की अवधि ज़्यादा से ज़्यादा 24 महीने में ख़त्म हो जाती है; उसे बदलने के लिए अपने कैलेंडर में reminder लगा लें।
6. **Overview** से **Application (client) ID** और **Directory (tenant) ID** कॉपी करें।
7. GitComet Pro में यह issuer इस्तेमाल करें:

   ```text
   https://login.microsoftonline.com/<Directory (tenant) ID>/v2.0
   ```

   Tenant ID की जगह `common` या `organizations` इस्तेमाल न करें। ये endpoints आपके tenant के issuer के बजाय issuer का एक template देते हैं, और sign-in की जाँच विफल हो जाती है।

**Entra ID में claims.** Entra का userinfo endpoint `sub`, `name`, `given_name`, `family_name` और `email` लौटाता है। वह `email` सिर्फ़ उस user के लिए लौटाता है जिसका ईमेल पता है। Microsoft के दस्तावेज़ बताते हैं कि userinfo का जवाब बदला नहीं जा सकता:

- **हर user का Email field जाँचें** जो sign in करेगा: **Users** में user को खोलें, फिर **Properties → Contact information → Email**। Mailbox वाले users में यह आम तौर पर पहले से होता है; बिना mailbox वाले खातों में अक्सर नहीं होता।
- **Token configuration के optional claims से मदद नहीं मिलती।** वे ID token और access token बदलते हैं, और GitComet Pro उनमें से profile claims नहीं पढ़ता। आपको कोई optional claim जोड़ने की ज़रूरत नहीं है।
- **Entra `email_verified` नहीं भेजता।** सत्यापित domain में इससे फ़र्क़ नहीं पड़ता। जिसका Entra ईमेल ऐसे domain पर है जिसे आपने सत्यापित नहीं किया, उसे इसके बजाय पुष्टि कोड मिलता है।
- **`sub` उसी app registration का होता है।** जब तक आप single sign-on इस्तेमाल करते हैं, वही app registration रखें, और उसे बदलने के बजाय उसका secret बदलें।

Microsoft Graph की default delegated permission **User.Read** काफ़ी है; अतिरिक्त permissions के लिए admin की सहमति की ज़रूरत नहीं। GitComet Pro कौन इस्तेमाल कर सकता है, इसे सीमित करने के लिए **Enterprise applications** खोलें, ऐप खोजें, **Properties → Assignment required?** को **Yes** करें, और **Users and groups** के नीचे users या groups चुनें।

### Okta

1. Okta Admin Console में **Applications → Applications → Create App Integration** पर जाएँ।
2. **OIDC - OpenID Connect** और **Web Application** चुनें।
3. **Grant type** के नीचे **Authorization Code** रहने दें।
4. **Sign-in redirect URIs** के नीचे single sign-on पेज का redirect URL चिपकाएँ। Sign-out का नमूना URI न चाहिए, तो उसे हटा दें।
5. **Assignments** के नीचे चुनें कि ऐप कौन इस्तेमाल कर सकता है, फिर सहेजें।
6. ऐप के **General** टैब से **Client ID** और एक **Client secret** कॉपी करें।
7. Issuer के रूप में अपने Okta संगठन का URL इस्तेमाल करें, जैसे `https://example.okta.com`। आप custom authorization server इस्तेमाल करते हों, तो उसका issuer इस्तेमाल करें, जैसे `https://example.okta.com/oauth2/default`।

`email` और `profile` scopes मिलने पर Okta का userinfo endpoint `email`, `email_verified` और profile के नाम लौटाता है। पक्का करें कि हर user का **Primary email** आपके सत्यापित domain का पता है।

### Google Workspace

1. [Google Cloud console](https://console.cloud.google.com) में अपने Workspace संगठन का कोई project चुनें या नया बनाएँ।
2. **Google Auth Platform** (OAuth सहमति स्क्रीन) खोलें। **Audience** के नीचे **Internal** चुनें, ताकि सिर्फ़ आपके Workspace के खाते sign in कर सकें।
3. **Clients** के नीचे **Create client** चुनें, **Web application** चुनें, और **Authorized redirect URIs** के नीचे single sign-on पेज का redirect URL जोड़ें।
4. **Client ID** और **Client secret** कॉपी करें।
5. Issuer `https://accounts.google.com` इस्तेमाल करें।

Google का userinfo endpoint Workspace खातों के लिए `email`, `email_verified` और profile के नाम लौटाता है। किसी अतिरिक्त configuration की ज़रूरत नहीं है।

### Keycloak

1. जिस realm में आपके लोग sign in करते हैं, उसमें **Clients → Create client** पर जाएँ।
2. **OpenID Connect** चुनें और एक client ID भरें, जैसे `gitcomet-pro`।
3. **Client authentication** चालू करें, और सिर्फ़ **Standard flow** को चालू रखें।
4. **Valid redirect URIs** के नीचे single sign-on पेज का redirect URL चिपकाएँ।
5. चाहें, तो **Advanced → Proof Key for Code Exchange Code Challenge Method** के नीचे **S256** चुनें। GitComet Pro हमेशा PKCE challenge भेजता है।
6. Client के **Credentials** टैब से secret कॉपी करें।
7. Realm का issuer इस्तेमाल करें: `https://<keycloak host>/realms/<realm>`।

`profile` और `email` client scopes को client पर **Default** के रूप में लगा रहने दें। हर user के लिए **Email** ज़रूरी है। जिन users के पते सत्यापित domain के नहीं हैं, उनके लिए **Email verified** चालू करें, वरना उन्हें पुष्टि कोड मिलेगा।

## आम समस्याएँ

**कंपनी के पते से sign in करने वाला व्यक्ति identity provider पर नहीं भेजा जाता।** Domain अभी सत्यापित नहीं है, या पता किसी दूसरे domain का है। जाँचें कि **Company email domains** के नीचे domain पर **Verified** दिख रहा है।

**Verify पर "Verification failed" दिखता है।** GitComet Pro को TXT record अभी नहीं मिला। Record का नाम और मान पेज से मिलाएँ, बिना अतिरिक्त quotes या ख़ाली जगह के, और DNS फैल जाने के बाद फिर कोशिश करें। आप `dig TXT _gitcomet-verify.example.com` या `nslookup -type=TXT _gitcomet-verify.example.com` से ख़ुद भी जाँच सकते हैं।

**"The address must be the one your identity provider signed in with."** भरा गया पता उस `email` से अलग था जो आपके provider ने भेजा, या आपके provider ने कोई `email` नहीं भेजा। Entra ID में user का Email field जाँचें। बाक़ी जगह जाँचें कि `email` scope मिला है और userinfo `email` लौटाता है।

**लोगों से कोड के ज़रिए ईमेल की पुष्टि करने को कहा जाता है।** उनका पता सत्यापित domain का नहीं है, और आपके provider ने `email_verified: true` नहीं भेजा। Domain को सत्यापित करें, या उनसे एक बार कोड भरने को कहें।

**"Require single sign-on for members" चालू नहीं होता।** जो बाक़ी है, पेज उसे दिखाता है: एक सफल जाँच sign-in, एक सत्यापित domain, या आपके अपने खाते पर दूसरा factor।

**किसी को identity provider से हटा दिया गया, लेकिन वह अब भी GitComet Pro इस्तेमाल कर सकता है।** अपने provider से किसी को हटाने पर उसका अगला sign-in रुक जाता है। पहले से खुला session अपनी अवधि ख़त्म होने तक चलता है। उसे GitComet Pro में संगठन से भी हटाएँ, जिससे उसकी सीट भी ख़ाली हो जाती है।

**Provider में ऐप दोबारा बनाने के बाद sign-in विफल होता है।** नया ऐप लोगों को नया `sub` दे सकता है, जो उनके खातों से मेल नहीं खाता। हो सके तो मूल ऐप पर लौटें। वरना सहायता टीम से संपर्क करें।

समस्या न सुलझे, तो संगठन के नाम और error में दिखे reference (अगर हो) के साथ [gitcomet@gitcomet.dev](mailto:gitcomet@gitcomet.dev) पर संपर्क करें।
