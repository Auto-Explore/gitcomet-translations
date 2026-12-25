---
title: "समस्याएँ सुलझाना"
reviewedVersion: "0.3.3"
description: "GitComet की समस्याओं की वजह ढूँढें, काम की जानकारी जुटाएँ और समस्या की रिपोर्ट करें। Git के सेटअप, शुरू होने की समस्याओं, graphics, authentication और merge conflicts के लिए मदद पाएँ।"
section: Troubleshooting
sectionTitle: "समस्याएँ सुलझाना"
sectionOrder: 7
order: 1
origin: ai
---

जब GitComet उम्मीद के मुताबिक़ काम न करे, तब यह हिस्सा देखें।

इस हिस्से में:

- [Crash reports](/troubleshooting/crash-reports/)

अनचाहे merge के लिए [Merge रोकना या वापस लेना](/getting-started/undoing-a-merge/) देखें।

## सबसे पहले

देख लें कि समस्या किसी नए संस्करण में पहले ही ठीक तो नहीं हो चुकी: [changelog](https://gitcomet.dev/changelog/) में हर रिलीज़ की सूची है, और [डाउनलोड](https://gitcomet.dev/download/) पेज पर हर platform के लिए इंस्टॉल करने का तरीक़ा है।

## Git मौजूद नहीं है या बहुत पुराना है

GitComet को Git 2.53 या उससे नया संस्करण चाहिए। Global Settings → **Executables** में ऐप का दिखाया हुआ संस्करण और path जाँचें। डेस्कटॉप ऐप का environment आपके Terminal के environment से अलग हो सकता है। Git के पुराने संस्करणों पर अपडेट की सूचना दिखती है और वे सुविधाएँ बंद हो जाती हैं जिन्हें नया Git चाहिए, जैसे repository का रखरखाव।

Git को अपने आप ढूँढने के लिए **System PATH** चुनें, या उसे ख़ुद बताने के लिए **Custom executable**। Executable तक browse करें, या उसका path लिखकर **Use Path** चुनें। अगर GitComet ऐसी स्क्रीन खोले जिसमें लिखा हो कि Git उपलब्ध नहीं है, तो उसी स्क्रीन के **Open Global Settings** से path ठीक करें।

## Linux पर window नहीं खुलती

GitComet को चालू Wayland या X11 desktop session से शुरू करें। WSL में WSLg इस्तेमाल करें। सिर्फ़ Wayland वाले session को `WAYLAND_DISPLAY` और `XDG_RUNTIME_DIR` दोनों चाहिए; X11 को `DISPLAY` चाहिए।

मुख्य window न खुले, तो GitComet का error message हर मूल वजह बताता है; रिपोर्ट में उसे पूरा शामिल करें।

अगर Debian या Ubuntu पर ख़ुद इंस्टॉल की हुई binary बताए कि Fontconfig, XCB, XKB, Vulkan, EGL या Wayland की कोई library नहीं है, तो [Linux की इंस्टॉलेशन गाइड](/installation/linux/) में दी गई runtime libraries इंस्टॉल करें। उसमें command भी है और उन सिस्टम के लिए दूसरे तरीक़े भी, जो AppImage नहीं चला सकते।

## `gitcomet` चलाने के बाद Terminal में कुछ नहीं दिखता

Linux और macOS पर Terminal से शुरू किया गया `gitcomet` अपनी window खुलते ही Terminal से अलग हो जाता है, इसलिए बाद का log output वहाँ नहीं दिखता और command तुरंत पूरी हो जाती है। समस्या को दोहराते समय GitComet को Terminal से जोड़े रखने के लिए `gitcomet --foreground` चलाएँ, या `GITCOMET_FOREGROUND=1` सेट करें। अगर command code 2 के साथ ख़त्म हो, तो GitComet window खुलने से पहले ही fail हो गया; error Terminal में दिखता है।

## Windows पर graphics की समस्याएँ

शुरू होते समय या चलते हुए DirectX 12 fail हो जाए, तो GitComet अपने आप DirectX 11 पर चला जाता है और उसी का इस्तेमाल करता रहता है। ख़ुद चुनने के लिए Global Settings → **General** → **Graphics** → **Graphics renderer** खोलें, **DirectX 11 — compatibility** चुनें और ऐप दोबारा शुरू करें। Driver अपडेट करने के बाद DirectX 12 को फिर आज़माने के लिए **Automatic** चुनें और दोबारा शुरू करें; सहेजी हुई DirectX 11 की पसंद अपने आप नहीं हटती। [Windows का graphics renderer](/installation/windows/#graphics-renderer) देखें।

अगर GitComet, Global Settings खुलने से पहले ही fail हो जाए, तो उसे PowerShell से कुछ समय के लिए दूसरे renderer के साथ शुरू करें:

```powershell
$env:GPUI_WINDOWS_RENDERER = "dx11"
gitcomet.exe
```

Executable `PATH` में न हो, तो उसका पूरा path लिखें। यह बदलाव सिर्फ़ उस shell session तक रहता है और renderer की सहेजी हुई पसंद को नहीं बदलता।

## Repository के रखरखाव के सुझाव

Global Settings → **Maintenance** में **Recommend repository maintenance** है। GitComet दिन में एक बार देखता है कि Git रखरखाव का सुझाव दे रहा है या नहीं, और उसे चलाने का विकल्प देता है; वह रखरखाव अपने आप शुरू नहीं करता। सुझाव बंद करने के लिए यह setting बंद करें, या किसी एक repository को छोड़ने के लिए उसके Git config में `maintenance.auto` को `false` करें। इस सुविधा के लिए Git 2.53 या उससे नया संस्करण चाहिए।

## Fetch, pull, push या clone fail हो जाता है

Remote URL और authentication का सवाल जाँचें। SSH remotes के लिए पक्का करें कि मेल खाती public key आपकी Git होस्टिंग सेवा पर दर्ज है और private key आपके SSH सेटअप को मिल रही है। [SSH keys](/getting-started/ssh-keys/) देखें।

Global Settings → **Security / Privacy** से तय होता है कि Git के कौन से transport protocols चल सकते हैं। Submodule के काम चलाने से पहले GitComet आपसे repository पर भरोसा करने के बारे में भी पूछ सकता है। कोई काम रोक दिया जाए, तो सवाल और उससे जुड़ी repository देखें।

Pull बंद दिखे, तो उसका tooltip पढ़ें और देखें कि मौजूदा branch का कोई fetch किया हुआ upstream किसी नाम वाले remote पर है या नहीं। सिर्फ़ उसी नाम की remote branch होना काफ़ी नहीं है। [Pull](/getting-started/git-concepts/fetch-pull-and-push/#pull) देखें।

अपने आप होने वाला fetch fail हो जाए, तो वजह पढ़ने के लिए **Pull** dropdown खोलें। अपने आप होने वाला fetch authentication के सवाल नहीं दिखाता; sign-in पूरा करने और रुके हुए remote को फिर चालू करने के लिए **Fetch all** इस्तेमाल करें। [अपने आप fetch](/getting-started/git-concepts/fetch-pull-and-push/#automatic-fetch) देखें।

Output या प्रगति के बिना 300 सेकंड बीतने पर Git command का समय ख़त्म हो जाता है। चालू transfer इससे ज़्यादा देर चल सकते हैं। यह सीमा बदलने के लिए GitComet शुरू करने वाले environment में `GITCOMET_GIT_COMMAND_TIMEOUT_SECS` सेट करें। Command, आख़िरी प्रगति और दर्ज output देखने के लिए **Git activity** खोलें। **Stop** काम को रद्द करता है, पर जो काम पूरा हो चुका है उसे वापस नहीं करता।

## WSL repository के बदलाव नहीं दिखते

WSL share, जैसे `\\wsl.localhost\` या `\\wsl$\`, से खोली गई repository के लिए Windows फ़ाइल बदलने की सूचना नहीं भेज सकता। GitComet की window पर दोबारा focus आने पर वह इन repositories में बदलाव देखता है। बदली हुई फ़ाइलों की सूची में कटी हुई आँख का निशान और तुरंत जाँचने के लिए **Refresh** बटन दिखता है।

## पीछे वाला टैब चुनने पर फिर से लोड होता है

Memory और खुली फ़ाइलों को सीमित रखने के लिए हर window चालू repository और हाल में इस्तेमाल हुए दो और टैब तैयार रखती है। बाक़ी टैब अपना लोड किया हुआ डेटा छोड़ देते हैं और दोबारा चुनने पर उसे फिर से लोड करते हैं; उनका selection, navigation और खुले दस्तावेज़ बने रहते हैं। जिस टैब में pull, push या commit जैसा कोई काम चल रहा हो, वह काम पूरा होने तक लोड रहता है।

अगर सिस्टम में file descriptors ख़त्म हो जाएँ ("Too many open files"), तो GitComet निष्क्रिय टैब को 30 सेकंड के लिए छोड़ देता है और चालू टैब को दोबारा खोलता है। शुरू होते समय GitComet अपनी खुली फ़ाइलों की सीमा को सिस्टम की hard limit के अंदर रहते हुए 8192 की ओर बढ़ाता है। बहुत सारी बड़ी repositories खुली होने पर भी यह error आता रहे, तो कुछ टैब बंद करें या अपने session की hard limit बढ़ाएँ।

## ग़लत branch merge करने के बाद Abort merge नहीं दिखता

Merge चलते समय **Abort merge**, **MERGING** के बगल में दिखता है। जो merge बिना conflict के पूरा हो जाए, fast-forward समेत, उसमें रोकने के लिए कुछ नहीं बचता। Merge से पहले आपकी मौजूदा branch जिस commit पर थी, उस पर राइट-क्लिक करके reset mode चुनें, या उस commit से नई branch बनाएँ। Reset करने से पहले [Merge रोकना या वापस लेना](/getting-started/undoing-a-merge/) देखें, ख़ासकर अगर आपके लोकल बदलाव हैं या आप merge को push कर चुके हैं।

## Merge का नतीजा सहेजा नहीं जा रहा

जब तक नतीजे में अनसुलझे conflicts हों, merge वाला दृश्य उसे सहेजने नहीं देता। बचे हुए conflicts ढूँढने के लिए `Shift+F2` / `Shift+F3` इस्तेमाल करें, सही input चुनें या output बदलें, फिर सहेजें। Repository में **Save & stage** फ़ाइल को Git में भी resolved के रूप में दर्ज करता है। [Interactive conflict resolution](/diff-and-merge-tools/#interactive-conflict-resolution) देखें।

## Commit signature के बैज नहीं दिखते

Global Settings → **Git log** → **Verify commit signatures** चालू करें। जाँच बंद रहने पर **Executables** में **GPG** और **ssh-keygen** के आगे **Not checked** दिखता है। पक्का करें कि signature के format वाला verifier इंस्टॉल है और उसे signer की public key मिल रही है। Verifier की settings, बैज के मतलब और cache किए हुए नतीजे ताज़ा करने के तरीक़े के लिए [Commit signature के बैज](/getting-started/git-concepts/history-and-head/#commit-signature-badges) देखें।

## Difftastic लाइन वाला diff दिखाता है

Difftastic किसी फ़ाइल की तुलना न कर पाए, तो viewer लाइन वाले engine पर चला जाता है और वजह दिखाता है। वजहों में असमर्थित भाषा, parse error, 1 MB से बड़ी source फ़ाइल और पाँच सेकंड से ज़्यादा चलने वाली तुलना शामिल हैं। बाक़ी फ़ाइलों के लिए Difftastic की आपकी पसंद बनी रहती है। [Difftastic से syntax समझने वाले diff](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic) देखें।

## अपनी थीम नहीं दिखती

`.json` bundle को [user themes directory](/themes/custom-themes/#theme-file-location) में रखें, `"schema_version": 2` लिखें, और ऐसा फ़ाइल नाम और theme key दें जो किसी बिल्ट-इन थीम से न टकराए। Global Settings → **Appearance** छोड़ी गई फ़ाइलों और थीम को उनके path और वजह के साथ दिखाता है। बिल्ट-इन थीम बढ़ने से `github.json`, `nord.json`, `catppuccin.json` और `eldritch.json` जैसे फ़ाइल नाम अब आरक्षित हैं; टकराने वाली फ़ाइल का नाम बदलें और उसकी थीम को अलग keys दें। [थीम की जाँच](/themes/custom-themes/#overrides-and-validation-behavior) देखें।

## दोहराई जा सकने वाली समस्या की रिपोर्ट करना

[GitHub issue](https://github.com/Auto-Explore/GitComet/issues) में अपना GitComet संस्करण, operating system, Git संस्करण, इंस्टॉल करने का तरीक़ा, ठीक-ठीक error और समस्या दोहराने के कदम लिखें। ऐप अचानक बंद हुआ हो, तो [crash report और log फ़ाइलें](/troubleshooting/crash-reports/) इस्तेमाल करें।
