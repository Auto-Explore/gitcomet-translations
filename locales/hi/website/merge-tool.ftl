# Merge tool page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
merge-tool-page = Git merge टूल और difftool | GitComet
    .description = एक three-way merge टूल जो साफ़ दिखने वाले conflicts आपके लिए हल कर देता है, और git mergetool तथा git difftool के रूप में KDiff3 और Meld की सीधी जगह लेता है।
    .og-title = GitComet का merge टूल
    .og-description = Three-way conflicts हल करने में मदद, लाइनों को हाथ से मिलाने की सुविधा, और एक ऐसा git mergetool और difftool जो CI में बिना ग्राफ़िकल इंटरफ़ेस के भी चलता है।
    .breadcrumb = Merge टूल

# Merge tool page: the page heading.
# origin: ai
merge-tool-heading = उन conflicts के लिए Git merge टूल जिनमें आपकी ज़रूरत है

# Merge tool page: the introduction under the heading.
# origin: ai
merge-tool-intro = कहीं सिर्फ़ खाली जगह खिसकी। कहीं एक तरफ़ बदलाव हुआ और दूसरी तरफ़ नहीं। कहीं वही बदलाव दो बार आ गया। GitComet फ़ाइल खुलते ही इन्हें हल कर देता है और आपके लिए वही छोड़ता है जिनमें सच में फ़ैसला चाहिए।

# Merge tool page: text.
# origin: ai
merge-tool-use-as-mergetool = इसे अपना mergetool बनाएँ

# Merge tool page: text.
# origin: ai
merge-tool-how-resolution-works = Conflicts कैसे हल होते हैं

# Merge tool page: a name for screen readers.
# origin: ai
merge-tool-shot-merge-conflict-demonstration-label = Merge conflict का डेमो

# Merge tool page, Resolution section: the small label above the section heading.
# origin: ai
merge-tool-resolver-kicker = समाधान

# Merge tool page, Resolution section: the section heading.
# origin: ai
merge-tool-resolver-title = मदद, अपने-आप नहीं

# Merge tool page, Resolution section: the introduction.
# origin: ai
merge-tool-resolver-lead = जब conflict वाली कोई फ़ाइल खुलती है, तो GitComet उस पर कुछ गिने-चुने नियम लागू करता है। हर नियम तभी काम करता है जब नतीजा एकदम साफ़ हो, इसलिए उसके समाधान वही होते हैं जो आप ख़ुद चुनते।

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-identical-sides = दोनों तरफ़ एक जैसा
    .body = दोनों branch में एक ही बदलाव हुआ है। चुनने को कुछ नहीं है।

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-only-one-side-changed = सिर्फ़ एक तरफ़ बदलाव
    .body = एक branch अब भी साझा पूर्वज जैसा है और दूसरा बदल गया है। बदलाव ही जवाब है, चाहे वह जिस तरफ़ से आया हो।

# Merge tool page, Resolution section: a card, its title and its text.
# origin: ai
merge-tool-resolver-split-into-smaller-chunks = छोटे हिस्सों में बाँटना
    .body = बड़े conflict को लाइन के स्तर के टुकड़ों में बाँटा जाता है, और जिन टुकड़ों में अब conflict नहीं रहता वे merge हो जाते हैं।

# Merge tool page, Resolution section: a note.
# origin: ai
merge-tool-resolver-note = बाक़ी सब कुछ खुला रहता है और आपके फ़ैसले का इंतज़ार करता है।

# Merge tool page, Controls section: the small label above the section heading.
# origin: ai
merge-tool-controls-kicker = नियंत्रण

