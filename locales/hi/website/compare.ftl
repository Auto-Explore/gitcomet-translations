# Comparison page: the browser title, the description for search engines, the title when the page is shared, the description when it is shared and the page's name in the breadcrumb.
# origin: ai
compare-page = दूसरे Git GUI क्लाइंट से GitComet की तुलना
    .description = GitComet की तुलना GitHub Desktop, GitKraken, Sourcetree और KDiff3 से करें। Linux के बेंचमार्क देखें और Chromium वाला टेस्ट अपने कंप्यूटर पर दोहराएँ।
    .og-title = GitComet और दूसरे Git क्लाइंट
    .og-description = समर्थित वर्कफ़्लो, समीक्षा के टूल और एक बड़े Git repository पर मापे गए प्रदर्शन की तुलना करें।
    .breadcrumb = तुलना

# Comparison page: the page heading.
# origin: ai
compare-heading = GitComet, दूसरे Git क्लाइंट के साथ-साथ

# Comparison page: the introduction under the heading.
# origin: ai
compare-intro = डेस्कटॉप प्लैटफ़ॉर्म, Git वर्कफ़्लो और pull request के टूल की तुलना करें। देखें कि हमने Chromium पर GitComet को कैसे मापा और इस टेस्ट को कैसे दोहराएँ।

# Comparison page: the small label above the section heading.
# $date: a date, such as 2026-11-30.
# origin: ai
compare-benchmark-kicker = Chromium बेंचमार्क · { $date }

# Comparison page: the section heading.
# origin: ai
compare-benchmark-title = GitComet को Chromium खोलने में कितना समय लगता है?

# Comparison page: the introduction.
# $version: a version, such as v0.3.4.
# $seconds: a measured time in seconds, such as 1.05.
# $count: how many runs were measured.
# $commits: how many commits, already formatted.
# $files: how many files, already formatted.
# origin: ai
compare-benchmark-lead = Linux पर { $count } बार चलाने पर GitComet { $version } ने इतिहास और working tree की स्थिति लोड करने में <strong>{ $seconds } सेकंड</strong> का median समय लिया। Repository में { $commits } commits और { $files } tracked entries थीं।

# Comparison page: a card, its title and its text.
# origin: ai
compare-benchmark-what-we-timed = हमने कौन-सा समय मापा
    .body = GitComet का process शुरू होने से लेकर उसके active_repo_ready संकेत तक। तब repository खुला होता है, status और इतिहास का पहला पृष्ठ तैयार होते हैं, और सामने चलने वाले काम पूरे हो चुके होते हैं। बैकग्राउंड की indexing जारी रह सकती है।

# Comparison page: a card, its title and its text.
# $range: the shortest and longest time with its unit.
# $residentGiB: an amount of memory, such as 1.05.
# origin: ai
compare-benchmark-what-we-measured = हमने क्या मापा
    .body = शुरू होने का समय { $range } के बीच रहा। तैयार होने पर resident memory का median { $residentGiB } GiB था। Linux के इस RSS आँकड़े में resident file mappings और साझा pages शामिल हैं। अधिकतम और निजी memory अलग हो सकती है।

# Comparison page: a card, its title and its text.
# $cpu: the name of a processor.
# $memoryGiB: a number, such as 125.7.
# $kernel: a version number.
# $git: a version number.
# origin: ai
compare-benchmark-test-machine = टेस्ट का कंप्यूटर
    .body = { $cpu }, { $memoryGiB } GiB दिखने वाली RAM, Linux { $kernel }, Git { $git }। हमने 1600 × 1000 का Xvfb डिस्प्ले और हर बार के लिए नई GitComet प्रोफ़ाइल इस्तेमाल की।

# Comparison page: a note.
# origin: ai
compare-benchmark-note = हमने पाँच-पाँच बार चलाने के दो दौर किए, और हर दौर से पहले एक बार चलाया जिसे गिना नहीं गया। ऑपरेटिंग सिस्टम का file cache गर्म रखा गया। रीबूट के बाद पहली बार चलाने पर, दूसरे GPU पर या बहुत बदलावों वाले working tree पर नतीजा बदल सकता है। देखें कि <a class="feature-inline-link" href="/git-gui-for-large-repositories/">अपने repository को कैसे परखें</a>।

# Comparison page: text.
# $count: how many runs were measured.
# origin: ai
compare-benchmark-repeat-benchmark-inspect-all = बेंचमार्क दोहराएँ और सभी { $count } नतीजे देखें

