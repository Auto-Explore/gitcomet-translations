---
title: "SSH keys"
description: "जानें कि SSH keys remote Git repositories के लिए सुरक्षित authentication कैसे देती हैं और उन्हें कैसे सँभालें।"
section: Getting Started
sectionTitle: "शुरुआत करें"
sectionOrder: 3
order: 4
origin: ai
---

SSH keys से आप हर काम पर पासवर्ड लिखे बिना remote Git repositories में सुरक्षित तरीक़े से sign in कर सकते हैं।

Network पर पासवर्ड भेजने के बजाय SSH cryptographic keys से साबित करता है कि आपके कंप्यूटर को remote सेवा तक पहुँचने की इजाज़त है।

## GitComet में SSH

SSH remotes के लिए GitComet आपके कंप्यूटर का Git और SSH सेटअप इस्तेमाल करता है। Clone, fetch, pull और push के समय ऐप में authentication, private key के passphrase और host की पुष्टि के सवाल आ सकते हैं। हर सवाल एक सूचना के रूप में आता है और जवाब देने तक बना रहता है।

Key से authentication चाहिए, तो `git@github.com:example/project.git` जैसा SSH remote URL इस्तेमाल करें। HTTPS URL आपकी Git होस्टिंग सेवा का HTTPS authentication और credential helper इस्तेमाल करता है। SSH key बदलने से HTTPS remote के credentials नहीं बदलते।

GitHub, GitLab, Azure DevOps, Bitbucket, Gitea और Forgejo पर कदम-दर-कदम सेटअप के लिए [Git होस्टिंग सेवाओं के लिए SSH keys](/getting-started/ssh-keys-for-git-hosts/) देखें।

नीचे की commands आपके Terminal में OpenSSH से keys सँभालती हैं। Windows पर shell के उदाहरण Git Bash में चलाएँ, या अपने SSH इंस्टॉलेशन के हिसाब से paths और commands इस्तेमाल करें।

## SSH keys की बुनियादी बातें

SSH authentication में keys की एक जोड़ी इस्तेमाल होती है:

- एक **private key**, जो आपके कंप्यूटर पर रहती है, जैसे `~/.ssh/id_ed25519`
- एक **public key**, जो GitHub जैसी Git होस्टिंग सेवा में जोड़ी जाती है

`.pub` extension बताता है कि key फ़ाइल public key है। जैसे, `~/.ssh/id_ed25519.pub`, `~/.ssh/id_ed25519` से मेल खाने वाली public key है।

Private key सिर्फ़ उन्हीं devices पर रहनी चाहिए जिन पर आपको भरोसा है।

Public key उस Git सेवा को दी जा सकती है जिसमें आप sign in करना चाहते हैं।

## SSH keys सँभालना

### अपनी keys देखना

पहले देख लें कि आपके कंप्यूटर पर SSH keys पहले से हैं या नहीं।

ज़्यादातर सिस्टम में SSH keys `~/.ssh/` directory में रहती हैं।

मौजूद public key का type, fingerprint और comment इस command से देखें:

```bash
ssh-keygen -lf ~/.ssh/id_ed25519.pub
```

### नई key बनाना

नई key तब बनाएँ जब आपके पास अभी कोई key न हो, या जब किसी दूसरे कंप्यूटर या खाते के लिए अलग key चाहिए।

Git authentication के लिए Ed25519 आज एक आम और आधुनिक विकल्प है।

```bash
ssh-keygen -t ed25519 -C "your_email@example.com"
```

### मौजूद key import करना

आपके पास किसी दूसरे सेटअप की SSH key जोड़ी पहले से हो, तो नई बनाने के बजाय उसे import कर सकते हैं।

पक्का करें कि private key सुरक्षित रहे और मेल खाती public key आपकी Git सेवा में जोड़ी गई हो।

```bash
mkdir -p ~/.ssh
chmod 700 ~/.ssh
cp /path/to/id_ed25519 ~/.ssh/id_ed25519
cp /path/to/id_ed25519.pub ~/.ssh/id_ed25519.pub
chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub
```

### Public key कॉपी करना

जब कोई Git होस्टिंग सेवा आपकी SSH key माँगे, तो उसे **public** key फ़ाइल का text चाहिए।

```bash
cat ~/.ssh/id_ed25519.pub
```

वह public key Git होस्टिंग सेवा पर अपने खाते की SSH keys में जोड़ें। आपकी key passphrase से सुरक्षित हो, तो उसे चलते हुए SSH agent में लोड कर सकते हैं:

```bash
ssh-add ~/.ssh/id_ed25519
```

GitComet बार-बार पूछता रहे या authentication fail हो, तो पक्का करें कि उसे वही SSH agent और key configuration मिल रही है जो आपके Terminal को मिलती है। पहली बार जुड़ते समय host fingerprint को स्वीकार करने से पहले उसे अपनी Git होस्टिंग सेवा के प्रकाशित fingerprint से मिला लें।

### Key export करना

Key तभी export करें जब उसे किसी और भरोसेमंद सिस्टम पर ले जाना हो या backup बनाना हो।

Export की हुई private keys को गोपनीय जानकारी मानें।

```bash
cp ~/.ssh/id_ed25519 /path/to/backup/id_ed25519
cp ~/.ssh/id_ed25519.pub /path/to/backup/id_ed25519.pub
```

### Key हटाना

जो keys अब इस्तेमाल नहीं होतीं, उन्हें हटा दें, ख़ासकर जब कोई device हटा दिया गया हो या पहुँच वापस लेनी हो।

Key हटाते समय उससे मेल खाती public key को उन सभी Git होस्टिंग सेवाओं से भी हटाएँ जहाँ वह दर्ज थी।

```bash
rm ~/.ssh/id_ed25519 ~/.ssh/id_ed25519.pub
```
