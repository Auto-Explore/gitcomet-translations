---
title: "Diff और merge टूल"
description: "GitComet को Git के अलग difftool या mergetool की तरह इस्तेमाल करें, बिना ग्राफ़िकल इंटरफ़ेस के या GUI के साथ। Git integration सेट करें, फ़ाइलों की तुलना करें और conflicts को interactive तरीके से सुलझाएँ।"
section: Diff and Merge Tools
sectionTitle: "Diff और merge टूल"
sectionOrder: 4
order: 1
origin: ai
---

## Git difftool / mergetool के रूप में इस्तेमाल

GitComet को एक अलग diff और merge टूल की तरह इस्तेमाल किया जा सकता है, जिसे `git difftool` और `git mergetool` चलाते हैं।

इसमें command line पर काम के लिए **बिना ग्राफ़िकल इंटरफ़ेस** वाला mode और interactive window के लिए **GUI** mode, दोनों हैं। आप repository browser के अंदर भी सीधे conflicts सुलझा सकते हैं।

## Interactive conflict resolution

1. अपने repository में conflict वाली फ़ाइल चुनें, या नीचे का सेटअप पूरा करने के बाद `git mergetool --gui` चलाएँ।
2. सीध में लाए गए इनपुट और संपादित किए जा सकने वाले नतीजे की समीक्षा करें। Three-way दृश्य में **Base** दोनों का साझा पूर्वज है, **Ours** लोकल इनपुट है और **Theirs** आने वाला इनपुट है। Rebase के दौरान pane के labels ध्यान से देखें: Git में ours/theirs की भूमिका rebase के हिसाब से तय होती है।
3. फ़ाइल खुलते ही GitComet एक जैसे बदलाव और दूसरे भरोसेमंद मामले अपने आप सुलझा देता है। Status के सारांश में कुल, अपने आप सुलझे और अनसुलझे blocks की संख्या दिखती है।
4. अनसुलझे conflicts पर जाने के लिए `Shift+F2` और `Shift+F3` इस्तेमाल करें। कोई एक इनपुट चुनें, दोनों रखें या नतीजा संपादित करें। **Both** पहले हमारा और फिर उनका हिस्सा रखता है, इसलिए बने हुए क्रम को जाँच लें।
5. Repository browser में सुलझी हुई फ़ाइल लिखने और उसे Git में resolved चिह्नित करने के लिए **Save & stage** चुनें। **Save** नतीजे को stage किए बिना लिखता है। अलग से चलने वाला mergetool merge का नतीजा लिखकर काम ख़त्म करने के लिए **Save & close** इस्तेमाल करता है।
6. Conflict वाली सभी फ़ाइलें सुलझ जाने के बाद रुका हुआ merge, rebase या cherry-pick आगे बढ़ाएँ।

जब तक नतीजे में अनसुलझे conflicts हैं, सहेजने वाले actions बंद रहते हैं। Keyboard के विकल्प दृश्य पर निर्भर करते हैं:

| दृश्य | चुनने की keys | अंकों से चुनना |
| --- | --- | --- |
| Three-way | `A` Base, `B` Ours, `C` Theirs, `D` Both | `Cmd+1` / `Ctrl+1` Base, `Cmd+2` / `Ctrl+2` Ours, `Cmd+3` / `Ctrl+3` Theirs |
| Two-way | `A` Local, `B` Remote, `C` Both | `Cmd+1` / `Ctrl+1` Local, `Cmd+2` / `Ctrl+2` Remote, `Cmd+3` / `Ctrl+3` Both |

अंकों वाले चुनाव KDiff3 जैसे ही हैं और नतीजा संपादित करते समय भी काम करते हैं। `Shift` जोड़ने पर, जैसे `Cmd+Shift+2` / `Ctrl+Shift+2`, वही इनपुट फ़ाइल के हर conflict पर लागू होता है। `U` मौजूदा conflict को फिर से अनसुलझा कर देता है। जब बड़े हिस्से की जगह बदली हो और उसे ख़ुद सीध में लाना पड़े, तो source की संबंधित पंक्तियाँ चुनें और `Cmd+Y` / `Ctrl+Y` दबाएँ। हाथ से की गई सीध `Cmd+Shift+Y` / `Ctrl+Shift+Y` से हटाएँ। Navigation और focus के नियमों के लिए [कीबोर्ड शॉर्टकट](/keyboard-shortcuts/) देखें।

Resolver के बगल का पतला कॉलम marker map है: यह दिखाता है कि पूरी फ़ाइल में conflicts और बदलाव कहाँ हैं, और क्लिक करने पर वहाँ ले जाता है।

