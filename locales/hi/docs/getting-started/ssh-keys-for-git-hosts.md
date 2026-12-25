---
title: "Git होस्टिंग सेवाओं के लिए SSH keys"
navTitle: "Git होस्टिंग सेवाओं के लिए SSH keys"
description: "GitHub, GitLab, Azure DevOps, Bitbucket, Gitea या Forgejo के लिए SSH key बनाएँ, उसे अपने खाते में जोड़ें, ~/.ssh/config से SSH को वह key बताएँ, और GitComet या GitComet Pro में इस्तेमाल करने से पहले कनेक्शन जाँचें।"
section: Getting Started
sectionTitle: "शुरुआत करें"
sectionOrder: 3
order: 4
origin: ai
---

यह पेज बताता है कि GitComet जिन Git होस्टिंग सेवाओं के साथ काम करता है, उनमें से हर एक के लिए SSH key कैसे सेट करें। GitComet और GitComet Pro में कदम एक जैसे हैं: दोनों SSH से clone, fetch, pull और push के लिए आपके कंप्यूटर का Git और OpenSSH सेटअप इस्तेमाल करते हैं।

GitComet Pro का [होस्टिंग सेवा से कनेक्शन](/gitcomet-pro/forge-connections/) SSH से अलग है। वह pull requests और pipelines दिखाने के लिए browser sign-in या token इस्तेमाल करता है, और Git के authentication का तरीक़ा नहीं बदलता। Fetch और push के लिए आपको अब भी SSH key या HTTPS credentials चाहिए।

Key जोड़ियों की जानकारी और keys देखने, उनका backup लेने या उन्हें हटाने के लिए [SSH keys](/getting-started/ssh-keys/) देखें। Windows पर नीचे की commands Git Bash में चलाएँ।

## संक्षेप में

हर होस्टिंग सेवा के लिए:

1. एक key बनाएँ, आम तौर पर हर सेवा और हर कंप्यूटर के लिए एक।
2. **Public** key (`.pub`) को उस सेवा के अपने खाते में जोड़ें।
3. `~/.ssh/config` में एक `Host` प्रविष्टि जोड़ें, ताकि SSH उस सेवा के लिए वही key इस्तेमाल करे।
4. `ssh -T` से कनेक्शन जाँचें।
5. सेवा के SSH URL से clone करें, या किसी मौजूद remote को उस URL पर बदलें।

हर सेवा के लिए अलग key होने पर आप बाक़ी को छुए बिना किसी एक को रद्द कर सकते हैं। कई keys हों, तो `~/.ssh/config` में `IdentitiesOnly yes` वाली प्रविष्टि ज़रूरी है: इसके बिना SSH हर मिलने वाली key आज़माता है, और कुछ servers बहुत सारी असफल कोशिशों के बाद कनेक्शन काट देते हैं।

## Key बनाना

Ed25519, GitHub, GitLab, Bitbucket, Gitea और Forgejo के साथ काम करता है:

```bash
ssh-keygen -t ed25519 -C "you@example.com (gitlab)" -f ~/.ssh/id_gitlab
```

Azure DevOps सिर्फ़ RSA keys स्वीकार करता है, Azure DevOps Services और Azure DevOps Server दोनों पर:

```bash
ssh-keygen -t rsa -b 4096 -C "you@example.com (azure devops)" -f ~/.ssh/id_azuredevops
```

`-f` फ़ाइल का नाम तय करता है, इसलिए नई key आपकी डिफ़ॉल्ट `~/.ssh/id_ed25519` के ऊपर नहीं लिखी जाती। `-C` एक comment है, जिससे बाद में सेवा की key सूची में इस key को पहचानना आसान होता है।

जब `ssh-keygen` passphrase माँगे, तो एक सेट करें। Key की ज़रूरत पड़ने पर GitComet ऐप में passphrase पूछता है। हर बार लिखने से बचने के लिए `ssh-add ~/.ssh/id_gitlab` से key को अपने SSH agent में लोड करें। मौजूद key में passphrase जोड़ने या बदलने के लिए `ssh-keygen -p -f ~/.ssh/id_gitlab` चलाएँ।

