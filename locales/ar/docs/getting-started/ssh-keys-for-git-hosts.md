---
title: "مفاتيح SSH لمنصات Git"
navTitle: "مفاتيح SSH لمنصات Git"
description: "إنشاء مفتاح SSH لـ GitHub أو GitLab أو Azure DevOps أو Bitbucket أو Gitea أو Forgejo، وإضافته إلى الحساب، وتوجيه SSH إليه عبر ~/.ssh/config، واختبار الاتصال قبل استخدامه في GitComet أو GitComet Pro."
section: Getting Started
sectionTitle: "الخطوات الأولى"
sectionOrder: 3
order: 4
origin: ai
---

توضّح هذه الصفحة طريقة إعداد مفتاح SSH لكل خدمة استضافة Git (منصة) يعمل معها GitComet. الخطوات واحدة في GitComet وGitComet Pro: كلاهما يستخدم إعداد Git وOpenSSH المحلي لتنفيذ clone وfetch وpull وpush عبر SSH.

[الاتصال بمنصة](/gitcomet-pro/forge-connections/) في GitComet Pro منفصل عن SSH. وهو يستخدم تسجيل الدخول من المتصفح أو رمزًا لعرض طلبات السحب والـ pipelines، ولا يغيّر طريقة مصادقة Git. ويبقى مفتاح SSH أو بيانات اعتماد HTTPS لازمًا لتنفيذ fetch وpush.

معلومات عن أزواج المفاتيح وطريقة عرضها أو نسخها احتياطيًا أو حذفها موجودة في [مفاتيح SSH](/getting-started/ssh-keys/). على Windows، تُشغَّل الأوامر أدناه في Git Bash.

## نظرة عامة

لكل منصة:

1. إنشاء مفتاح، وعادةً مفتاح واحد لكل منصة وجهاز.
2. إضافة المفتاح **العام** (`.pub`) إلى الحساب على المنصة.
3. إضافة إدخال `Host` إلى `~/.ssh/config` ليستخدم SSH ذلك المفتاح مع تلك المنصة.
4. اختبار الاتصال عبر `ssh -T`.
5. تنفيذ clone بعنوان SSH الخاص بالمنصة، أو تغيير مستودع بعيد موجود إلى هذا العنوان.

يتيح تخصيص مفتاح منفصل لكل منصة إلغاء أحدها من دون المساس بالبقية. وعند وجود عدة مفاتيح، يصبح الإدخال الذي يحوي `IdentitiesOnly yes` في `~/.ssh/config` مهمًا: فمن دونه يعرض SSH كل مفتاح يعثر عليه، وتقطع بعض الخوادم الاتصال بعد عدد كبير من المحاولات الفاشلة.

## إنشاء مفتاح

يعمل Ed25519 مع GitHub وGitLab وBitbucket وGitea وForgejo:

```bash
ssh-keygen -t ed25519 -C "you@example.com (gitlab)" -f ~/.ssh/id_gitlab
```

يقبل Azure DevOps مفاتيح RSA فقط، سواء في Azure DevOps Services أو Azure DevOps Server:

```bash
ssh-keygen -t rsa -b 4096 -C "you@example.com (azure devops)" -f ~/.ssh/id_azuredevops
```

يحدد `-f` اسم الملف، فلا يحل المفتاح الجديد محل الملف الافتراضي `~/.ssh/id_ed25519`. أما `-C` فهو تعليق يساعد على تمييز المفتاح لاحقًا في قائمة المفاتيح على المنصة.

عندما يطلب `ssh-keygen` عبارة مرور، ينبغي تعيين واحدة. يعرض GitComet طلب عبارة المرور داخل التطبيق عندما يحتاج إلى المفتاح. ولتجنّب إدخالها كل مرة، يُحمَّل المفتاح في وكيل SSH عبر `ssh-add ~/.ssh/id_gitlab`. ولإضافة عبارة مرور إلى مفتاح موجود أو تغييرها، يُستخدم `ssh-keygen -p -f ~/.ssh/id_gitlab`.

طباعة المفتاح العام لنسخه:

```bash
cat ~/.ssh/id_gitlab.pub
```

يُلصق السطر الواحد كاملًا، من نوع المفتاح (`ssh-ed25519` أو `ssh-rsa`) إلى التعليق. ولا يُلصق المفتاح الخاص أبدًا، وهو الملف الذي لا ينتهي بـ `.pub`.

## توجيه SSH إلى المفتاح

يُضاف إدخال واحد لكل منصة إلى `~/.ssh/config`. إذا لم يكن الملف موجودًا، يُنشأ مع حصر قراءته بصاحب الحساب (`chmod 600 ~/.ssh/config`).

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