# Merge tool page, Controls section: the section heading.
# origin: ai
merge-tool-controls-title = बाक़ी का फ़ैसला आप करते हैं

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-three-columns-output = तीन कॉलम और एक नतीजा
    .body = Base, local और remote साथ-साथ, और हल किया हुआ नतीजा नीचे एक ऐसे हिस्से में जिसे बदला जा सकता है। पंक्तियाँ एक सीध में रहती हैं, इसलिए आप तीनों में एक ही लाइन की तुलना करते हैं। Two-way दृश्य बस एक बटन दूर है।

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-pick-side-both = एक तरफ़ चुनें, या दोनों
    .body = <kbd>A</kbd>, <kbd>B</kbd>, <kbd>C</kbd> और <kbd>D</kbd> से base, हमारा (ours), उनका (theirs) या दोनों लिए जाते हैं। एक ही चुनाव बचे हुए सभी conflicts पर एक साथ लागू करें, या सत्र के अपने undo इतिहास से कोई एक फ़ैसला वापस लें।

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-jump-what-unresolved = जो हल नहीं हुआ, सीधे वहाँ जाएँ
    .body = <kbd>Shift</kbd>+<kbd>F2</kbd> और <kbd>Shift</kbd>+<kbd>F3</kbd> पहले से तय हो चुकी हर चीज़ को छोड़कर आगे बढ़ते हैं। किनारे का एक कॉलम दिखाता है कि बाक़ी काम कहाँ है।

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-align-lines-by-hand = लाइनों को हाथ से मिलाएँ
    .body = जब अपने-आप होने वाला मिलान किसी बड़े बदलाव को ग़लत समझे, तो एक-दूसरे से जुड़ी लाइनें चुनें और <kbd>Ctrl</kbd>+<kbd>Y</kbd> दबाएँ। यह वही सुविधा है जो KDiff3 देता है। <kbd>Ctrl</kbd>+<kbd>Shift</kbd>+<kbd>Y</kbd> से सारे मिलान हटाएँ।

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-split-join-conflicts = Conflicts को बाँटें और जोड़ें
    .body = अगर टूल ने ऐसे बदलाव एक साथ रख दिए जिनका आपस में संबंध नहीं है, तो एक conflict के दो हिस्से करें, या जब फ़ैसला एक साथ होना चाहिए तो conflict को उसके पड़ोसी से जोड़ें।

# Merge tool page, Controls section: a card, its title and its text.
# origin: ai
merge-tool-controls-not-just-text = सिर्फ़ टेक्स्ट नहीं
    .body = Binary conflicts, रखें-या-हटाएँ वाले conflicts और बिना साझा पूर्वज वाले add/add conflicts, हर एक के लिए उसी फ़ैसले के हिसाब से बना दृश्य है, markers की दीवार नहीं।

# Merge tool page, Setup section: the small label above the section heading.
# origin: ai
merge-tool-setup-kicker = सेटअप

# Merge tool page, Setup section: the section heading.
# origin: ai
merge-tool-setup-title = KDiff3 और Meld की सीधी जगह

# Merge tool page, Setup section: the introduction.
# origin: ai
merge-tool-setup-lead = एक ही command GitComet को आपके <code>git mergetool</code> और <code>git difftool</code>, दोनों के रूप में दर्ज कर देता है। यह एक बिना इंटरफ़ेस वाली और एक ग्राफ़िकल प्रविष्टि लिखता है, और <code>guiDefault</code> को <code>auto</code> पर सेट करता है, ताकि डिस्प्ले होने पर Git विंडो चुने और न होने पर एल्गोरिदम।

# Merge tool page, Setup section: the title above a block of commands, and what its Copy button copies.
# origin: ai
merge-tool-setup-configure-git = Git को कॉन्फ़िगर करें
    .copy = mergetool सेटअप command

# Merge tool page, Setup section: a note.
# origin: ai
merge-tool-setup-note = सिर्फ़ मौजूदा repository को कॉन्फ़िगर करने के लिए <code>--local</code> जोड़ें, या commands को लागू किए बिना देखने के लिए <code>--dry-run</code>। सेटअप को बार-बार चलाना सुरक्षित है, और यह जिन मानों को बदलता है उनका बैकअप रखता है।

# Merge tool page, Setup section: the title above a block of commands, and what its Copy button copies.
# origin: ai
merge-tool-setup-undo = इसे वापस लें
    .copy = mergetool हटाने का command

# Merge tool page, Setup section: a note.
# origin: ai
merge-tool-setup-note-2 = हटाने पर आपका पिछला कॉन्फ़िगरेशन लौट आता है, और जो सेटिंग आपने ख़ुद बदली हो वह वैसी ही रहती है।

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-existing-scripts-keep-working = मौजूदा scripts चलती रहती हैं
    .body = GitComet, KDiff3 और Meld के arguments के रूप स्वीकार करता है: label के लिए <code>--L1</code>, <code>--L2</code> और <code>--L3</code>, आउटपुट के लिए <code>-o</code> और <code>--output</code>, और क्रम से दिए गए paths।

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-works-without-display = डिस्प्ले के बिना भी काम करता है
    .body = <code>gitcomet mergetool --auto</code> वह हल करता है जो सुरक्षित रूप से हो सके, और फ़ाइल साफ़ निकले तो 0, markers बचें तो 1 के साथ बंद होता है। इसे script या CI job से चलाया जा सकता है।

