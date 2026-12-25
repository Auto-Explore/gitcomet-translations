---
title: "बदलावों की समीक्षा"
reviewedVersion: "0.4.0"
description: "GitComet में diff देखें, अलग-अलग पंक्तियाँ और hunk stage करें, revisions की तुलना करें, फ़ाइलें संपादित करें और blame से बदलावों का पता लगाएँ।"
section: Getting Started
sectionTitle: "शुरुआत करें"
sectionOrder: 3
order: 2
origin: ai
---

किसी बदली हुई फ़ाइल को चुनें, तो उसका diff खुलता है। Unstaged diff में working tree की तुलना staging area से होती है; staged diff में staging area की तुलना मौजूदा commit से होती है।

## Commit ढूँढना

इतिहास की सूची सक्रिय हो, तब `Cmd+F` या `Ctrl+F` दबाएँ। खोज पूरे इतिहास में commit के सारांश या लेखक से मिलान करती है, उन पंक्तियों में भी जो अभी लोड नहीं हुई हैं। कम से कम चार hexadecimal अक्षरों वाली सादी खोज commit SHA की शुरुआत से भी मिलान करती है। खोज को सीमित करने के लिए **Match Case**, **Whole Word** या **Regex** इस्तेमाल करें; SHA की शुरुआत से मिलान तभी होता है जब Regex बंद हो।

मिले हुए नतीजों के बीच जाने के लिए find bar में `Enter` / `Shift+Enter` या `F3` / `F2` इस्तेमाल करें। `Escape` से bar बंद होता है। किसी जाने हुए SHA, branch, tag या `HEAD~3` जैसे revision पर सीधे जाने के लिए `Cmd+G` या `Ctrl+G` इस्तेमाल करें।

macOS पर `Option+Shift+Up` / `Option+Shift+Down`, या Windows और Linux पर `Alt+Shift+Up` / `Alt+Shift+Down` पिछला या अगला commit चुनते हैं। **Commit details** के शीर्षक में ↑ और ↓ बटन भी यही करते हैं। खुला हुआ commit diff इस चुनाव के साथ चलता है और दूसरे commit में वही फ़ाइल दिखाता है।

## बदली हुई फ़ाइलों को व्यवस्थित करना

Layout बटन बारी-बारी से **Flat list**, **Tree** और **Groups** चुनता है; सीधे चुनने के लिए उस पर राइट-क्लिक करें। Groups फ़ाइलों को बदलाव के प्रकार के हिसाब से ऐसे शीर्षकों के नीचे रखता है जिन्हें समेटा जा सकता है। **Sort** मेन्यू में **Edits: Repeated first** है, जो एक जैसी हटाई और जोड़ी गई पंक्तियों वाली फ़ाइलों को साथ रखता है। यह क्रम untracked फ़ाइलों के लिए उपलब्ध नहीं है, क्योंकि उनका पंक्तियों वाला diff नहीं होता।

Global Settings → **Change tracking** में बदली हुई फ़ाइलों का डिफ़ॉल्ट layout और क्रम तय होता है। डिफ़ॉल्ट बदलने पर अलग-अलग सूचियों में किए गए चुनाव बदल जाते हैं।

## Diff पढ़ना और उसमें खोजना

Inline diff के लिए `Option+I` / `Alt+I` और साथ-साथ दिखने वाले diff के लिए `Option+S` / `Alt+S` इस्तेमाल करें। Global Settings → **Diff** में डिफ़ॉल्ट diff engine, layout, whitespace और अक्षरों के case की तुलना, दिखने वाले whitespace अक्षर, word wrap, पंक्ति संख्या, comments की शैली और scroll का तालमेल तय होता है। Diff toolbar का cog मेन्यू खुले हुए diff के लिए यही विकल्प बदलता है।

खोजने के लिए `Cmd+F` या `Ctrl+F` दबाएँ। खोज बॉक्स में **Match Case**, **Whole Word** और **Regex** मिलते हैं, और `Shift+Enter` कई पंक्तियों की खोज के लिए नई पंक्ति जोड़ता है। खोज खुली हो तो `F2` और `F3` नतीजों के बीच ले जाते हैं; वरना बदलावों के बीच।

