---
title: "Checks और merge"
navTitle: "Checks और merge"
description: "Review में pull request के checks और annotations पढ़ें, फिर GitComet Pro के Explore से merge करें, अपडेट करें, या auto-merge या merge queue इस्तेमाल करें।"
section: pro-review
sectionTitle: "समीक्षा"
sectionOrder: 104
order: 5
reviewedVersion: "1.1.0"
origin: ai
---

Review दिखाता है कि pull request के checks पास हुए या नहीं। Merge, Explore में होता है, जहाँ pull request के सारे काम हैं।

## Review में checks

**Evidence** टैब खोलें, या `E` दबाएँ। **Checks** हर check को **Passed**, **Failed**, **Running** या **Waiting** के रूप में दिखाता है। **Annotations** checks की annotations को फ़ाइल और लाइन के हिसाब से समूहों में रखता है; किसी check की अपनी annotations देखने के लिए उसे चुनें।

Checks किसी एक revision के होते हैं। आप पुरानी revision पढ़ रहे हों, तो Evidence बताता है कि checks होस्टिंग सेवा पर मौजूद नई revision के हैं। जिन branches और worktrees का pull request नहीं है, उनके checks नहीं होते।

## Explore से merge करना

Action bar से Explore खोलें, **Pull requests** चुनें और pull request खोलें। समीक्षा पूरी करने के बाद Review के **Discussion** टैब में **Open pull request page** भी आपको वहीं ले जाता है। कौन से काम उपलब्ध हैं, यह होस्टिंग सेवा, repository की settings और आपकी permissions पर निर्भर है; जो काम आप नहीं कर सकते, उसका tooltip वजह बताता है।

किस संस्करण में क्या चलता है, इसके लिए [होस्टिंग सेवाओं की सुविधा तालिका](/gitcomet-pro/forge-support-matrix/) देखें।

| होस्टिंग सेवा | Merge के तरीक़े | इसके अलावा |
| --- | --- | --- |
| GitHub | Merge, squash, rebase | Auto-merge, github.com पर merge queue, merge या rebase से अपडेट |
| GitLab | Merge, squash | Auto-merge, GitLab 17.11 और उसके बाद के संस्करणों पर merge trains, rebase से अपडेट |
| Azure DevOps | Merge, squash, rebase | Auto-complete |
| Bitbucket Cloud | Merge, squash | |
| Bitbucket Data Center | Merge, squash, rebase | |
| Gitea और Forgejo | Merge, squash, rebase | Merge या rebase से अपडेट |

जब GitHub repository में merge queue इस्तेमाल होती है, तब **Join merge queue** और **Leave merge queue** दिखते हैं। **Enable auto-merge** (Azure DevOps पर **Enable auto-complete**) शर्तें पूरी होने पर pull request को merge कर देता है।

## Merge के बाद सफ़ाई

Merge के बाद **Clean up leftovers?** उस लोकल branch, remote branch और जुड़े हुए worktree की सूची दिखाता है जो pull request के बाद बचे हैं। चुनें कि क्या हटाना है। [Merge के बाद](/gitcomet-pro/explore/#after-a-merge) देखें।

## Actions और runs

Explore → **Actions** repository के CI runs की सूची दिखाता है। जहाँ होस्टिंग सेवा में सुविधा हो, वहाँ आप job logs पढ़ सकते हैं और **Re-run**, **Re-run failed jobs** और **Cancel run** इस्तेमाल कर सकते हैं। पूरा हो चुका job अपने पहले fail हुए step पर खुलता है; बाक़ी steps चुनने पर लोड होते हैं।

## Conflicts

जिस pull request में conflicts हों, उस पर Review के ऊपर वाले हिस्से में **Conflicts** दिखता है। **Resolve merge** pull request की branch वाला लोकल worktree चुनता या जोड़ता है और उसमें base को merge करता है, ताकि आप वहीं GitComet के merge टूल से conflicts सुलझा सकें। जब तक आप push न करें, कुछ push नहीं होता। [Diff और merge टूल](/diff-and-merge-tools/) में merge टूल के बारे में बताया गया है, और [क्या भेजा जाता है और AI बंद करना](/pro/ai/) में **Resolve using AI** के बारे में।
