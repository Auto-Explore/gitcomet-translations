# Large repositories page: the browser title, the description for search engines and the page's name in the breadcrumb.
# origin: ai
large-repositories-page = बड़ी repository और मोनोरेपो के लिए Git GUI | GitComet
    .description = देखें कि GitComet, Chromium का इतिहास कैसे लोड करता है, commit कैसे फ़िल्टर करता है और बड़े diff कैसे दिखाता है। अपने मोनोरेपो पर शुरू होने का समय, स्थिति और मेमोरी की तुलना करें।
    .breadcrumb = बड़ी repository

# Large repositories page: the page heading.
# origin: ai
large-repositories-heading = बड़ी repository और मोनोरेपो के लिए Git GUI

# Large repositories page: the introduction under the heading.
# origin: ai
large-repositories-intro = GitComet इतिहास को पेज-दर-पेज लोड करता है, इसलिए बैकग्राउंड का काम चलते रहने पर भी आप नए commit देखना शुरू कर सकते हैं। ग्राफ़ को किसी एक branch, लेखक या फ़ाइल तक फ़िल्टर करें और सिर्फ़ ज़रूरी बदलाव देखें।

# Large repositories page: a button.
# origin: ai
large-repositories-watch-history-search = इतिहास में खोज का वीडियो देखें

# Large repositories page: the small label above the section heading.
# $date: a date, such as 2026-11-30.
# origin: ai
large-repositories-chromium-kicker = Chromium · { $date }

# Large repositories page: the section heading.
# $seconds: a measured time in seconds, such as 1.05.
# origin: ai
large-repositories-chromium-title = Linux पर इतिहास और स्थिति दिखने तक { $seconds } सेकंड

# Large repositories page: the introduction.
# $version: a version, such as v0.3.4.
# $commits: how many commits, already formatted.
# $files: how many files, already formatted.
# $count: how many runs were measured.
# $seconds: a measured time in seconds, such as 1.05.
# $residentGiB: an amount of memory, such as 1.05.
# origin: ai
large-repositories-chromium-lead = GitComet { $version } ने { $commits } commit और { $files } ट्रैक की गई एंट्री वाली Chromium repository खोली। वॉर्म कैश के साथ { $count } बार शुरू करने का मध्यिका समय { $seconds } सेकंड था, और तैयार होने पर मध्यिका रेज़िडेंट मेमोरी { $residentGiB } GiB थी। <a class="feature-inline-link" href="/compare/#benchmark">हार्डवेयर, मूल नमूने और बेंचमार्क स्क्रिप्ट देखें</a>।

# Large repositories page: the caption of a screenshot.
# origin: ai
large-repositories-chromium-filtering-commit-graph-caption = नमूना repository में commit ग्राफ़ को लेखक के हिसाब से फ़िल्टर करना।

# Large repositories page, On your machine section: the small label above the section heading.
# origin: ai
large-repositories-evaluate-kicker = आपके कंप्यूटर पर

# Large repositories page, On your machine section: the section heading.
# origin: ai
large-repositories-evaluate-title = अपने काम के उन हिस्सों को जाँचें जिनमें समय लगता है

# Large repositories page, On your machine section: the introduction.
# origin: ai
large-repositories-evaluate-lead = हर Git क्लाइंट में वही लोकल repository और वही branch इस्तेमाल करें। पहले बिना बदलाव वाले working tree से शुरू करें, फिर अपने आम लोकल बदलावों के साथ दोहराएँ। पहली बार शुरू होने का समय बाद की बार से अलग लिखें।

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-find-older-commit = कोई पुराना commit ढूँढें
    .body = कोई ऐसा बदलाव चुनें जो आपको याद हो। शीर्षक या SHA के शुरुआती हिस्से से खोजें। फिर <a href="https://docs.gitcomet.dev/getting-started/git-concepts/history-and-head/#filter-and-inspect-history">इतिहास को फ़ाइल से फ़िल्टर करें</a> और बदलाव के लेखक तक पहुँचें।

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-refresh-working-tree = working tree को रीफ़्रेश करें
    .body = ट्रैक की गई एक फ़ाइल बदलें और क्लाइंट पर लौटें। देखें कि वह कब बदली हुई दिखती है। एक आम बिल्ड के बाद दोहराएँ, ताकि बनी हुई फ़ाइलें और ट्रैक न किए गए पाथ भी जाँच का हिस्सा हों।

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-review-large-diff = एक बड़ा diff देखें
    .body = हर क्लाइंट में कई फ़ाइलों वाला वही commit चुनें। उसकी सबसे बड़ी टेक्स्ट फ़ाइल खोलें, फ़ाइलों के बीच बदलें और <a href="/features/#review">diff व्यू</a> की तुलना करें। इतिहास का पहला पेज तेज़ होना इस चरण के बारे में कम ही बताता है।

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-separate-work-progress = अधूरे काम को अलग रखें
    .body = समीक्षा के लिए दूसरी branch को <a href="https://docs.gitcomet.dev/getting-started/git-concepts/worktree/#linked-worktrees">जुड़े हुए worktree</a> में खोलें। आपके अधूरे बदलाव पहले working tree में ही रहते हैं।

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-check-memory-over-time = समय के साथ मेमोरी जाँचें
    .body = प्रोसेस की मेमोरी तब लिखें जब इतिहास पहली बार दिखे, जब बैकग्राउंड का काम पूरा हो जाए और कई बड़े diff खोलने के बाद। दोनों क्लाइंट में मेमोरी का एक ही माप इस्तेमाल करें।

# Large repositories page, On your machine section: a card, its title and its text.
# origin: ai
large-repositories-evaluate-include-large-assets = बड़ी फ़ाइलें भी शामिल करें
    .body = अगर आपकी repository <a href="/features/#repository">Git LFS या git-annex</a> इस्तेमाल करती है, तो देखें कि कौन-सी फ़ाइलें पहले से लोकल हैं। पहले रिमोट ट्रांसफ़र का समय लोकल कॉपी देखने के समय से अलग मापें।

# Large repositories page, Questions section: the heading above the questions.
# origin: ai
large-repositories-questions-title = बड़ी Git repository के बारे में सवाल

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-does-gitcomet-need-entire = क्या देखना शुरू करने से पहले GitComet को पूरा इतिहास चाहिए?
    .answer = नहीं। GitComet इतिहास को पेज-दर-पेज लोड करता है। बैकग्राउंड का काम चलते हुए भी पहला पेज तैयार हो सकता है। कोई पुराना commit ढूँढना या बड़ा diff खोलना एक अलग काम है।

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-can-i-narrow-monorepo = क्या मोनोरेपो को सिर्फ़ अपनी टीम के बदलावों तक सीमित किया जा सकता है?
    .answer = इतिहास को branch, लेखक या फ़ाइल से फ़िल्टर करें, या शीर्षक या SHA के शुरुआती हिस्से से खोजें। फ़िल्टर सिर्फ़ व्यू बदलते हैं; आपकी working tree और branch का इतिहास वैसे ही रहते हैं।

# Large repositories page, Questions section: a question and its answer. Plain text, because search engines read it too.
# origin: ai
large-repositories-question-does-free-client-support = क्या मुफ़्त क्लाइंट Git LFS और git-annex को सपोर्ट करता है?
    .answer = हाँ। मुफ़्त क्लाइंट में Git LFS के डाउनलोड, लॉक और ट्रैकिंग या git-annex के ट्रांसफ़र और special remote इस्तेमाल करने के लिए उसका कमांड-लाइन टूल इंस्टॉल करें।
