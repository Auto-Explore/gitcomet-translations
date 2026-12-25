---
title: "用於 Git 託管平台的 SSH 金鑰"
navTitle: "用於 Git 託管平台的 SSH 金鑰"
description: "為 GitHub、GitLab、Azure DevOps、Bitbucket、Gitea 或 Forgejo 建立 SSH 金鑰，將其新增到你的帳號，透過 ~/.ssh/config 讓 SSH 使用它，並在 GitComet 或 GitComet Pro 中使用之前測試連線。"
section: Getting Started
sectionTitle: "快速上手"
sectionOrder: 3
order: 4
origin: ai
---

本頁介紹如何為 GitComet 支援的每個 Git 託管服務（程式碼託管平台）設定 SSH 金鑰。GitComet 和 GitComet Pro 的步驟相同：兩者都使用你本機的 Git 和 OpenSSH 設定，透過 SSH 進行拓製、抓取、拉取和推送。

GitComet Pro 的[程式碼託管平台連線](/gitcomet-pro/forge-connections/)與 SSH 是分開的。它使用瀏覽器登入或權杖來顯示 pull request 和管線，不會改變 Git 的身分驗證方式。若要抓取和推送，你仍然需要 SSH 金鑰或 HTTPS 憑證。

有關金鑰組的背景知識，以及如何查看、備份或刪除金鑰，請參閱 [SSH 金鑰](/getting-started/ssh-keys/)。在 Windows 上，請在 Git Bash 中執行下面的指令。

## 概觀

對於每個程式碼託管平台：

1. 建立金鑰，通常每個平台和每台電腦各用一個。
2. 將**公開**金鑰（`.pub`）新增到你在該平台上的帳號。
3. 在 `~/.ssh/config` 中新增 `Host` 項目，讓 SSH 對該平台使用這個金鑰。
4. 使用 `ssh -T` 測試連線。
5. 使用該平台的 SSH URL 拓製，或將現有遠端改為該 URL。

每個平台使用個別的金鑰，可以在撤銷其中一個時不影響其他金鑰。有多個金鑰時，在 `~/.ssh/config` 中加入帶有 `IdentitiesOnly yes` 的項目很重要：沒有它，SSH 會逐一嘗試能找到的所有金鑰，而有些伺服器會在失敗次數過多後中斷連線。

## 建立金鑰

Ed25519 適用於 GitHub、GitLab、Bitbucket、Gitea 和 Forgejo：

```bash
ssh-keygen -t ed25519 -C "you@example.com (gitlab)" -f ~/.ssh/id_gitlab
```

Azure DevOps 只接受 RSA 金鑰，Azure DevOps Services 和 Azure DevOps Server 都是如此：

```bash
ssh-keygen -t rsa -b 4096 -C "you@example.com (azure devops)" -f ~/.ssh/id_azuredevops
```

`-f` 指定檔名，因此新金鑰不會覆寫預設的 `~/.ssh/id_ed25519`。`-C` 是註解，方便你日後在平台的金鑰清單中辨識該金鑰。

當 `ssh-keygen` 要求輸入複雜密碼時，請設定一個。GitComet 需要該金鑰時會在應用程式中顯示複雜密碼提示。為避免每次都輸入，請使用 `ssh-add ~/.ssh/id_gitlab` 將金鑰載入到你的 SSH agent 中。若要為現有金鑰新增或變更複雜密碼，請執行 `ssh-keygen -p -f ~/.ssh/id_gitlab`。

印出公開金鑰以便複製：

```bash
cat ~/.ssh/id_gitlab.pub
```

貼上完整的一整行，從金鑰類型（`ssh-ed25519` 或 `ssh-rsa`）到註解。切勿貼上私密金鑰，也就是不帶 `.pub` 的檔案。

## 讓 SSH 使用該金鑰

在 `~/.ssh/config` 中為每個平台新增一個項目。如果該檔案不存在，請建立它，並確保只有你自己可以讀取（`chmod 600 ~/.ssh/config`）。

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

只保留你使用的平台。對於自架伺服器，請在 `Host` 和 `HostName` 中填入其主機名稱；如果其 SSH 服務不在連接埠 22 上接聽，請新增 `Port` 行。