# Comparison page: text.
# $commit: the full id of a commit, in an address.
# $short: the first characters of that id.
# $version: a version, such as v0.3.4.
# origin: ai
compare-benchmark-start-full-local-clone = <a href="https://chromium.googlesource.com/chromium/src/+/{ $commit }">{ $short } वाले Chromium</a> के पूरे लोकल clone से शुरू करें। Linux पर GitComet { $version }, Git, Node.js और Xvfb इंस्टॉल करें। <a href="/benchmarks/benchmark-chromium.mjs" download>benchmark-chromium.mjs</a> को किसी खाली working directory में डाउनलोड करें। पहले command में अपने लोकल clone का path डालें। जब तक टेस्ट वाला checkout उसके Git objects साझा करता है, उस clone को वैसा ही रहने दें।

# Comparison page: text.
# $version: a version, such as v0.3.4.
# origin: ai
compare-benchmark-run-last-command-twice = आख़िरी command दो बार चलाएँ। Script जारी किए गए डेस्कटॉप क्लाइंट को अपडेट की जाँच बंद करके शुरू करती है और उसका <a href="https://github.com/Auto-Explore/GitComet/blob/{ $version }/crates/gitcomet-ui-gpui/src/startup_probe.rs">startup probe</a> पढ़ती है। सक्रिय repository तैयार होते ही हर बार वह बंद हो जाता है। हम दस बीते समयों का median लेते हैं, और अलग से दस RSS आँकड़ों का।

# Comparison page: a name for screen readers.
# origin: ai
compare-benchmark-chromium-launch-measurements-label = Chromium खुलने के माप

# Comparison page: the caption of a table of measurements.
# $version: a version, such as v0.3.4.
# $date: a date, such as 2026-11-30.
# origin: ai
compare-benchmark-caption = GitComet { $version }, { $date }

# Comparison page: a column heading, for a number.
# origin: ai
compare-benchmark-batch = दौर

# Comparison page: a column heading, for a number.
# origin: ai
compare-benchmark-run = बार

# Comparison page: a column heading.
# origin: ai
compare-benchmark-ready-ms = तैयार (ms)

# Comparison page: a column heading. RSS is resident set size, a measure of memory.
# origin: ai
compare-benchmark-rss-kib = RSS (KiB)

# Comparison page: the small label above the section heading.
# $date: a year and month, such as 2026-04.
# origin: ai
compare-archive-kicker = पुराना रिकॉर्ड · { $date }

# Comparison page: the section heading.
# origin: ai
compare-archive-title = दस Linux Git क्लाइंट का पहले का एक टेस्ट

# Comparison page: the introduction.
# origin: ai
compare-archive-lead = अप्रैल 2026 में हमने हर क्लाइंट के लिए मापा कि Chromium के उसी clone पर इतिहास कितनी देर में देखने लायक़ हो जाता है। GitComet और GitFiend लगभग एक सेकंड पर बराबर रहे। तीन क्लाइंट क्रैश हो गए। इन मापों में संस्करण, अंतिम बिंदु और memory का पैमाना ऊपर वाले टेस्ट से अलग थे।

# Comparison page, Side by side section: the small label above the section heading.
# origin: ai
compare-per-client-kicker = साथ-साथ

# Comparison page, Side by side section: the section heading.
# origin: ai
compare-per-client-title = किसी ख़ास क्लाइंट से तुलना

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-github-desktop = GitComet और GitHub Desktop
    .body = Linux, आंशिक commits, pull requests का checkout और कई होस्टिंग सेवाओं पर समीक्षा के लिए कौन-सा ऐप इस्तेमाल करें।

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-gitkraken = GitComet और GitKraken
    .body = सबसे जाना-माना cross-platform Git GUI। रफ़्तार, लाइसेंस और मुफ़्त स्तर में मिलने वाली सुविधाओं में दोनों कहाँ अलग हैं।

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-sourcetree = GitComet और Sourcetree
    .body = Atlassian का पुराना और मुफ़्त क्लाइंट, और वही जिसका Linux संस्करण कभी नहीं आया।

# Comparison page, Side by side section: a card, its title and its text.
# origin: ai
compare-per-client-gitcomet-vs-kdiff3 = GitComet और KDiff3
    .body = ख़ास तौर पर merge टूल के लिए। GitComet, KDiff3 के अपने arguments स्वीकार करता है, इसलिए आपकी scripts बदले बिना उसकी जगह ले सकता है।

# Comparison page: the section heading.
# origin: ai
compare-try-title = टेस्ट ख़ुद करके देखें।

# Comparison page: text.
# origin: ai
compare-try-point-at-largest-repository = इसे अपने सबसे बड़े repository पर आज़माएँ। आपके लिए वही एक बेंचमार्क मायने रखता है।
