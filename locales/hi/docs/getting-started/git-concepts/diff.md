---
title: "Diff"
description: "जानें कि Git में diffs क्या दिखाते हैं: unstaged और staged बदलावों से लेकर commits और branches की तुलना तक।"
section: Getting Started
sectionTitle: "शुरुआत करें"
sectionOrder: 3
order: 9
origin: ai
---

Diff (डिफ़) एक तुलना है जो दिखाती है कि किसी फ़ाइल या repository की स्थिति के दो versions के बीच क्या बदला।

पूरी फ़ाइल शुरू से दिखाने की जगह diff उन हिस्सों पर ध्यान देता है जो जोड़े, हटाए या बदले गए हैं।

## Diffs क्यों मायने रखते हैं

Diffs, Git में काम की समीक्षा करने के मुख्य तरीकों में से एक हैं।

इनसे ऐसे सवालों के जवाब मिलते हैं:

- इस फ़ाइल में ठीक-ठीक क्या बदला?
- ऐसा क्या बदला है जो अभी stage नहीं हुआ?
- अगले commit के लिए क्या पहले से staged है?
- दो commits या branches के बीच क्या बदला?

Diffs न हों, तो Git का इतिहास देखना और उसकी समीक्षा करना कहीं ज़्यादा मुश्किल होता।

## Unstaged diffs

**Unstaged diff** आपके मौजूदा [worktree](../worktree/) की तुलना staged स्थिति से करता है।

इसमें वे लोकल बदलाव दिखते हैं जो अभी [staging area](../staging-area/) में नहीं हैं।

इसका इस्तेमाल तब करें जब stage करने का फ़ैसला लेने से पहले आप अपने मौजूदा बदलाव देखना चाहते हों।

## Staged diffs

**Staged diff** staged स्थिति की तुलना आपकी मौजूदा branch के आखिरी commit से करता है।

इससे दिखता है कि अभी commit करने पर अगले [commit](../commit/) में क्या जाएगा।

इसका इस्तेमाल तब करें जब आप पक्का करना चाहते हों कि अगले commit में ठीक वही है जो आप चाहते थे।

## Commits और branches के diffs

Diffs सिर्फ़ commit न किए गए काम के लिए नहीं हैं।

Git इनके बीच के फ़र्क भी दिखा सकता है:

- दो commits के बीच।
- दो branches के बीच।
- आपकी लोकल branch और किसी remote branch के बीच।

इसलिए diffs, code review, समस्या ढूँढने और समय के साथ क्या बदला, यह समझने में काम आते हैं।

## Diff कैसे पढ़ें

बुनियादी तौर पर:

- जोड़ी गई lines नई सामग्री के रूप में दिखती हैं।
- हटाई गई lines हटी हुई सामग्री के रूप में दिखती हैं।
- आसपास की न बदली हुई lines अक्सर संदर्भ के लिए दिखाई जाती हैं।

रंग और formatting टूल पर निर्भर करते हैं, लेकिन मूल बात वही है: diff दो स्थितियों के बीच के बदलाव उभारकर दिखाता है।

## GitComet में diffs का इस्तेमाल

GitComet diffs के ज़रिए commit करने या काम सिंक करने से पहले बदलावों को सुरक्षित रूप से देखने में मदद करता है।

जैसे, diffs से आप:

- लोकल बदलावों को एक-एक फ़ाइल करके देख सकते हैं।
- पक्का कर सकते हैं कि क्या staged है।
- किसी commit की सामग्री देख सकते हैं।
- समझ सकते हैं कि Git किसी फ़ाइल को बदला हुआ क्यों बताता है।

Inline और side-by-side layout के बीच `Option+I` / `Alt+I` और `Option+S` / `Alt+S` से जाएँ। Syntax समझने वाली तुलना के लिए diff engine को [Difftastic](/getting-started/reviewing-changes/#syntax-aware-diffs-with-difftastic) पर बदलें। `Cmd+F` / `Ctrl+F` से खोजें; इसमें case, पूरे शब्द, regex और कई lines वाली खोज भी शामिल है।

Diff toolbar का **∞** बटन सभी बदली हुई फ़ाइलें एक ही scroll होने वाले दृश्य में दिखाता है, और cog मेन्यू का **Panel position** diff को History के बगल में या उसकी अपनी विंडो में रखता है। [Diff पढ़ना और उसमें खोजना](/getting-started/reviewing-changes/#read-and-search-a-diff) देखें।

Revisions की तुलना करने के लिए किसी commit, branch या tag पर राइट-क्लिक करें, **Compare** खोलें और उसे तुलना के लिए चुनें। फिर दूसरे item के **Compare** मेन्यू में **Compare with …** चुनें। **Compare with working tree** उस revision की तुलना आपकी मौजूदा फ़ाइलों से करता है और उनके बदलने पर अपडेट होता है।

Stage करने, फ़ाइल बदलने, Markdown और images के preview और blame के लिए [बदलावों की समीक्षा](/getting-started/reviewing-changes/) देखें।