किसी फ़ाइल को दूसरे merge टूल में सुलझाने के लिए conflict वाली फ़ाइल पर राइट-क्लिक करें और **Open in external merge tool** चुनें। GitComet टूल कैसे चुनता है, यह [Diff को दूसरे टूल में खोलना](/getting-started/reviewing-changes/#open-a-diff-in-another-tool) में देखें।

Repository browser में merge छोड़ने के लिए repository के action bar में **MERGING** के बगल में **Abort merge** चुनें और पुष्टि करें। इससे उस merge के conflicts सुलझाने का काम हट जाता है। चल रहे merge को रद्द करने या पूरे हो चुके merge को वापस लेने के लिए [Merge रोकना या वापस लेना](/getting-started/undoing-a-merge/) देखें।

## सेटअप / हटाना

GitComet को Git से जोड़ने का सुझाया गया तरीका यह है कि टूल की प्रविष्टियाँ GitComet से ही सेट करवाई जाएँ।

इंस्टॉल किया हुआ `gitcomet` command इस्तेमाल करें, या अगर आपने AppImage, portable archive या macOS disk image ख़ुद इंस्टॉल की है, तो अपने executable का पूरा path दें।

```bash
# Configure Git globally to use GitComet for both difftool and mergetool
gitcomet setup

# Remove GitComet integration safely
gitcomet uninstall
```

Global Git config के बजाय सिर्फ़ मौजूदा repository पर लागू करने के लिए `--local` इस्तेमाल करें।

बदलाव लागू करने से पहले commands देखने के लिए `--dry-run` इस्तेमाल करें।

`setup` दोनों रूपों को, यानी बिना ग्राफ़िकल इंटरफ़ेस वाला और GUI वाला, `guiDefault=auto` के साथ register करता है, ताकि display उपलब्ध होने पर Git GUI चुने और वरना बिना इंटरफ़ेस वाले रूप पर लौटे।

`setup` और `uninstall` ऐसे बनाए गए हैं कि इन्हें बार-बार चलाने पर भी नतीजा वही रहता है।

`uninstall` Git integration हटाता है, ऐप नहीं। सेटअप ज़रूरत पड़ने पर साझा Git settings का backup लेता है; हटाते समय उन्हें तभी लौटाया जाता है जब उनमें अब भी सेटअप की रखी हुई value हो, और बाद में बदली गई आपकी settings बनी रहती हैं।

सेटअप के बाद repository के अंदर ये commands चलाएँ:

```bash
# Review unstaged changes in a window
git difftool --gui

# Review staged changes in a window
git difftool --gui --cached

# Resolve files left conflicted by a merge, rebase, or cherry-pick
git mergetool --gui
```

## Difftool mode

जब GitComet से फ़ाइल के दो संस्करणों की तुलना करवानी हो, तब difftool mode इस्तेमाल करें।

```bash
gitcomet difftool --local <path> --remote <path> [--path <display_name>] [--label-left <label>] [--label-right <label>]
```

जब Git, GitComet को difftool की तरह चलाता है, तो GitComet विकल्प के तौर पर environment से `LOCAL` और `REMOTE` भी पढ़ सकता है।

`--gui` के बिना difftool सीधे चलाने पर diff standard output में छपता है। किन्हीं भी फ़ाइलों की तुलना window में करने के लिए:

```bash
gitcomet difftool --gui --local before.txt --remote after.txt
```

यह window दोनों diff engine के साथ काम करती है: [Difftastic](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic) पर जाने के लिए diff toolbar का cog मेन्यू इस्तेमाल करें। Directories, binary और UTF-8 से अलग फ़ाइलें, symlinks और बहुत बड़ी फ़ाइलें patch वाले दृश्य में ही रहती हैं।

## Mergetool mode

जब GitComet से merge conflict सुलझाने और नतीजे की फ़ाइल लिखने में मदद लेनी हो, तब mergetool mode इस्तेमाल करें।

```bash
gitcomet mergetool --local <path> --remote <path> --merged <path> [--base <path>] [--label-local <label>] [--label-remote <label>] [--label-base <label>]
```

Git के चलाने पर GitComet environment से `LOCAL`, `REMOTE`, `MERGED` और `BASE` भी पढ़ता है।

जिन conflicts में दोनों तरफ़ वही फ़ाइल जोड़ी गई हो (add/add), उनमें `--base` देना ज़रूरी नहीं है।

Command line पर सुलझाने के बजाय interactive merge window खोलने के लिए `--gui` जोड़ें। अगर window merge की हुई फ़ाइल नहीं लिख पाती, तो वह खुली रहती है और **Retry** तथा **Save As…** देती है। Symbolic link को output फ़ाइल के रूप में स्वीकार नहीं किया जाता।

### Merge के विकल्प

| विकल्प | असर |
| --- | --- |
| `--conflict-style <STYLE>` | `merge` (डिफ़ॉल्ट), `diff3`, या `zdiff3` |
| `--diff-algorithm <ALGORITHM>` | `myers` (डिफ़ॉल्ट) या `histogram` |
| `--marker-size <N>` | Conflict के निशानों की चौड़ाई। 0 से ज़्यादा होनी चाहिए। डिफ़ॉल्ट `7` |

साफ़ तौर पर दिए गए flags को प्राथमिकता मिलती है। ये न हों, तो GitComet ऊपर के डिफ़ॉल्ट पर जाने से पहले Git configuration से `merge.conflictstyle` और `diff.algorithm` पढ़ता है।

## अपने आप सुलझाना

`gitcomet mergetool --auto` window खोले बिना हर conflict सुलझाने की कोशिश करता है। शुरुआती three-way merge के बाद यह कुछ heuristic चरण चलाता है:

- **दोनों तरफ़ एक जैसे बदलाव की पहचान**: दोनों तरफ़ वही बदलाव हुआ है, इसलिए कोई भी सही है
- **एक ही तरफ़ के बदलाव की पहचान**: एक तरफ़ अब भी base जैसी है और दूसरी बदल गई है
- **सिर्फ़ whitespace के फ़र्क़ को बराबर करना**: दोनों तरफ़ सिर्फ़ whitespace का फ़र्क़ है
- **छोटे हिस्सों में बाँटना**: conflict वाले बड़े block को पंक्तियों के छोटे हिस्सों में बाँटा जाता है, जो अक्सर अलग-अलग आसानी से merge हो जाते हैं

हर conflict सुलझ जाए, तो GitComet साफ़ नतीजा लिखता है और **0 के साथ बंद होता है**। कोई conflict बचे, तो वह conflict के निशान लिखता है और **1 के साथ बंद होता है**, और `git mergetool` पहले से यही अपेक्षा करता है। इसलिए यह flag scripts और CI में काम आता है, जहाँ exit status ही पूरा जवाब होता है।

इसे `--conflict-style diff3` या `zdiff3` के साथ इस्तेमाल करें। Heuristics हर तरफ़ की तुलना साझा पूर्वज से करते हैं, इसलिए फ़ाइल में base की सामग्री न हो तो उनके पास काम करने को बहुत कम रह जाता है।

`--auto-merge` को Meld के अनुकूल दूसरे नाम के रूप में स्वीकार किया जाता है।

Interactive window फ़ाइल खुलते ही भरोसेमंद नियम लागू करती है और सिर्फ़ whitespace वाले फ़र्क़ का फ़ैसला आप पर छोड़ती है। Command line का `--auto` mode whitespace को बराबर करना भी चालू करता है, जिससे indentation के अहम बदलाव छिप सकते हैं। Commit करने से पहले इसका नतीजा देख लें, ख़ासकर उन भाषाओं में जहाँ indentation का मतलब होता है।

### Exit status

| Code | मतलब |
| --- | --- |
| `0` | काम सफलतापूर्वक पूरा हुआ; merge में सुलझा हुआ नतीजा लिख दिया गया। |
| `1` | Merge conflicts बाक़ी हैं, या interactive merge पूरा नतीजा बने बिना रद्द कर दिया गया। |
| `2` | Argument, input/output या अंदरूनी error की वजह से काम पूरा नहीं हो सका। |

## Compatibility

GitComet KDiff3 और Meld की शैली में चलाने के तरीके स्वीकार करता है, जिनमें ये शामिल हैं:

- `--L1`, `--L2`, और `--L3`
- `-o`, `--output`, और `--out`
- `--base`
- positional arguments

इसलिए GitComet को मौजूदा difftool और mergetool सेटअप में सीधे दूसरे टूल की जगह रखा जा सकता है।

## यह भी देखें

- [GitComet का merge टूल](https://gitcomet.dev/merge-tool/): conflicts सुलझाने में मदद कैसे मिलती है और three-way दृश्य में क्या मिलता है।
- [GitComet और KDiff3 की तुलना](https://gitcomet.dev/compare/kdiff3/): arguments के स्तर पर compatibility, और क्या वैसा ही रहता है।