`Option+W` / `Alt+W` whitespace अक्षरों को दिखाता या छिपाता है; यह सामग्री की तुलना में whitespace को अनदेखा करने से अलग है।

**Ignore case** डिफ़ॉल्ट रूप से बंद रहता है और उन पंक्तियों को बिना बदलाव के दिखाता है जिनमें सिर्फ़ अक्षरों के case का फ़र्क़ है। जिस समेटे हुए hunk में और कुछ न हो, उस पर **Only letter case differs.** लिखा आता है और **Show changes** मिलता है। Difftastic का नतीजा दिख रहा हो, तब यह विकल्प उपलब्ध नहीं होता, और यह खोज के **Match Case** से अलग है।

**Render comments as italic** डिफ़ॉल्ट रूप से बंद रहता है और GitComet जहाँ भी कोड को highlight करता है, वहाँ कोड के comments को italic में दिखाता है।

Marker map diff के बगल का पतला कॉलम है। यह दिखाता है कि पूरी फ़ाइल में बदलाव कहाँ हैं और जो हिस्सा दिख रहा है उसे घेरता है; किसी जगह जाने के लिए उस पर क्लिक करें। इसे cog मेन्यू में **Show marker map** से बंद करें।

फ़ाइल के actions के लिए diff toolbar में फ़ाइल के path पर क्लिक करें, या पूरा path कॉपी करने के लिए उसके बगल के copy आइकन पर क्लिक करें।

### सभी फ़ाइलों को एक साथ स्क्रॉल करना

Diff toolbar का **∞** बटन एक बार में एक फ़ाइल और **Scroll through all files** के बीच बदलता है, जो चुने हुए commit, तुलना या बदलावों की सूची की हर फ़ाइल को एक ही स्क्रॉल होने वाले दृश्य में दिखाता है। GitComet यह चुनाव याद रखता है। हर फ़ाइल के अपने context और layout controls रहते हैं; diff toolbar में **Full** या **Collapsed**, अथवा **Inline** या **Split** चुनने पर वह हर फ़ाइल पर लागू होता है।

### Diff पैनल की जगह

डिफ़ॉल्ट रूप से diff इतिहास की जगह ले लेता है। दोनों को साथ देखने के लिए diff toolbar में cog मेन्यू खोलें और **Panel position** चुनें:

- **Full screen** diff को इतिहास की जगह दिखाता है।
- **Split above**, **Split below**, **Split left** और **Split right** diff को इतिहास के बगल में रखते हैं।
- **Left edge** और **Right edge** इसे sidebar या विवरण पैनल के बाहर की तरफ़ रखते हैं।
- **External window** diff को अलग window में खोलता है, जैसे दूसरे display पर।

पैनल का आकार बदलने के लिए divider को खींचें। हर workspace अपनी जगह और आकार याद रखता है। बाहरी window बंद करने पर diff भी बंद हो जाता है। वह window खुली हो, तो बदली हुई फ़ाइल पर `Enter` keyboard को diff में ले जाता है और `Escape` उसे मुख्य window में लौटाता है।

## फ़ाइलों और बदलावों के बीच जाना

Focus diff में हो, तो arrow keys खुली हुई फ़ाइल के बदलावों के बीच ले जाती हैं:

| Keys | Focus वाले diff में असर |
| --- | --- |
| `Up` / `Down` | पिछले या अगले change block को घेरता है। पहले या आख़िरी block के बाद पिछली या अगली फ़ाइल खुलती है। |
| `PageUp` / `PageDown` | Diff को एक पेज स्क्रॉल करता है। |
| `Home` / `End` | फ़ाइल के पहले या आख़िरी change block को घेरता है। |
| `Option+Up` / `Option+Down` (Windows और Linux पर `Alt+Up` / `Alt+Down`) | जिस सूची से diff खुला है, उसकी पिछली या अगली फ़ाइल खोलता है, जैसे commit, तुलना या status की सूची। |
| `F1` / `F4` | Working copy की पिछली या अगली फ़ाइल खोलता है। |
| `Escape` | Focus को फ़ाइलों की सूची में लौटाता है। पहले यह खोज बंद करता है या फ़ाइल एडिटर से बाहर आता है। |

