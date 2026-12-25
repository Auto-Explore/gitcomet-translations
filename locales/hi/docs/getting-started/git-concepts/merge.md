---
title: "Merge"
description: "जानिए कि Git merge branches को कैसे मिलाता है, fast-forward कब होता है और conflicts कैसे आ सकते हैं।"
section: Getting Started
sectionTitle: "शुरुआत करें"
sectionOrder: 3
order: 15
origin: ai
---

Merge (मर्ज) एक development line के बदलावों को दूसरी में मिलाता है, आम तौर पर एक [branch](../branch/) के commits को आपकी मौजूदा branch में लाकर।

Merge करने पर Git मौजूदा commits और इतिहास को बनाए रखता है, फिर दर्ज करता है कि काम की दोनों लाइनें अब एक साथ आ गई हैं। Merge और [rebase](../rebase/) के बीच यह एक मुख्य अंतर है: rebase commits को कहीं और दोबारा लागू करके उन्हें फिर से लिखता है।

## Merge क्या करता है

मान लीजिए कि `main` और `feature/login` दोनों अलग-अलग आगे बढ़े।

जब आप `feature/login` को `main` में merge करते हैं, तो Git काम की इन लाइनों को मिलाने की कोशिश करता है ताकि `main` में दोनों तरफ़ के बदलाव हों।

आसान शब्दों में:

- आप उसी branch पर रहते हैं जिसे अपडेट करना है।
- आप उसमें दूसरी branch को merge करते हैं।
- Git एक इतिहास को दूसरे से बदलने के बजाय दोनों को मिलाता है।

```text
A --- B --- C  main
       \
        D --- E  feature/login
```

`feature/login` को `main` में merge करने के बाद इतिहास ऐसा दिख सकता है:

```text
A --- B --- C ------- F  main
       \             /
        D --------- E  feature/login
```

यहाँ `F` एक merge commit है। यह [इतिहास](../history-and-head/) की दोनों लाइनों को जोड़ता है।

## Fast-forward और merge commits

हर merge एक merge commit नहीं बनाता।

अगर दूसरी branch के अलग होने के बाद से आपकी मौजूदा branch आगे नहीं बढ़ी है, तो Git fast-forward merge कर सकता है। ऐसे में Git सिर्फ़ branch के नाम को नए [commit](../commit/) तक आगे बढ़ा देता है।

अगर दोनों branches में नए commits हैं, तो Git आम तौर पर इसकी जगह एक merge commit बनाता है। उस commit के दो parents होते हैं और वह उस जगह को दिखाता है जहाँ दोनों इतिहास जुड़े।

## Merge क्यों उपयोगी है

Merge का इस्तेमाल आम तौर पर इन कामों के लिए होता है:

- पूरी हो चुकी feature branch को `main` में लाना।
- बग ठीक करने वाली branch को वापस release branch में मिलाना।
- मौजूदा commits को दोबारा लिखे बिना दूसरी branch का काम शामिल करना।

साझा काम के लिए merge अक्सर एक सहज डिफ़ॉल्ट होता है, और उसकी एक वजह यही है: branches की मूल बनावट दिखती रहती है।

## Merge से conflicts हो सकते हैं

अगर काम की दोनों लाइनों ने एक ही कोड को ऐसे बदला है जो आपस में मेल नहीं खाता, तो Git रुककर आपसे [merge conflict](../merge-conflicts/) सुलझाने को कह सकता है।

Merge के दौरान conflict का मतलब यह नहीं कि repository ख़राब हो गई है। इसका मतलब है कि फ़ाइल की अंतिम सामग्री तय करने में Git को मदद चाहिए।

## Merge रोकना या वापस लेना

जब merge चल रहा हो, तो GitComet repository के action bar में **MERGING** के बगल में लाल **Abort merge** बटन दिखाता है। पुष्टि करने पर merge रद्द हो जाता है और conflicts सुलझाने का काम हटा दिया जाता है।

Merge पूरा हो जाने के बाद, चाहे वह fast-forward ही क्यों न हो, इतिहास की reset कार्रवाइयों से मौजूदा branch को उसके पिछले commit पर वापस ले जाएँ, या मूल branch को बनाए रखने के लिए उस commit से नई branch बनाएँ। चरण, reset के तरीके और पहले से push किए गए merges को सँभालने के लिए [Merge रोकना या वापस लेना](/getting-started/undoing-a-merge/) देखें।

## Merge बनाम rebase

Merge और [rebase](../rebase/) दोनों अलग-अलग branches का काम मिलाते हैं, पर अलग तरीकों से।

- Merge branches की मौजूदा बनावट को बनाए रखता है और एक merge commit बना सकता है।
- Rebase commits को नए base पर दोबारा लिखता है और उनकी पहचान बदल देता है।

कोई भी तरीका हमेशा बेहतर नहीं होता। टीमें अपने workflow के हिसाब से चुनती हैं, पर जब कई लोग पहले से मौजूदा इतिहास पर निर्भर हों, तब merge को समझना अक्सर आसान होता है।