يُحتفظ بالمنصات المستخدمة فقط. وللخادم المستضاف ذاتيًا، يُكتب اسم مضيفه في `Host` و`HostName`، ويُضاف سطر `Port` إذا كانت خدمة SSH لا تستمع على المنفذ 22.

عند الاتصال لأول مرة، يطلب SSH تأكيد بصمة مفتاح المضيف للخادم. قبل قبولها، تجب مقارنتها بالبصمة التي تنشرها المنصة: [GitHub](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints) و[GitLab.com](https://docs.gitlab.com/user/gitlab_com/#ssh-host-keys-fingerprints) و[Azure DevOps](https://learn.microsoft.com/en-us/azure/devops/repos/git/use-ssh-keys-to-authenticate) و[Bitbucket Cloud](https://bitbucket.org/site/ssh) و[Codeberg](https://docs.codeberg.org/security/ssh-fingerprint/). وللخادم المستضاف ذاتيًا، يمكن سؤال المسؤول عنه.

## GitHub

1. إنشاء مفتاح: `ssh-keygen -t ed25519 -C "you@example.com (github)" -f ~/.ssh/id_github`
2. على GitHub، يُفتح **Settings → SSH and GPG keys** ([github.com/settings/keys](https://github.com/settings/keys)) ويُختار **New SSH key**.
3. يبقى **Key type** على **Authentication Key**، ثم يُلصق المفتاح العام ويُختار **Add SSH key**.
4. اختبار الاتصال:

   ```bash
   ssh -T git@github.com
   ```

   عندما يعمل المفتاح، يأتي الرد `Hi <username>! You've successfully authenticated, but GitHub does not provide shell access.`

صيغة عنوان SSH: `git@github.com:owner/repository.git`

إذا كانت المؤسسة تستخدم تسجيل الدخول الموحّد عبر SAML، يُفتح **Configure SSO** بجانب المفتاح على GitHub ويُصرَّح به لتلك المؤسسة. وقبل ذلك، تفشل عمليات Git على مستودعات تلك المؤسسة حتى لو نجح `ssh -T`.

وثائق GitHub الرسمية:

- [إنشاء مفتاح SSH جديد وإضافته إلى ssh-agent](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent)
- [إضافة مفتاح SSH جديد إلى حساب GitHub](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account)
- [اختبار اتصال SSH](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/testing-your-ssh-connection)
- [التصريح بمفتاح SSH لاستخدامه مع تسجيل الدخول الموحّد](https://docs.github.com/en/enterprise-cloud@latest/authentication/authenticating-with-single-sign-on/authorizing-an-ssh-key-for-use-with-single-sign-on)

## GitLab

1. إنشاء مفتاح: `ssh-keygen -t ed25519 -C "you@example.com (gitlab)" -f ~/.ssh/id_gitlab`
2. على GitLab، تُحدَّد الصورة الرمزية ثم **Preferences → SSH Keys** ([gitlab.com/-/user_settings/ssh_keys](https://gitlab.com/-/user_settings/ssh_keys))، ويُختار **Add new key**.
3. يُلصق المفتاح العام. يبقى **Usage type** على **Authentication & Signing** أو يُختار **Authentication**. ويُحدَّد تاريخ انتهاء إذا كانت السياسة المتبعة تتطلبه، ثم يُختار **Add key**.
4. اختبار الاتصال:

   ```bash
   ssh -T git@gitlab.com
   ```

   عندما يعمل المفتاح، يأتي الرد `Welcome to GitLab, @<username>!`

صيغة عنوان SSH: `git@gitlab.com:group/project.git`

مع GitLab Self-Managed، يُستخدم اسم مضيف الخادم بدلًا من `gitlab.com` في الخطوات والاختبار و`~/.ssh/config`. وعند انتهاء صلاحية مفتاح يتوقف GitLab عن قبوله، ولذلك ينبغي إضافة مفتاح جديد قبل ذلك التاريخ.

وثائق GitLab الرسمية: [استخدام مفاتيح SSH للاتصال بـ GitLab](https://docs.gitlab.com/user/ssh/).

## Azure DevOps

1. إنشاء مفتاح RSA: `ssh-keygen -t rsa -b 4096 -C "you@example.com (azure devops)" -f ~/.ssh/id_azuredevops`
2. في Azure DevOps، يُفتح **User settings** (الأيقونة بجانب الصورة الرمزية) ثم **SSH public keys**. ويمكن أيضًا الانتقال مباشرة إلى `https://dev.azure.com/<organization>/_usersSettings/keys`.
3. يُختار **+ New Key**، ثم يُدخَل اسم ويُلصق المفتاح العام ويُختار **Add**.
4. اختبار الاتصال:

   ```bash
   ssh -T git@ssh.dev.azure.com
   ```

   عندما يعمل المفتاح، يأتي الرد `remote: Shell access is not supported.` ويعني ذلك أن المفتاح قُبل. أما المفتاح المرفوض فيُظهر `Permission denied (publickey)`.

صيغة عنوان SSH في Azure DevOps Services:

```text
git@ssh.dev.azure.com:v3/<organization>/<project>/<repository>
```

فمثلًا، يُنفَّذ clone للمستودع الموجود في `https://dev.azure.com/contoso/Website/_git/website` باستخدام `git@ssh.dev.azure.com:v3/contoso/Website/website`. ويعرض زر **Clone** في المستودع، ضمن **SSH**، العنوان الدقيق.

تستخدم المؤسسات الأقدم ذات العنوان `*.visualstudio.com` المضيف `vs-ssh.visualstudio.com` لاتصال SSH. وإذا كانت العناوين المستخدمة تتضمنه، يُضاف إدخال `Host vs-ssh.visualstudio.com` إلى `~/.ssh/config` بالمفتاح نفسه.

في Azure DevOps Server، يكون عنوان SSH بهذا الشكل: `ssh://devops.example.com:22/<collection>/<project>/_git/<repository>`. يُستخدم العنوان الظاهر عند زر **Clone**، لأن المنفذ والمجموعة يختلفان بحسب الخادم.

يمكن لمسؤول المؤسسة إيقاف مصادقة SSH. إذا لم يظهر **SSH public keys** في إعدادات المستخدم، يمكن سؤال المسؤول أو استخدام HTTPS مع رمز وصول شخصي بدلًا من ذلك.

وثائق Microsoft الرسمية: [استخدام المصادقة بمفتاح SSH](https://learn.microsoft.com/en-us/azure/devops/repos/git/use-ssh-keys-to-authenticate).

عند استخدام ميزات GitComet Pro الخاصة بـ Azure DevOps أيضًا، تفاصيل الاتصال بالمنصة في [Azure DevOps](/gitcomet-pro/forge-connections/azure-devops/).

## Bitbucket

1. إنشاء مفتاح: `ssh-keygen -t ed25519 -C "you@example.com (bitbucket)" -f ~/.ssh/id_bitbucket`
2. على Bitbucket Cloud، يُحدَّد ترس الإعدادات ثم **Personal Bitbucket settings → SSH keys** ([bitbucket.org/account/settings/ssh-keys](https://bitbucket.org/account/settings/ssh-keys/))، ويُختار **Add key**.
3. يُدخَل عنوان للمفتاح، ثم يُلصق المفتاح العام ويُختار **Add key**.
4. اختبار الاتصال:

   ```bash
   ssh -T git@ssh.bitbucket.org
   ```

   عندما يعمل المفتاح، يفيد الرد بأن المصادقة تمت بمفتاح SSH وأن الوصول إلى shell معطّل.

صيغة عنوان SSH: `git@ssh.bitbucket.org:workspace/repository.git`

لمستودع بعيد موجود على Bitbucket Cloud عبر SSH، يُستبدل `bitbucket.org` بـ `ssh.bitbucket.org` في العنوان البعيد ويبقى مسار المستودع كما هو. [توقف Atlassian خدمة SSH على `bitbucket.org` في 10 ديسمبر 2026](https://community.atlassian.com/forums/discussion/3234032/). ولا تتأثر المستودعات البعيدة عبر HTTPS.

على Bitbucket Data Center، يُضاف المفتاح من الصورة الرمزية ثم **Manage account → SSH keys**. وغالبًا ما تستمع خدمة SSH فيه على المنفذ 7999، ولذلك يُستخدم العنوان الظاهر في مربع حوار **Clone** للمستودع، مثل `ssh://git@bitbucket.example.com:7999/project/repository.git`.

وثائق Atlassian الرسمية:

- Bitbucket Cloud: إعداد مفاتيح SSH الشخصية على [Linux](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-linux/) أو [macOS](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-macos/) أو [Windows](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-windows/)
- Bitbucket Data Center: [مفاتيح SSH للمستخدم للاستعمال الشخصي](https://confluence.atlassian.com/bitbucketserver/ssh-user-keys-for-personal-use-776639793.html)

## Gitea وForgejo

الخطوات واحدة في Gitea وForgejo والخدمتين المستضافتين gitea.com وCodeberg، وتعمل الأخيرة بـ Forgejo. ويُستخدم اسم مضيف الخدمة في كل خطوة:

| الخدمة | المضيف | صفحة مفاتيح SSH |
| --- | --- | --- |
| gitea.com | `gitea.com` | [gitea.com/user/settings/keys](https://gitea.com/user/settings/keys) |
| Codeberg | `codeberg.org` | [codeberg.org/user/settings/keys](https://codeberg.org/user/settings/keys) |
| خادم خاص | اسم مضيفه | `https://<server>/user/settings/keys` |

1. إنشاء مفتاح. لخدمة gitea.com:

   ```bash
   ssh-keygen -t ed25519 -C "you@example.com (gitea)" -f ~/.ssh/id_gitea
   ```

2. إضافة إدخال `Host` للخدمة إلى `~/.ssh/config` كما هو موضّح في [توجيه SSH إلى المفتاح](#point-ssh-at-the-key).
3. فتح الصورة الرمزية ثم **Settings → SSH / GPG Keys** (صفحة مفاتيح SSH في الجدول)، واختيار **Add key** ضمن **Manage SSH keys**.
4. إدخال اسم ولصق المفتاح العام واختيار **Add key**.
5. اختياريًا، النقر على **Verify** بجانب المفتاح واتباع التعليمات لإثبات ملكيته.
6. اختبار الاتصال:

   ```bash
   ssh -T git@gitea.com
   ```

   عندما يعمل المفتاح، يأتي الرد كتحية تذكر اسم الحساب واسم المفتاح، مثل `Hi there, <username>! You've successfully authenticated with the SSH key named <name>.` تليها العبارة `Gitea does not provide shell access.` وتذكر خوادم Forgejo اسم Forgejo بدلًا من Gitea.

   يطلب الاتصال الأول تأكيد مفتاح المضيف للخادم. يقدّم gitea.com مفتاح مضيف RSA بالبصمة `SHA256:Fo6Tm/SLyse8uglFB1JShqQWchU0kcPzSRueD1O9K0I`.

صيغة عنوان SSH: `git@gitea.com:owner/repository.git`، أو `git@codeberg.org:owner/repository.git` على Codeberg.

قد تستخدم الخوادم المستضافة ذاتيًا اسم مستخدم SSH أو منفذًا مختلفًا. يُستخدم عنوان SSH الظاهر في صفحة المستودع، مع مطابقة `User` و`Port` في `~/.ssh/config` له.

لا توفّر Gitea دليل مستخدم لمفاتيح SSH. وتنطبق وثائق Codeberg الرسمية على خوادم Gitea وForgejo أيضًا: [إضافة مفتاح SSH إلى الحساب](https://docs.codeberg.org/security/ssh-key/).

عند استخدام ميزات GitComet Pro الخاصة بـ Gitea وForgejo أيضًا، تفاصيل الاتصال بالمنصة في [Gitea وForgejo](/gitcomet-pro/forge-connections/gitea-and-forgejo/).

## استخدام المفتاح في GitComet

تنفيذ clone بعنوان SSH الخاص بالمنصة، أو تحويل مستودع بعيد موجود من HTTPS إلى SSH:

```bash
git remote set-url origin git@gitlab.com:group/project.git
```

بعد ذلك يستخدم GitComet المفتاح في fetch وpull وpush. وإذا كانت للمفتاح عبارة مرور ولم يكن محمّلًا في الوكيل، يطلبها GitComet. لا يفتح fetch التلقائي أي طلبات، ولذلك يُحمَّل المفتاح عبر `ssh-add`، أو يُشغَّل **Fetch all** مرة واحدة لإدخال عبارة المرور.

## حل المشكلات

**`Permission denied (publickey)`.** لم تقبل المنصة أي مفتاح عرضه SSH. ينبغي التأكد من أن الملف المضاف هو ملف `.pub` للمفتاح نفسه المذكور في `IdentityFile`، ومن أن إدخال `Host` يطابق تمامًا المضيف في العنوان البعيد. ويُظهر `ssh -vT git@<host>` ملفات المفاتيح التي يجرّبها SSH.

**`Too many authentication failures`.** عرض SSH عدة مفاتيح قبل المفتاح الصحيح. يُضاف `IdentitiesOnly yes` إلى إدخال المضيف في `~/.ssh/config`.

**يعمل في الطرفية ولا يعمل في GitComet.** يجب أن يصل GitComet إلى وكيل SSH نفسه وملف `~/.ssh/config` نفسه اللذين تستخدمهما الطرفية. على Linux وmacOS، يُشغَّل GitComet من جلسة يكون فيها `SSH_AUTH_SOCK` مضبوطًا. وعلى Windows، يجب أن يستخدم Git وGitComet عميل SSH نفسه.

**`Host key verification failed`.** مفتاح المضيف للخادم غير موجود في `~/.ssh/known_hosts` أو تغيّر. يُشغَّل `ssh -T git@<host>` في الطرفية، وتُقارن البصمة بما تنشره المنصة ثم تُقبل. وإذا تغيّر مفتاح المضيف ولم تعلن المنصة عن تغيير، فلا ينبغي قبوله.