Focus फ़ाइलों की सूची में हो, तो `Up` / `Down`, `PageUp` / `PageDown` और `Home` / `End` फ़ाइलें चुनते हैं और हर एक को diff में खोलते हैं, और पहली या आख़िरी फ़ाइल पर रुक जाते हैं। `Enter` focus को diff में ले जाता है, या फ़ोल्डर अथवा समूह को खोलता और समेटता है; `Left` और `Right` भी उन्हें समेटते और खोलते हैं। `Cmd+F` या `Ctrl+F` focus वाली सूची को filter करता है, और `Shift+F10` चुनी हुई फ़ाइल का मेन्यू खोलता है। `Escape` इतिहास के graph पर लौटाता है।

इतिहास की सूची में `Enter` focus को चुने हुए commit की फ़ाइलों पर ले जाता है। `F6` और `Shift+F6` focus को sidebar, मुख्य pane (इतिहास या diff) और दिख रही फ़ाइल सूचियों के बीच आगे और पीछे ले जाते हैं। Conflict resolver का अपना navigation है; [कीबोर्ड शॉर्टकट](/keyboard-shortcuts/#diff-conflict) देखें।

जोड़ी गई और हटाई गई फ़ाइलें पूरी मौजूद फ़ाइल को एक ही तरफ़ दिखाती हैं, image preview में भी। ऐसे बदलावों में सामने कोई ख़ाली pane नहीं होता।

## Difftastic से syntax समझने वाले diff

GitComet में दो diff engine हैं। डिफ़ॉल्ट **Line by line** बदली हुई पंक्तियों और शब्दों की तुलना करता है। **Difftastic** दोनों संस्करणों को parse करता है और सिर्फ़ बदले हुए tokens को highlight करता है, इसलिए नई formatting या नई पंक्तियों में बँटे कोड से कम शोर होता है। डिफ़ॉल्ट engine Global Settings → **Diff** → **Diff engine** में चुनें। सिर्फ़ एक diff viewer बदलने के लिए उसके toolbar में cog मेन्यू खोलें और **Use default**, **Line by line** या **Difftastic** चुनें; यह चुनाव viewer बंद होने तक रहता है।

Difftastic split और inline दोनों layout में काम करता है, और बिना बदलाव वाले हिस्से समेटे हुए या पूरे दिख सकते हैं। दो संस्करणों में सिर्फ़ formatting का फ़र्क़ हो, तो समेटा हुआ दृश्य **No syntactic changes; text differs** बताता है और **Show full text** तथा **Show line changes** देता है। Difftastic का नतीजा दिख रहा हो, तब whitespace को अनदेखा करना उपलब्ध नहीं होता; आपकी सहेजी हुई whitespace setting बनी रहती है।

अगर Difftastic किसी फ़ाइल की तुलना नहीं कर पाता, जैसे भाषा समर्थित न हो, parse में गड़बड़ी हो, source 1 MB से बड़ा हो या तुलना में पाँच सेकंड से ज़्यादा लगें, तो viewer पंक्तियों वाला diff और वजह दिखाता है। Image, binary और conflict के दृश्य नहीं बदलते।

कुछ हिस्सा stage करना अब भी काम करता है: पूरी पंक्तियाँ चुनें, या change block के लिए gutter में दिया action इस्तेमाल करें, ताकि उन्हें stage, unstage या हटाया जा सके। Token के स्तर पर चुनाव समर्थित नहीं है। जानकारी के लिए [Difftastic गाइड](https://github.com/Auto-Explore/GitComet/blob/main/docs/difftastic.md) देखें।

## सिर्फ़ वही stage करना जो commit में होना चाहिए

GitComet में stage और unstage तीन स्तरों पर किया जा सकता है:

| दायरा | कैसे इस्तेमाल करें |
| --- | --- |
| पूरी फ़ाइल | फ़ाइल का stage या unstage action इस्तेमाल करें, या unstaged diff में `Cmd+S` / `Ctrl+S` और staged diff में `Cmd+U` / `Ctrl+U` दबाएँ। Working tree के raw diff में `Space` पास वाली फ़ाइल पर भी ले जाता है। |
| Hunk | Diff gutter में बदले हुए block का action इस्तेमाल करें, या `Up` / `Down` से block को घेरें और उसे stage करने के लिए `S` दबाएँ। |
| अलग-अलग पंक्तियाँ | Gutter में पंक्ति stage करने वाले controls इस्तेमाल करें, या पंक्तियाँ चुनकर `S` दबाएँ। Staged diff में `U` चुने हुए हिस्से को unstage करता है; unstaged diff में `U` उसे हटा देता है। |

कुछ हिस्सा stage करने के बाद staged diff की समीक्षा करें। एक ही फ़ाइल staged और unstaged दोनों सूचियों में दिख सकती है, क्योंकि उसके कुछ ही बदलाव अगले commit के लिए चुने गए हैं।

किसी hunk को हटाने पर वे बदलाव working tree से निकल जाते हैं। Unstage करने पर बदलाव disk पर रहते हैं और अगले commit से निकल जाते हैं। जिस सामग्री में अब भी conflict के निशान हैं, उसे stage करने से पहले GitComet पुष्टि माँगता है। Unstaged diff या सूची में `Cmd+U` / `Ctrl+U` पुष्टि के बाद पूरी फ़ाइल के बदलाव हटा देता है। Focus वाली फ़ाइल सूची में `Delete` वही करता है जो `Cmd+U` / `Ctrl+U`: staged सूची में चुनी हुई फ़ाइलों को unstage करता है और unstaged सूची में उन्हें हटाने के बारे में पूछता है। macOS पर `Backspace` भी काम करता है।

बदली हुई फ़ाइल को disk से हटाने के लिए उस पर राइट-क्लिक करें और **Delete file**, फिर **Move to Trash** चुनें। फ़ाइल की जो सामग्री पहले से stage है, वह stage ही रहती है।

जब stage, unstage या हटाने के बाद खुली हुई फ़ाइल में उसकी सूची का कोई बदलाव नहीं बचता, तो diff उस सूची की अगली फ़ाइल खोलता है, या आख़िर में हो तो पिछली। उसी फ़ाइल पर बने रहने के लिए Global Settings → **Change tracking** → **Automatically open the next file when the current one has no changes left** बंद करें। यह setting बंद हो, तो पूरी फ़ाइल के बदलाव हटाने पर उसका diff बंद हो जाता है। `Space` और Stage/Unstage बटन दोनों ही स्थितियों में अगली फ़ाइल पर जाते हैं।

## Diff को दूसरे टूल में खोलना

Commit की हुई, staged, unstaged या तुलना वाली फ़ाइल पर राइट-क्लिक करें और **View diff in external tool** चुनें। GitComet टूल को दोनों संस्करणों की अस्थायी copies देता है और आपकी लोकल repository नहीं बदलती। Conflict वाली फ़ाइल में **Resolve conflicts** के बगल में **Open in external merge tool** मिलता है।

GitComet आपकी Git configuration के टूल इस्तेमाल करता है: diff के लिए `diff.guitool`, फिर `diff.tool`, और merge के लिए `merge.tool` या `merge.guitool`। कोई और टूल इस्तेमाल करने के लिए Global Settings → **Diff** → **External diff command** में command लिखें, जैसे `meld $1 $2`, या **External merge command** में, जैसे `kdiff3 $1 $2 $3 -o $4`।

## Encrypt और filter की हुई फ़ाइलें

जिन फ़ाइलों को Git किसी और रूप में रखता है, जैसे git-crypt या transcrypt से encrypt की हुई फ़ाइलें, उनका पढ़ने लायक़ diff तब दिखता है जब उनके diff driver में `textconv` command हो, जैसा `git diff` में होता है। ये फ़ाइलें पूरी की पूरी ही stage, unstage और हटाई जाती हैं, और इनके लिए **Blame** उपलब्ध नहीं है। लॉक किए हुए git-crypt repository में ये फ़ाइलें binary के रूप में दिखती हैं। [Filter की हुई फ़ाइलों की गाइड](https://github.com/Auto-Explore/GitComet/blob/main/docs/filtered-files.md) देखें।

## बड़ी फ़ाइलों की समीक्षा

Git LFS और git-annex की फ़ाइलों पर बदली हुई फ़ाइलों की सूची और commit के विवरण में status के चिह्न होते हैं। उनके diff card में object की जानकारी दिखती है और यह भी कि असली सामग्री लोकल रूप से उपलब्ध है या नहीं। उनके commands चालू करने के लिए `git-lfs` या `git-annex` इंस्टॉल करें; Global Settings → **Executables** दिखाता है कि GitComet उन्हें ढूँढ पा रहा है या नहीं।

LFS फ़ाइलों के लिए diff card में **Download content** काम की फ़ाइलें बदले बिना दिख रहे revisions को fetch करता है। बदली हुई फ़ाइल की पंक्ति का download action उस फ़ाइल को डाउनलोड करके checkout करता है। LFS फ़ाइलें पूरी की पूरी ही stage और unstage होती हैं; पंक्ति और hunk के actions उपलब्ध नहीं हैं, क्योंकि Git पूरी सामग्री का सिर्फ़ pointer रखता है। Tracking, locks और transfers की जानकारी [LFS गाइड](https://github.com/Auto-Explore/GitComet/blob/main/docs/git-lfs.md) में है।

git-annex की फ़ाइलों के लिए सामग्री पाने को **Get content** और दर्ज जगहें देखने को **Where is it?** इस्तेमाल करें। git-annex sidebar और फ़ाइल मेन्यू में copy, move, drop और special remote के actions हैं। Copies की संख्या की सुरक्षा, adjusted branches और sync settings के लिए [git-annex गाइड](https://github.com/Auto-Explore/GitComet/blob/main/docs/git-annex.md) देखें।

## Commits, branches और tags की तुलना

1. पहले commit, branch या tag पर राइट-क्लिक करें, **Compare** खोलें और **Mark … for comparison** चुनें।
2. दूसरे item पर राइट-क्लिक करें, **Compare** खोलें और **Compare with …** चुनें।
3. बदली हुई फ़ाइल चुनकर उसका diff देखें।

काम पूरा होने पर उसी मेन्यू में **Clear comparison mark** चुनें। किसी revision की तुलना अपनी मौजूदा फ़ाइलों से करने के लिए वहीं **Compare with working tree** चुनें। Working tree की फ़ाइलें बदलने पर यह तुलना ताज़ा हो जाती है।

चुनी हुई फ़ाइलों के बदलाव मौजूदा branch पर लाने के लिए किसी commit या उपयुक्त तुलना में फ़ाइलें चुनें, राइट-क्लिक करें और **Apply change** या **Apply changes** चुनें। पुष्टि में पूछा जाता है कि तुरंत commit करना है या नहीं: **Yes** बदलाव लागू करके commit करता है; **No** commit बनाए बिना लागू करता है, ताकि आप पहले नतीजा देख लें। इससे चुने हुए बदलाव लागू होते हैं; हर फ़ाइल को इतिहास के पूरे snapshot से बदला नहीं जाता।

## Commit संदेश संपादित करना

कोई commit चुनें और **Commit details** में उसके संदेश के बगल की pencil पर क्लिक करें। **Summary** और **Description** संपादित करें, जो [commit बॉक्स](/getting-started/#write-the-commit-message) की तरह ही काम करते हैं, फिर **Update commit** चुनें या `Cmd+Enter` / `Ctrl+Enter` दबाएँ। **Cancel** या `Escape` संदेश के बदलाव छोड़ देता है।

संपादन उपलब्ध न हो, तो pencil का tooltip वजह बताता है। पुराने commits मौजूदा branch के लोड किए हुए, सीधी रेखा वाले इतिहास में होने चाहिए, और उनके बाद कोई ऐसा merge नहीं होना चाहिए जो दोबारा लिखने में रुकावट डाले; पहले tracked बदलावों को commit या stash करें। Merge commits और root commit तभी संपादित किए जा सकते हैं जब वे HEAD हों।

संदेश बदलने से commit दोबारा लिखा जाता है और उसके बाद के commits भी दोबारा लिखे जा सकते हैं। GitComet को पता चले कि commit पहले से सेट किए हुए upstream पर है, तो वह बदलने से पहले पुष्टि माँगता है। प्रकाशित इतिहास में बदलाव के बारे में साथियों से तालमेल कर लें; दोबारा लिखी हुई branch को push करने के लिए lease के साथ force push की ज़रूरत पड़ सकती है। Commits का क्रम बदलना, squash करना या उन्हें हटाना भी हो, तो [interactive rebase एडिटर](/getting-started/git-concepts/rebase/) इस्तेमाल करें।

## Working tree की फ़ाइल संपादित करना

बिल्ट-इन एडिटर में जाने या उससे बाहर आने के लिए `Option+E` / `Alt+E` दबाएँ, या text diff पर राइट-क्लिक करके **Edit file** चुनें। फ़ाइल के path के बगल का बिंदु बताता है कि कोई बदलाव सहेजा नहीं गया है। एडिटर में syntax highlighting है, और एडिटर खुला हो तो focus कहीं भी हो, `Cmd+S` / `Ctrl+S` से फ़ाइल सहेजी जाती है। Global Settings → **File editing** में **Auto-save edits** चालू किया जा सकता है।

सहेजने से disk पर फ़ाइल बदल जाती है। Commit करने से पहले इन बदलावों की अलग से समीक्षा करें और उन्हें stage करें। एडिटर के बाहर यही शॉर्टकट मौजूदा फ़ाइल को stage करता है।

सक्रिय repository को अपने सेट किए हुए बाहरी कोड एडिटर में खोलने के लिए `Cmd+Shift+E` / `Ctrl+Shift+E` इस्तेमाल करें। `Cmd+Shift+L` / `Ctrl+Shift+L` खुली हुई फ़ाइल को GitComet के **Files** sidebar में दिखाता है।

## फ़ाइलें और दस्तावेज़ सँभालना

**Files** sidebar में New File, New Folder, Cut, Copy, Paste, Duplicate, Rename, Trash और हमेशा के लिए हटाने की सुविधा है। फ़ाइलों पर किए गए काम बदलावों को stage किए बिना working tree को बदलते हैं। Focus explorer में हो, तो नाम बदलने के लिए `F2` और किसी समर्थित काम को वापस लेने के लिए `Cmd+Z` / `Ctrl+Z` इस्तेमाल करें। हमेशा के लिए हटाने से पहले पुष्टि माँगी जाती है और इसे वापस नहीं लिया जा सकता; फ़ाइलों के कामों का Undo इतिहास ऐप दोबारा शुरू होने पर नहीं बचता।

नीचे के bar का **Documents** बटन हाल की और बिना सहेजी फ़ाइलों की सूची खोलता है, जिसमें **Open File** और **Save All** actions हैं। Repository के बाहर के दस्तावेज़ भी खोले और संपादित किए जा सकते हैं। जो फ़ाइलें किसी repository की हैं, वे उसी repository के टैब में खुलती हैं। Clipboard, drag-and-drop और recovery की जानकारी के लिए [फ़ाइल प्रबंधन गाइड](https://github.com/Auto-Explore/GitComet/blob/main/docs/file-management.md) देखें।

फ़ाइल सीधे खोलने के लिए Documents में पूरा path या `~/` से शुरू होने वाला path लिखें। यह सूची सभी windows और sessions में हाल के 50 तक paths याद रखती है; हाल की प्रविष्टि हटाने से फ़ाइल नहीं हटती। टैब बदलने या viewer बंद करने पर बिना सहेजे buffers बने रहते हैं, पर ऐप बंद करने से पहले उन्हें सहेज लें।

Files sidebar डिफ़ॉल्ट रूप से छिपी फ़ाइलें दिखाता है, ignore की गई फ़ाइलें छिपाता है और `.git` को शामिल नहीं करता। इसके visibility controls से बदला जा सकता है कि क्या दिखे। Explorer के अंदर फ़ाइलें खींचने पर वे डिफ़ॉल्ट रूप से move होती हैं; copy करने के लिए macOS पर `Option` या Windows/Linux पर `Ctrl` दबाए रखें। किसी दूसरे ऐप से फ़ाइलें छोड़ने पर वे डिफ़ॉल्ट रूप से copy होती हैं; move करने के लिए `Shift` दबाए रखें। नाम टकराने पर GitComet दोनों रखने, बदलने या छोड़ने जैसे विकल्प देता है।

## Images और Markdown का preview

GitComet अकेली फ़ाइलों में और diff में भी images, SVG, Markdown और Mermaid diagrams दिखाता है। Raw diff में navigation और stage के controls के लिए source mode पर लौटें।

### Images

Image फ़ाइलों, image diff और image conflict के preview में zoom और pan किया जा सकता है। नीचे के bar में **Fit**, **Actual size**, 1% से 6400% तक के zoom स्तर और sampling मेन्यू है। Pan करने के लिए खींचें या स्क्रॉल करें, pointer के आसपास zoom करने के लिए स्क्रॉल करते समय `Cmd` या `Ctrl` दबाए रखें, और window में बैठाने के लिए डबल-क्लिक करें। 100% पर image का एक pixel स्क्रीन के एक असली pixel पर आता है, UI का scale कुछ भी हो।

**Auto** sampling mode 300% से नीचे image को मुलायम दिखाता है और 300% से ऊपर साफ़ pixels दिखाता है; **Smooth** और **Pixels** हर zoom पर एक ही तरीक़ा रखते हैं। यह चुनाव हर window पर लागू होता है और दोबारा शुरू करने के बाद भी बना रहता है। SVG हमेशा vector के रूप में दिखते हैं और उनका sampling मेन्यू नहीं होता।

जब दोनों revisions में image हो, तो नीचे के bar में तुलना के तीन दृश्य मिलते हैं:

| दृश्य | क्या दिखता है |
| --- | --- |
| **Side by side** | पुरानी और नई image अलग-अलग pane में। यह डिफ़ॉल्ट है। दोनों pane में zoom और pan एक साथ चलता है; हर image को अलग control देने के लिए **Linked zoom & pan** बंद करें। |
| **Swipe** | Divider के बाईं ओर पुरानी image और दाईं ओर नई। Divider को खींचें, या `Left` / `Right` दबाएँ। |
| **Transparency** | दोनों images का मिश्रण। नई image कितनी दिखे, यह बदलने के लिए slider खींचें या `Left` / `Right` दबाएँ। |

`Tab` focus को divider या slider पर ले जाता है, `Home` और `End` उसे किसी एक सिरे पर ले जाते हैं, और डबल-क्लिक उसे 50% पर लौटाता है। **Transparency grid** पारदर्शी pixels के पीछे चौख़ाना बनाता है। GitComet दृश्य और grid की setting याद रखता है।

Animated GIF या WebP के लिए **Pause to inspect** मौजूदा frame को पूरी बारीकी के साथ रोक देता है।

### Markdown

Markdown preview में आम HTML भी दिखता है, जैसे शीर्षक, ज़ोर, links, सूचियाँ, उद्धरण, कोड, तालिकाएँ और images। `<details>` वाला हिस्सा बंद शुरू होता है, जब तक उसमें `open` attribute न हो; उसे खोलने या बंद करने के लिए उसके शीर्षक पर क्लिक करें, या शीर्षक पर focus लाकर `Enter` या `Space` दबाएँ। Diff preview में हर हिस्सा खुला दिखता है।

Text चुनने के लिए खींचें, शब्द चुनने के लिए डबल-क्लिक या पंक्ति चुनने के लिए ट्रिपल-क्लिक करें, फिर `Cmd+C` / `Ctrl+C` से कॉपी करें। Link का मेन्यू खोलने के लिए उस पर क्लिक करें, या सीधे उस पर जाने के लिए `Cmd` या `Ctrl` दबाकर क्लिक करें। `Cmd+F` / `Ctrl+F` दिख रहे text में खोजता है और जिस समेटे हुए हिस्से में मौजूदा नतीजा हो, उसे खोल देता है।

### Mermaid diagrams

Markdown preview में Mermaid diagrams दिखते हैं, और GitComet अलग `.mmd` और `.mermaid` फ़ाइलों का भी preview दिखाता है। Markdown में `mermaid` या `mmd` label वाला fenced code block इस्तेमाल करें:

````markdown
```mermaid
flowchart LR
    Review --> Stage --> Commit
```
````

Diagrams browser या network service के बिना आपके कंप्यूटर पर ही बनते हैं। 50% से 400% तक zoom करने के लिए स्क्रॉल करते समय `Cmd` या `Ctrl` दबाए रखें, और 100% पर लौटने के लिए डबल-क्लिक करें। Pan करने के लिए diagram को खींचें, या उन scrollbars का इस्तेमाल करें जो diagram के अपने box से बड़ा होने पर दिखते हैं। Markdown में सामान्य स्क्रॉल से दस्तावेज़ ही स्क्रॉल होता है।

Markdown preview में हर diagram के साथ **Preview | Code** का बटन है, जो उसका source दिखाता है। 320 px से ऊँचे diagram में **Collapse diagram** bar होता है, और **Show full diagram** उसे फिर से खोल देता है। GitComet दोनों चुनाव session के अंत तक याद रखता है।

Native renderer 23 तरह के diagrams दिखाता है, जिनमें flowchart, sequence diagram और GitGraph शामिल हैं। यह mermaid.js के syntax और configuration का एक हिस्सा समर्थित करता है: असमर्थित configuration पर diagnostics मिलते हैं, और ग़लत input में उसका source और error दिखता है। Diagram का source 1 MiB तक सीमित है।

Diff और एडिटर में कई programming, configuration और markup भाषाओं के लिए syntax highlighting उपलब्ध है। नई रिलीज़ के साथ भाषाएँ बढ़ती रहती हैं; जोड़ी गई भाषाओं के लिए [changelog](https://gitcomet.dev/changelog/) देखें।

## Blame से किसी पंक्ति का पता लगाना

खुली हुई फ़ाइल के लिए **Blame / Annotate** इस्तेमाल करें, ताकि दिखे कि उसकी पंक्तियाँ किन commits से आई हैं। GitComet annotations को उनके नए या पुराने होने के हिसाब से रंग देता है और staged तथा unstaged लोकल बदलावों को अलग दिखाता है। जुड़े हुए commit पर जाने के लिए annotation चुनें, या समय के साथ हुए बदलाव देखने के लिए [फ़ाइल इतिहास](#file-history) इस्तेमाल करें।

## फ़ाइल इतिहास

**File history** बाएँ sidebar में Branches और Files के बगल में **History** टैब खोलता है। इसे diff में `Ctrl+H` से (macOS पर भी), diff या फ़ाइल के context मेन्यू में **File history** से, diff में **Working tree** revision बैज से, या command palette से खोलें, जहाँ कोई भी tracked फ़ाइल चुनी जा सकती है।

यह टैब नाम बदलने का भी ध्यान रखते हुए उन commits की सूची दिखाता है जिन्होंने फ़ाइल को बदला। किसी commit को मुख्य diff में दिखाने के लिए उसे चुनें, या टैब के filter में `Up` / `Down` इस्तेमाल करें। टैब के शीर्षक का **Diff / File** switch उस commit के बदलावों और उस commit पर पूरी फ़ाइल के बीच चुनता है। SHA, सारांश या लेखक से filter करें; `Escape` filter साफ़ करता है, और **×** बटन टैब बंद करता है। पंक्ति के context मेन्यू से revision या उसका parent खोला जा सकता है, फ़ाइल के बदलाव देखे जा सकते हैं, commit को मुख्य इतिहास में दिखाया जा सकता है या उसका SHA कॉपी किया जा सकता है। नाम बदली हुई फ़ाइल उसी नाम से खुलती है जो उस commit में था।

सभी keys की पूरी सूची के लिए [कीबोर्ड शॉर्टकट](/keyboard-shortcuts/) देखें। Conflict वाली फ़ाइलों के लिए [interactive conflict resolution](/diff-and-merge-tools/#interactive-conflict-resolution) पर आगे बढ़ें।