首次連線時，SSH 會要求你確認伺服器的主機金鑰指紋。接受之前，請與平台公布的指紋進行比較：[GitHub](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints)、[GitLab.com](https://docs.gitlab.com/user/gitlab_com/#ssh-host-keys-fingerprints)、[Azure DevOps](https://learn.microsoft.com/en-us/azure/devops/repos/git/use-ssh-keys-to-authenticate)、[Bitbucket Cloud](https://bitbucket.org/site/ssh) 和 [Codeberg](https://docs.codeberg.org/security/ssh-fingerprint/)。對於自架伺服器，請詢問其管理員。

## GitHub

1. 建立金鑰：`ssh-keygen -t ed25519 -C "you@example.com (github)" -f ~/.ssh/id_github`
2. 在 GitHub 上，開啟 **Settings → SSH and GPG keys**（[github.com/settings/keys](https://github.com/settings/keys)），然後選擇 **New SSH key**。
3. 將 **Key type** 保持為 **Authentication Key**，貼上公開金鑰，然後選擇 **Add SSH key**。
4. 測試連線：

   ```bash
   ssh -T git@github.com
   ```

   金鑰可用時，會回覆 `Hi <username>! You've successfully authenticated, but GitHub does not provide shell access.`

SSH URL 格式：`git@github.com:owner/repository.git`

如果你的組織使用 SAML 單一登入，請在 GitHub 上開啟該金鑰旁邊的 **Configure SSO**，並為該組織授權。在此之前，即使 `ssh -T` 成功，對該組織版本庫的 Git 操作也會失敗。

GitHub 官方文件：

- [產生新的 SSH 金鑰並將其新增到 ssh-agent](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent)
- [將新的 SSH 金鑰新增到你的 GitHub 帳號](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account)
- [測試 SSH 連線](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/testing-your-ssh-connection)
- [授權 SSH 金鑰用於單一登入](https://docs.github.com/en/enterprise-cloud@latest/authentication/authenticating-with-single-sign-on/authorizing-an-ssh-key-for-use-with-single-sign-on)

## GitLab

1. 建立金鑰：`ssh-keygen -t ed25519 -C "you@example.com (gitlab)" -f ~/.ssh/id_gitlab`
2. 在 GitLab 上，選擇你的頭像，再選擇 **Preferences → SSH Keys**（[gitlab.com/-/user_settings/ssh_keys](https://gitlab.com/-/user_settings/ssh_keys)），然後選擇 **Add new key**。
3. 貼上公開金鑰。將 **Usage type** 保持為 **Authentication & Signing**，或選擇 **Authentication**。如果你們的政策要求，請設定到期日，然後選擇 **Add key**。
4. 測試連線：

   ```bash
   ssh -T git@gitlab.com
   ```

   金鑰可用時，會回覆 `Welcome to GitLab, @<username>!`

SSH URL 格式：`git@gitlab.com:group/project.git`

對於 GitLab Self-Managed，請在各步驟、測試和 `~/.ssh/config` 中使用你的伺服器主機名稱代替 `gitlab.com`。金鑰到期後，GitLab 將不再接受它，因此請在到期之前新增金鑰。

GitLab 官方文件：[使用 SSH 金鑰與 GitLab 通訊](https://docs.gitlab.com/user/ssh/)。

## Azure DevOps

1. 建立 RSA 金鑰：`ssh-keygen -t rsa -b 4096 -C "you@example.com (azure devops)" -f ~/.ssh/id_azuredevops`
2. 在 Azure DevOps 中，開啟 **User settings**（頭像旁邊的圖示），然後選擇 **SSH public keys**。你也可以直接前往 `https://dev.azure.com/<organization>/_usersSettings/keys`。
3. 選擇 **+ New Key**，輸入名稱，貼上公開金鑰，然後選擇 **Add**。
4. 測試連線：

   ```bash
   ssh -T git@ssh.dev.azure.com
   ```

   金鑰可用時，會回覆 `remote: Shell access is not supported.`，這表示金鑰已被接受。金鑰被拒絕時，會回報 `Permission denied (publickey)`。

Azure DevOps Services 的 SSH URL 格式：

```text
git@ssh.dev.azure.com:v3/<organization>/<project>/<repository>
```

例如，位於 `https://dev.azure.com/contoso/Website/_git/website` 的版本庫使用 `git@ssh.dev.azure.com:v3/contoso/Website/website` 拓製。版本庫的 **Clone** 按鈕在 **SSH** 下顯示確切的 URL。

較舊的 `*.visualstudio.com` 組織使用 `vs-ssh.visualstudio.com` 作為 SSH 主機。如果你的 URL 使用它，請在 `~/.ssh/config` 中新增使用同一金鑰的 `Host vs-ssh.visualstudio.com` 項目。

在 Azure DevOps Server 上，SSH URL 類似於 `ssh://devops.example.com:22/<collection>/<project>/_git/<repository>`。請使用 **Clone** 按鈕中的 URL：連接埠和集合取決於你的伺服器。

組織管理員可以關閉 SSH 身分驗證。如果你的使用者設定中沒有 **SSH public keys**，請詢問管理員，或改用 HTTPS 和個人存取權杖。

Microsoft 官方文件：[使用 SSH 金鑰身分驗證](https://learn.microsoft.com/en-us/azure/devops/repos/git/use-ssh-keys-to-authenticate)。

如果你還使用 GitComet Pro 的 Azure DevOps 功能，有關平台連線請參閱 [Azure DevOps](/gitcomet-pro/forge-connections/azure-devops/)。

## Bitbucket

1. 建立金鑰：`ssh-keygen -t ed25519 -C "you@example.com (bitbucket)" -f ~/.ssh/id_bitbucket`
2. 在 Bitbucket Cloud 上，選擇設定齒輪，再選擇 **Personal Bitbucket settings → SSH keys**（[bitbucket.org/account/settings/ssh-keys](https://bitbucket.org/account/settings/ssh-keys/)），然後選擇 **Add key**。
3. 輸入標籤，貼上公開金鑰，然後選擇 **Add key**。
4. 測試連線：

   ```bash
   ssh -T git@ssh.bitbucket.org
   ```

   金鑰可用時，回覆的訊息會說明你已透過 SSH 金鑰進行身分驗證，並且 shell 存取已停用。

SSH URL 格式：`git@ssh.bitbucket.org:workspace/repository.git`

對於現有的 Bitbucket Cloud SSH 遠端，請將遠端 URL 中的 `bitbucket.org` 替換為 `ssh.bitbucket.org`，版本庫路徑保持不變。[Atlassian 將於 2026 年 12 月 10 日停用 `bitbucket.org` 上的 SSH](https://community.atlassian.com/forums/discussion/3234032/)。HTTPS 遠端不受影響。

在 Bitbucket Data Center 上，透過你的頭像 → **Manage account → SSH keys** 新增金鑰。其 SSH 服務通常在連接埠 7999 上接聽，因此請使用版本庫的 **Clone** 對話框中的 URL，例如 `ssh://git@bitbucket.example.com:7999/project/repository.git`。

Atlassian 官方文件：

- Bitbucket Cloud：在 [Linux](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-linux/)、[macOS](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-macos/) 或 [Windows](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-windows/) 上設定個人 SSH 金鑰
- Bitbucket Data Center：[供個人使用的 SSH 使用者金鑰](https://confluence.atlassian.com/bitbucketserver/ssh-user-keys-for-personal-use-776639793.html)

## Gitea 和 Forgejo

Gitea、Forgejo 以及託管服務 gitea.com 和 Codeberg（執行 Forgejo）的步驟相同。請在每個步驟中使用你所用服務的主機名稱：

| 服務 | 主機 | SSH 金鑰頁面 |
| --- | --- | --- |
| gitea.com | `gitea.com` | [gitea.com/user/settings/keys](https://gitea.com/user/settings/keys) |
| Codeberg | `codeberg.org` | [codeberg.org/user/settings/keys](https://codeberg.org/user/settings/keys) |
| 你自己的伺服器 | 其主機名稱 | `https://<server>/user/settings/keys` |

1. 建立金鑰。對於 gitea.com：

   ```bash
   ssh-keygen -t ed25519 -C "you@example.com (gitea)" -f ~/.ssh/id_gitea
   ```

2. 在 `~/.ssh/config` 中為該服務新增 `Host` 項目，如[讓 SSH 使用該金鑰](#point-ssh-at-the-key)中所示。
3. 開啟你的頭像，再選擇 **Settings → SSH / GPG Keys**（即表格中的 SSH 金鑰頁面），然後在 **Manage SSH keys** 下選擇 **Add key**。
4. 輸入名稱，貼上公開金鑰，然後選擇 **Add key**。
5. 可以選擇金鑰旁邊的 **Verify**，並依照說明證明該金鑰歸你所有。
6. 測試連線：

   ```bash
   ssh -T git@gitea.com
   ```

   金鑰可用時，會回覆一則包含你的帳號名稱和金鑰名稱的問候語，例如 `Hi there, <username>! You've successfully authenticated with the SSH key named <name>.`，後面接著 `Gitea does not provide shell access.` Forgejo 伺服器顯示的是 Forgejo 而不是 Gitea。

   首次連線時會要求你確認伺服器的主機金鑰。gitea.com 提供 RSA 主機金鑰，其指紋為 `SHA256:Fo6Tm/SLyse8uglFB1JShqQWchU0kcPzSRueD1O9K0I`。

SSH URL 格式：`git@gitea.com:owner/repository.git`；在 Codeberg 上為 `git@codeberg.org:owner/repository.git`。

自架伺服器可能使用不同的 SSH 使用者或連接埠。請使用版本庫頁面上顯示的 SSH URL，並讓 `~/.ssh/config` 中的 `User` 和 `Port` 與之一致。

Gitea 沒有關於 SSH 金鑰的使用者指南。Codeberg 的官方文件也適用於 Gitea 和 Forgejo 伺服器：[將 SSH 金鑰新增到你的帳號](https://docs.codeberg.org/security/ssh-key/)。

如果你還使用 GitComet Pro 的 Gitea 和 Forgejo 功能，有關平台連線請參閱 [Gitea 和 Forgejo](/gitcomet-pro/forge-connections/gitea-and-forgejo/)。

## 在 GitComet 中使用金鑰

使用平台的 SSH URL 拓製，或將現有的 HTTPS 遠端切換為 SSH：

```bash
git remote set-url origin git@gitlab.com:group/project.git
```

之後 GitComet 會在抓取、拉取和推送時使用該金鑰。如果金鑰有複雜密碼且未載入到 agent 中，GitComet 會要求你輸入。自動抓取不會開啟提示，因此請使用 `ssh-add` 載入金鑰，或執行一次 **Fetch all** 來輸入複雜密碼。

## 疑難排解

**`Permission denied (publickey)`。** 平台沒有接受 SSH 提供的任何金鑰。請檢查你新增的是否為 `IdentityFile` 所指金鑰的 `.pub` 檔案，以及 `Host` 項目是否與遠端 URL 中的主機完全一致。執行 `ssh -vT git@<host>` 可查看 SSH 嘗試了哪些金鑰檔案。

**`Too many authentication failures`。** SSH 在正確的金鑰之前提供了多個其他金鑰。請在 `~/.ssh/config` 中該主機的項目裡新增 `IdentitiesOnly yes`。

**在終端機中可用，但在 GitComet 中無法使用。** GitComet 必須能存取與終端機相同的 SSH agent 和 `~/.ssh/config`。在 Linux 和 macOS 上，請從已設定 `SSH_AUTH_SOCK` 的工作階段中啟動 GitComet。在 Windows 上，請確保 Git 和 GitComet 使用同一個 SSH 用戶端。

**`Host key verification failed`。** 伺服器的主機金鑰不在 `~/.ssh/known_hosts` 中，或者已變更。請在終端機中執行 `ssh -T git@<host>`，將指紋與平台公布的指紋進行比較，然後接受。如果主機金鑰已變更，而平台沒有公布這項變更，請不要接受。
