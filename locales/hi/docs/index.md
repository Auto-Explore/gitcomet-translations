---
title: "परिचय"
navTitle: "परिचय"
description: "GitComet इंस्टॉल करें और repository देखना, बारीकी से stage करना, इतिहास के काम, diff और merge टूल, शॉर्टकट, थीम और समस्याएँ सुलझाना सीखें।"
section: Introduction
sectionTitle: "परिचय"
sectionOrder: 1
order: 1
origin: ai
---

GitComet Linux, macOS और Windows के लिए ओपन सोर्स डेस्कटॉप Git क्लाइंट है। इससे repository का इतिहास देखें, बदलावों की समीक्षा करके उन्हें stage करें, commits बनाएँ, branches सँभालें और conflicts सुलझाएँ।

डेस्कटॉप पर सारा काम GitComet खाते के बिना लोकल चलता है। Fetch, pull और push आपके सेट किए हुए Git remotes से जुड़ते हैं। ओपन सोर्स संस्करण निजी और व्यावसायिक, दोनों इस्तेमाल के लिए मुफ़्त है।

## यहाँ से शुरू करें

- [**इंस्टॉलेशन**](/installation/): पैकेज से या source से
- [**शुरुआत करें**](/getting-started/): repository खोलना, पहला commit, Git की बुनियादी बातें और authentication
- [**बदलावों की समीक्षा**](/getting-started/reviewing-changes/): लाइन और hunk stage करना, तुलना, फ़ाइल एडिटर और blame
- [**Diff और merge टूल**](/diff-and-merge-tools/): GitComet को `git difftool` और `git mergetool` की तरह इस्तेमाल करना
- [**कीबोर्ड शॉर्टकट**](/keyboard-shortcuts/): ऐप, टेक्स्ट लिखने और diff में आगे-पीछे जाने के शॉर्टकट
- [**थीम**](/themes/): बिल्ट-इन थीम, थीम बदलना और अपनी थीम के JSON bundles
- [**समस्याएँ सुलझाना**](/troubleshooting/): समस्याओं की वजह पता करना

अगर आप GitComet में नए हैं, तो [इंस्टॉलेशन](/installation/) से शुरू करें और फिर [शुरुआत करें](/getting-started/) पर जाएँ।

## रोज़मर्रा के काम

- Diff को inline या साथ-साथ देखें, लाइन-दर-लाइन या [Difftastic](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic) से syntax के हिसाब से, एक बार में एक फ़ाइल या [सभी फ़ाइलें एक ही दृश्य में](/getting-started/reviewing-changes/#scroll-through-all-files)।
- पूरी फ़ाइलें, hunks या अलग-अलग लाइनें stage करें।
- Commits, branches और tags की आपस में या अपने working tree से तुलना करें।
- [Interactive rebase](/getting-started/git-concepts/rebase/#interactive-rebase-in-gitcomet), squash और cherry-pick से लोकल इतिहास साफ़ करें।
- [जुड़े हुए worktrees](/getting-started/git-concepts/worktree/#linked-worktrees), [submodules](/getting-started/git-concepts/submodules/) और [stashes](/getting-started/git-concepts/stash/) के साथ काम करें। चुनी हुई फ़ाइलों, hunks या लाइनों का stash भी बनाया जा सकता है।
- बिना checkout किए [branch अपडेट या push करें](/getting-started/git-concepts/branch/#update-or-push-a-branch-without-checking-it-out), और [Git Flow](/getting-started/git-concepts/branch/#git-flow) commands चलाएँ।
- [Interactive merge टूल](/diff-and-merge-tools/#interactive-conflict-resolution) में conflicts सुलझाएँ या GitComet को command line के difftool और mergetool की तरह register करें।
- कोई भी action ढूँढने के लिए macOS पर `Cmd+P` या Windows और Linux पर `Ctrl+P` से command palette खोलें।

## संस्करण और रिलीज़

ये गाइड ओपन सोर्स डेस्कटॉप ऐप **GitComet 0.4.0** के बारे में हैं, जिसमें वर्कस्पेस, worktree के टैब समूह, फ़ाइल प्रबंधन, Difftastic diffs, Git Flow, Git LFS, git-annex और तस्वीरों व Mermaid के preview शामिल हैं। सशुल्क संस्करण GitComet Pro में होस्टिंग सेवाओं से कनेक्शन, pull request की समीक्षा, AI की मदद और single sign-on जुड़ते हैं। सेटअप और इस्तेमाल के लिए [GitComet Pro की गाइड](/pro/) देखें। [GitComet Pro पेज](https://gitcomet.dev/pro/) पर प्लान और क़ीमत है, और [संस्करणों का पेज](https://gitcomet.dev/#editions) संस्करणों की तुलना करता है।

GitComet तेज़ी से विकसित हो रहा है। अगर यहाँ बताया गया कोई control आपके ऐप में नहीं है, तो अपने ऐप का संस्करण [changelog](https://gitcomet.dev/changelog/) और [प्रकाशित रिलीज़](https://github.com/Auto-Explore/GitComet/releases) से मिलाएँ।

## और जानकारी

- [सुविधा का सुझाव दें या bug बताएँ](https://github.com/Auto-Explore/GitComet/issues)
- [हमारे Discord से जुड़ें](https://discord.gg/2ufDGP8RnA)
- [GitComet क्या करता है](https://gitcomet.dev/features/): सुविधाओं की पूरी सूची।
- [Changelog](https://gitcomet.dev/changelog/): सभी रिलीज़, सबसे नई सबसे ऊपर।