# Merge tool page, Setup section: a card, its title and its text.
# origin: ai
merge-tool-setup-configurable-match-team = आपकी टीम के हिसाब से कॉन्फ़िगर करने योग्य
    .body = Conflict markers <code>merge</code>, <code>diff3</code> या <code>zdiff3</code> शैली में, diff के लिए Myers या histogram, और marker का आकार आपकी पसंद का।

# Merge tool page, Correctness section: the small label above the section heading.
# origin: ai
merge-tool-correctness-kicker = सही नतीजे

# Merge tool page, Correctness section: the section heading.
# origin: ai
merge-tool-correctness-title = Merge टूल का सही होना ज़रूरी है

# Merge tool page, Correctness section: the introduction.
# origin: ai
merge-tool-correctness-lead = मदद तभी काम की है जब उस पर भरोसा किया जा सके। GitComet का merge इंजन 212 अलग-अलग merge मामलों पर परखा जाता है, जिनमें से ज़्यादातर <a class="feature-inline-link" href="https://github.com/libgit2/libgit2" target="_blank" rel="noreferrer noopener">libgit2</a> के अपने merge टेस्ट संग्रह से लिए गए हैं।

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-parity-git = Git जैसे ही नतीजे
    .body = हर बदलाव पर continuous integration, GitComet के merge नतीजों को Git के अपने merge टेस्ट से मिलाता है।

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-end-end-tool-tests = टूल के end-to-end टेस्ट
    .body = एक अलग job असली <code>git mergetool</code> और <code>git difftool</code> कॉल के ज़रिए GitComet को चलाता है।

# Merge tool page, Correctness section: a card, its title and its text.
# origin: ai
merge-tool-correctness-regression-corpus = Regression संग्रह
    .body = टेस्ट के नमूनों का पूरा संग्रह हर pull request पर चलता है, इसलिए जो समाधान कल सही था वह आज भी सही रहता है।

# Merge tool page, FAQ section: the section heading.
# origin: ai
merge-tool-faq-title = इसे merge टूल की तरह इस्तेमाल करने पर सवाल

# Merge tool page: the section heading.
# origin: ai
merge-tool-try-title = इसे अपना mergetool बनाएँ।

# Merge tool page: text.
# origin: ai
merge-tool-try-then-find-out-next = फिर अगले conflict पर देखें कि उनमें से कितनों को देखने की आपको कभी ज़रूरत ही नहीं थी।

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-can-i-use-gitcomet = क्या GitComet को git mergetool की तरह इस्तेमाल किया जा सकता है?
    .answer = हाँ। gitcomet setup चलाने पर GitComet, mergetool और difftool दोनों के रूप में दर्ज हो जाता है, ग्राफ़िकल इंटरफ़ेस के साथ भी और उसके बिना भी, और guiDefault को auto पर सेट करता है, ताकि डिस्प्ले होने पर Git ग्राफ़िकल संस्करण चुने और न होने पर दूसरा। इस command को बार-बार चलाना सुरक्षित है, और gitcomet uninstall आपका पिछला कॉन्फ़िगरेशन लौटा देता है।

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-gitcomet-drop-replacement-kdiff3 = क्या GitComet, KDiff3 या Meld की सीधी जगह ले सकता है?
    .answer = हाँ। GitComet, KDiff3 और Meld को बुलाने के तरीक़े स्वीकार करता है, जिनमें label के लिए L1, L2 और L3, आउटपुट के flags और क्रम से दिए गए arguments शामिल हैं, इसलिए मौजूदा scripts और Git कॉन्फ़िगरेशन चलते रहते हैं।

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-does-merge-tool-resolve = क्या merge टूल conflicts अपने-आप हल करता है?
    .answer = जब conflict वाली कोई फ़ाइल खुलती है, तो GitComet कुछ सतर्क नियम लागू करता है: दोनों तरफ़ एक जैसा, साझा पूर्वज के मुक़ाबले सिर्फ़ एक तरफ़ बदलाव, और सिर्फ़ खाली जगह का अंतर। यह बड़े conflict को लाइन के स्तर के छोटे हिस्सों में भी बाँट सकता है जो फिर बिना conflict के merge हो जाते हैं। जिस पर उसे भरोसा न हो, वह आपके फ़ैसले के लिए खुला रहता है।

# Merge tool page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
merge-tool-question-can-gitcomet-merge-without = क्या GitComet बिना ग्राफ़िकल सत्र के merge कर सकता है?
    .answer = हाँ। mergetool command में --auto मोड है जो वह हल करता है जो हो सके, और फ़ाइल पूरी तरह हल होने पर 0 तथा conflict markers बचने पर 1 के साथ बंद होता है, इसलिए इसे scripts और CI में इस्तेमाल किया जा सकता है।