कॉपी करने के लिए public key दिखाएँ:

```bash
cat ~/.ssh/id_gitlab.pub
```

Key के type (`ssh-ed25519` या `ssh-rsa`) से लेकर comment तक पूरी एक लाइन paste करें। Private key, यानी बिना `.pub` वाली फ़ाइल, कभी paste न करें।

## SSH को key बताना

`~/.ssh/config` में हर सेवा के लिए एक प्रविष्टि जोड़ें। फ़ाइल न हो, तो उसे बनाएँ, और ऐसा रखें कि उसे सिर्फ़ आप पढ़ सकें (`chmod 600 ~/.ssh/config`)।

```text
Host github.com
    HostName github.com
    User git
    IdentityFile ~/.ssh/id_github
    IdentitiesOnly yes

Host gitlab.com
    HostName gitlab.com
    User git
    IdentityFile ~/.ssh/id_gitlab
    IdentitiesOnly yes

Host ssh.dev.azure.com
    HostName ssh.dev.azure.com
    User git
    IdentityFile ~/.ssh/id_azuredevops
    IdentitiesOnly yes

Host ssh.bitbucket.org
    HostName ssh.bitbucket.org
    User git
    IdentityFile ~/.ssh/id_bitbucket
    IdentitiesOnly yes

Host gitea.com
    HostName gitea.com
    User git
    IdentityFile ~/.ssh/id_gitea
    IdentitiesOnly yes

Host codeberg.org
    HostName codeberg.org
    User git
    IdentityFile ~/.ssh/id_codeberg
    IdentitiesOnly yes
```

सिर्फ़ वही सेवाएँ रखें जिन्हें आप इस्तेमाल करते हैं। Self-hosted server के लिए `Host` और `HostName` में उसका host name लिखें, और अगर उसकी SSH सेवा port 22 पर न हो, तो `Port` की लाइन जोड़ें।

पहली बार जुड़ने पर SSH आपसे server की host key का fingerprint पक्का करने को कहता है। स्वीकार करने से पहले उसे सेवा के प्रकाशित fingerprint से मिलाएँ: [GitHub](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints), [GitLab.com](https://docs.gitlab.com/user/gitlab_com/#ssh-host-keys-fingerprints), [Azure DevOps](https://learn.microsoft.com/en-us/azure/devops/repos/git/use-ssh-keys-to-authenticate), [Bitbucket Cloud](https://bitbucket.org/site/ssh) और [Codeberg](https://docs.codeberg.org/security/ssh-fingerprint/)। Self-hosted server के लिए उसके administrator से पूछें।

## GitHub

1. Key बनाएँ: `ssh-keygen -t ed25519 -C "you@example.com (github)" -f ~/.ssh/id_github`
2. GitHub पर **Settings → SSH and GPG keys** ([github.com/settings/keys](https://github.com/settings/keys)) खोलें और **New SSH key** चुनें।
3. **Key type** को **Authentication Key** रहने दें, public key paste करें और **Add SSH key** चुनें।
4. कनेक्शन जाँचें:

   ```bash
   ssh -T git@github.com
   ```

   Key सही हो, तो जवाब आता है: `Hi <username>! You've successfully authenticated, but GitHub does not provide shell access.`

SSH URL का format: `git@github.com:owner/repository.git`

अगर आपका संगठन SAML single sign-on इस्तेमाल करता है, तो GitHub पर key के बगल में **Configure SSO** खोलें और उसे उस संगठन के लिए authorize करें। जब तक ऐसा न करें, उस संगठन की repositories पर Git के काम fail होते रहेंगे, चाहे `ssh -T` सफल हो।

GitHub के आधिकारिक दस्तावेज़:

- [नई SSH key बनाना और उसे ssh-agent में जोड़ना](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent)
- [अपने GitHub खाते में नई SSH key जोड़ना](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account)
- [SSH कनेक्शन जाँचना](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/testing-your-ssh-connection)
- [Single sign-on के साथ इस्तेमाल के लिए SSH key को authorize करना](https://docs.github.com/en/enterprise-cloud@latest/authentication/authenticating-with-single-sign-on/authorizing-an-ssh-key-for-use-with-single-sign-on)

## GitLab

1. Key बनाएँ: `ssh-keygen -t ed25519 -C "you@example.com (gitlab)" -f ~/.ssh/id_gitlab`
2. GitLab पर अपना avatar चुनें, फिर **Preferences → SSH Keys** ([gitlab.com/-/user_settings/ssh_keys](https://gitlab.com/-/user_settings/ssh_keys)) और फिर **Add new key** चुनें।
3. Public key paste करें। **Usage type** को **Authentication & Signing** रहने दें, या **Authentication** चुनें। आपकी policy में ज़रूरी हो, तो ख़त्म होने की तारीख़ डालें, फिर **Add key** चुनें।
4. कनेक्शन जाँचें:

   ```bash
   ssh -T git@gitlab.com
   ```

   Key सही हो, तो जवाब आता है: `Welcome to GitLab, @<username>!`

SSH URL का format: `git@gitlab.com:group/project.git`

GitLab Self-Managed के लिए, कदमों में, जाँच में और `~/.ssh/config` में `gitlab.com` की जगह अपने server का host name लिखें। Key की तारीख़ ख़त्म होने पर GitLab उसे स्वीकार करना बंद कर देता है, इसलिए उससे पहले नई key जोड़ें।

GitLab के आधिकारिक दस्तावेज़: [SSH keys से GitLab से जुड़ना](https://docs.gitlab.com/user/ssh/)।

## Azure DevOps

1. RSA key बनाएँ: `ssh-keygen -t rsa -b 4096 -C "you@example.com (azure devops)" -f ~/.ssh/id_azuredevops`
2. Azure DevOps में **User settings** (आपके avatar के बगल का icon) खोलें, फिर **SSH public keys**। आप सीधे `https://dev.azure.com/<organization>/_usersSettings/keys` पर भी जा सकते हैं।
3. **+ New Key** चुनें, नाम लिखें, public key paste करें और **Add** चुनें।
4. कनेक्शन जाँचें:

   ```bash
   ssh -T git@ssh.dev.azure.com
   ```

   Key सही हो, तो जवाब आता है: `remote: Shell access is not supported.` इसका मतलब है कि key स्वीकार हो गई। Key अस्वीकार हो, तो `Permission denied (publickey)` दिखता है।

Azure DevOps Services के SSH URL का format:

```text
git@ssh.dev.azure.com:v3/<organization>/<project>/<repository>
```

जैसे, `https://dev.azure.com/contoso/Website/_git/website` वाली repository `git@ssh.dev.azure.com:v3/contoso/Website/website` से clone होती है। Repository का **Clone** बटन, **SSH** के नीचे, सही URL दिखाता है।

पुराने `*.visualstudio.com` संगठन SSH host के रूप में `vs-ssh.visualstudio.com` इस्तेमाल करते हैं। आपके URLs में यह हो, तो `~/.ssh/config` में उसी key के साथ `Host vs-ssh.visualstudio.com` प्रविष्टि जोड़ें।

Azure DevOps Server पर SSH URL ऐसा दिखता है: `ssh://devops.example.com:22/<collection>/<project>/_git/<repository>`। **Clone** बटन वाला URL इस्तेमाल करें: port और collection आपके server पर निर्भर हैं।

संगठन का administrator SSH authentication बंद कर सकता है। आपकी user settings में **SSH public keys** न दिखे, तो उनसे पूछें, या HTTPS के साथ personal access token इस्तेमाल करें।

Microsoft के आधिकारिक दस्तावेज़: [SSH key authentication का इस्तेमाल](https://learn.microsoft.com/en-us/azure/devops/repos/git/use-ssh-keys-to-authenticate)।

अगर आप GitComet Pro की Azure DevOps सुविधाएँ भी इस्तेमाल करते हैं, तो होस्टिंग सेवा से कनेक्शन के लिए [Azure DevOps](/gitcomet-pro/forge-connections/azure-devops/) देखें।

## Bitbucket

1. Key बनाएँ: `ssh-keygen -t ed25519 -C "you@example.com (bitbucket)" -f ~/.ssh/id_bitbucket`
2. Bitbucket Cloud पर settings का cog चुनें, फिर **Personal Bitbucket settings → SSH keys** ([bitbucket.org/account/settings/ssh-keys](https://bitbucket.org/account/settings/ssh-keys/)) और फिर **Add key** चुनें।
3. Label लिखें, public key paste करें और **Add key** चुनें।
4. कनेक्शन जाँचें:

   ```bash
   ssh -T git@ssh.bitbucket.org
   ```

   Key सही हो, तो जवाब बताता है कि आप SSH key से sign in हो गए हैं और shell access बंद है।

SSH URL का format: `git@ssh.bitbucket.org:workspace/repository.git`

Bitbucket Cloud के मौजूद SSH remote के लिए remote URL में `bitbucket.org` की जगह `ssh.bitbucket.org` लिखें और repository का path वैसा ही रहने दें। [Atlassian 10 दिसंबर 2026 को `bitbucket.org` पर SSH बंद कर रहा है](https://community.atlassian.com/forums/discussion/3234032/)। HTTPS remotes पर असर नहीं पड़ता।

Bitbucket Data Center पर key अपने avatar → **Manage account → SSH keys** से जोड़ें। उसकी SSH सेवा अक्सर port 7999 पर होती है, इसलिए repository के **Clone** डायलॉग वाला URL इस्तेमाल करें, जैसे `ssh://git@bitbucket.example.com:7999/project/repository.git`।

Atlassian के आधिकारिक दस्तावेज़:

- Bitbucket Cloud: [Linux](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-linux/), [macOS](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-macos/) या [Windows](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-windows/) पर निजी SSH keys सेट करना
- Bitbucket Data Center: [निजी इस्तेमाल के लिए SSH user keys](https://confluence.atlassian.com/bitbucketserver/ssh-user-keys-for-personal-use-776639793.html)

## Gitea और Forgejo

Gitea, Forgejo और होस्टेड सेवाओं gitea.com और Codeberg (जो Forgejo पर चलती है) के लिए कदम एक जैसे हैं। हर कदम में अपनी सेवा का host name इस्तेमाल करें:

| सेवा | Host | SSH keys का पेज |
| --- | --- | --- |
| gitea.com | `gitea.com` | [gitea.com/user/settings/keys](https://gitea.com/user/settings/keys) |
| Codeberg | `codeberg.org` | [codeberg.org/user/settings/keys](https://codeberg.org/user/settings/keys) |
| आपका अपना server | उसका host name | `https://<server>/user/settings/keys` |

1. Key बनाएँ। gitea.com के लिए:

   ```bash
   ssh-keygen -t ed25519 -C "you@example.com (gitea)" -f ~/.ssh/id_gitea
   ```

2. `~/.ssh/config` में सेवा के लिए `Host` प्रविष्टि जोड़ें, जैसा [SSH को key बताना](#point-ssh-at-the-key) में दिखाया गया है।
3. अपना avatar खोलें, फिर **Settings → SSH / GPG Keys** (तालिका में दिया SSH keys का पेज), और **Manage SSH keys** के नीचे **Add key** चुनें।
4. नाम लिखें, public key paste करें और **Add key** चुनें।
5. चाहें तो key के बगल में **Verify** चुनें और निर्देशों के मुताबिक़ साबित करें कि key आपकी है।
6. कनेक्शन जाँचें:

   ```bash
   ssh -T git@gitea.com
   ```

   Key सही हो, तो जवाब में आपके खाते और key के नाम वाला अभिवादन आता है, जैसे `Hi there, <username>! You've successfully authenticated with the SSH key named <name>.` और उसके बाद `Gitea does not provide shell access.` Forgejo servers पर Gitea की जगह Forgejo लिखा होता है।

   पहले कनेक्शन पर आपसे server की host key पक्की करने को कहा जाता है। gitea.com की host key RSA है और उसका fingerprint `SHA256:Fo6Tm/SLyse8uglFB1JShqQWchU0kcPzSRueD1O9K0I` है।

SSH URL का format: `git@gitea.com:owner/repository.git`, या Codeberg पर `git@codeberg.org:owner/repository.git`।

Self-hosted servers पर SSH user या port अलग हो सकता है। Repository के पेज पर दिखने वाला SSH URL इस्तेमाल करें, और `~/.ssh/config` में `User` और `Port` उसी के मुताबिक़ रखें।

Gitea के पास SSH keys की कोई user guide नहीं है। Codeberg के आधिकारिक दस्तावेज़ Gitea और Forgejo servers पर भी लागू होते हैं: [अपने खाते में SSH key जोड़ना](https://docs.codeberg.org/security/ssh-key/)।

अगर आप GitComet Pro की Gitea और Forgejo सुविधाएँ भी इस्तेमाल करते हैं, तो होस्टिंग सेवा से कनेक्शन के लिए [Gitea और Forgejo](/gitcomet-pro/forge-connections/gitea-and-forgejo/) देखें।

## GitComet में key का इस्तेमाल

सेवा के SSH URL से clone करें, या किसी मौजूद HTTPS remote को SSH पर बदलें:

```bash
git remote set-url origin git@gitlab.com:group/project.git
```

इसके बाद GitComet fetch, pull और push के लिए यही key इस्तेमाल करता है। Key में passphrase हो और वह आपके agent में लोड न हो, तो GitComet उसे माँगता है। अपने आप होने वाला fetch कोई सवाल नहीं खोलता, इसलिए key को `ssh-add` से लोड करें, या passphrase डालने के लिए एक बार **Fetch all** चलाएँ।

## समस्याएँ सुलझाना

**`Permission denied (publickey)`।** SSH ने जो keys दीं, सेवा ने उनमें से कोई स्वीकार नहीं की। देख लें कि आपने उसी key की `.pub` फ़ाइल जोड़ी है जिसका नाम `IdentityFile` में है, और `Host` प्रविष्टि remote URL के host से हूबहू मिलती है। SSH कौन सी key फ़ाइलें आज़माता है, यह देखने के लिए `ssh -vT git@<host>` चलाएँ।

**`Too many authentication failures`।** SSH ने सही key से पहले कई दूसरी keys दीं। `~/.ssh/config` में उस host की प्रविष्टि में `IdentitiesOnly yes` जोड़ें।

**Terminal में चलता है, पर GitComet में नहीं।** GitComet को वही SSH agent और `~/.ssh/config` मिलने चाहिए जो आपके Terminal को मिलते हैं। Linux और macOS पर GitComet को ऐसे session से शुरू करें जिसमें `SSH_AUTH_SOCK` सेट हो। Windows पर पक्का करें कि Git और GitComet एक ही SSH client इस्तेमाल करते हैं।

**`Host key verification failed`।** Server की host key `~/.ssh/known_hosts` में नहीं है या बदल गई है। Terminal में `ssh -T git@<host>` चलाएँ, fingerprint को सेवा के प्रकाशित fingerprint से मिलाएँ और फिर स्वीकार करें। Host key बदल गई हो और सेवा ने इसकी घोषणा न की हो, तो उसे स्वीकार न करें।
