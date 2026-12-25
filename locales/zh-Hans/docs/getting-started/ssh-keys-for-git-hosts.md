---
title: "用于 Git 托管平台的 SSH 密钥"
navTitle: "用于 Git 托管平台的 SSH 密钥"
description: "为 GitHub、GitLab、Azure DevOps、Bitbucket、Gitea 或 Forgejo 创建 SSH 密钥，将其添加到你的账户，通过 ~/.ssh/config 让 SSH 使用它，并在 GitComet 或 GitComet Pro 中使用之前测试连接。"
section: Getting Started
sectionTitle: "快速上手"
sectionOrder: 3
order: 4
origin: ai
---

本页介绍如何为 GitComet 支持的每个 Git 托管服务（代码托管平台）设置 SSH 密钥。GitComet 和 GitComet Pro 的步骤相同：两者都使用你本地的 Git 和 OpenSSH 设置，通过 SSH 进行克隆、获取、拉取和推送。

GitComet Pro 的[代码托管平台连接](/gitcomet-pro/forge-connections/)与 SSH 是分开的。它使用浏览器登录或令牌来显示拉取请求和流水线，不会改变 Git 的身份验证方式。要获取和推送，你仍然需要 SSH 密钥或 HTTPS 凭据。

有关密钥对的背景知识，以及如何查看、备份或删除密钥，请参阅 [SSH 密钥](/getting-started/ssh-keys/)。在 Windows 上，请在 Git Bash 中运行下面的命令。

## 概述

对于每个代码托管平台：

1. 创建密钥，通常每个平台和每台计算机各用一个。
2. 将**公钥**（`.pub`）添加到你在该平台上的账户。
3. 在 `~/.ssh/config` 中添加 `Host` 条目，让 SSH 对该平台使用这个密钥。
4. 使用 `ssh -T` 测试连接。
5. 使用该平台的 SSH URL 克隆，或将现有远程仓库改为该 URL。

每个平台使用单独的密钥，可以在撤销其中一个时不影响其他密钥。有多个密钥时，在 `~/.ssh/config` 中加入带有 `IdentitiesOnly yes` 的条目很重要：没有它，SSH 会逐一尝试能找到的所有密钥，而有些服务器会在失败次数过多后断开连接。

## 创建密钥

Ed25519 适用于 GitHub、GitLab、Bitbucket、Gitea 和 Forgejo：

```bash
ssh-keygen -t ed25519 -C "you@example.com (gitlab)" -f ~/.ssh/id_gitlab
```

Azure DevOps 只接受 RSA 密钥，Azure DevOps Services 和 Azure DevOps Server 都是如此：

```bash
ssh-keygen -t rsa -b 4096 -C "you@example.com (azure devops)" -f ~/.ssh/id_azuredevops
```

`-f` 指定文件名，因此新密钥不会覆盖默认的 `~/.ssh/id_ed25519`。`-C` 是注释，便于你以后在平台的密钥列表中识别该密钥。

当 `ssh-keygen` 要求输入密码短语时，请设置一个。GitComet 需要该密钥时会在应用中显示密码短语提示。为避免每次都输入，请使用 `ssh-add ~/.ssh/id_gitlab` 将密钥加载到你的 SSH agent 中。要为现有密钥添加或更改密码短语，请运行 `ssh-keygen -p -f ~/.ssh/id_gitlab`。

打印公钥以便复制：

```bash
cat ~/.ssh/id_gitlab.pub
```

粘贴完整的一整行，从密钥类型（`ssh-ed25519` 或 `ssh-rsa`）到注释。切勿粘贴私钥，即不带 `.pub` 的文件。

## 让 SSH 使用该密钥

在 `~/.ssh/config` 中为每个平台添加一个条目。如果该文件不存在，请创建它，并确保只有你自己可以读取（`chmod 600 ~/.ssh/config`）。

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

只保留你使用的平台。对于自托管服务器，请在 `Host` 和 `HostName` 中填写其主机名；如果其 SSH 服务不在端口 22 上监听，请添加 `Port` 行。

首次连接时，SSH 会要求你确认服务器的主机密钥指纹。接受之前，请与平台公布的指纹进行比较：[GitHub](https://docs.github.com/en/authentication/keeping-your-account-and-data-secure/githubs-ssh-key-fingerprints)、[GitLab.com](https://docs.gitlab.com/user/gitlab_com/#ssh-host-keys-fingerprints)、[Azure DevOps](https://learn.microsoft.com/en-us/azure/devops/repos/git/use-ssh-keys-to-authenticate)、[Bitbucket Cloud](https://bitbucket.org/site/ssh) 和 [Codeberg](https://docs.codeberg.org/security/ssh-fingerprint/)。对于自托管服务器，请询问其管理员。

## GitHub

1. 创建密钥：`ssh-keygen -t ed25519 -C "you@example.com (github)" -f ~/.ssh/id_github`
2. 在 GitHub 上，打开 **Settings → SSH and GPG keys**（[github.com/settings/keys](https://github.com/settings/keys)），然后选择 **New SSH key**。
3. 将 **Key type** 保持为 **Authentication Key**，粘贴公钥，然后选择 **Add SSH key**。
4. 测试连接：

   ```bash
   ssh -T git@github.com
   ```

   密钥可用时，会返回 `Hi <username>! You've successfully authenticated, but GitHub does not provide shell access.`

SSH URL 格式：`git@github.com:owner/repository.git`

如果你的组织使用 SAML 单点登录，请在 GitHub 上打开该密钥旁边的 **Configure SSO**，并为该组织授权。在此之前，即使 `ssh -T` 成功，对该组织仓库的 Git 操作也会失败。

GitHub 官方文档：

- [生成新的 SSH 密钥并将其添加到 ssh-agent](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/generating-a-new-ssh-key-and-adding-it-to-the-ssh-agent)
- [将新的 SSH 密钥添加到你的 GitHub 账户](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/adding-a-new-ssh-key-to-your-github-account)
- [测试 SSH 连接](https://docs.github.com/en/authentication/connecting-to-github-with-ssh/testing-your-ssh-connection)
- [授权 SSH 密钥用于单点登录](https://docs.github.com/en/enterprise-cloud@latest/authentication/authenticating-with-single-sign-on/authorizing-an-ssh-key-for-use-with-single-sign-on)

## GitLab

1. 创建密钥：`ssh-keygen -t ed25519 -C "you@example.com (gitlab)" -f ~/.ssh/id_gitlab`
2. 在 GitLab 上，选择你的头像，再选择 **Preferences → SSH Keys**（[gitlab.com/-/user_settings/ssh_keys](https://gitlab.com/-/user_settings/ssh_keys)），然后选择 **Add new key**。
3. 粘贴公钥。将 **Usage type** 保持为 **Authentication & Signing**，或选择 **Authentication**。如果你们的策略要求，请设置到期日期，然后选择 **Add key**。
4. 测试连接：

   ```bash
   ssh -T git@gitlab.com
   ```

   密钥可用时，会返回 `Welcome to GitLab, @<username>!`

SSH URL 格式：`git@gitlab.com:group/project.git`

对于 GitLab Self-Managed，请在各步骤、测试和 `~/.ssh/config` 中使用你的服务器主机名代替 `gitlab.com`。密钥到期后，GitLab 将不再接受它，因此请在到期之前添加新密钥。

GitLab 官方文档：[使用 SSH 密钥与 GitLab 通信](https://docs.gitlab.com/user/ssh/)。

## Azure DevOps

1. 创建 RSA 密钥：`ssh-keygen -t rsa -b 4096 -C "you@example.com (azure devops)" -f ~/.ssh/id_azuredevops`
2. 在 Azure DevOps 中，打开 **User settings**（头像旁边的图标），然后选择 **SSH public keys**。你也可以直接访问 `https://dev.azure.com/<organization>/_usersSettings/keys`。
3. 选择 **+ New Key**，输入名称，粘贴公钥，然后选择 **Add**。
4. 测试连接：

   ```bash
   ssh -T git@ssh.dev.azure.com
   ```

   密钥可用时，会返回 `remote: Shell access is not supported.`，这表示密钥已被接受。密钥被拒绝时，会报告 `Permission denied (publickey)`。

Azure DevOps Services 的 SSH URL 格式：

```text
git@ssh.dev.azure.com:v3/<organization>/<project>/<repository>
```

例如，位于 `https://dev.azure.com/contoso/Website/_git/website` 的仓库使用 `git@ssh.dev.azure.com:v3/contoso/Website/website` 克隆。仓库的 **Clone** 按钮在 **SSH** 下显示确切的 URL。

较旧的 `*.visualstudio.com` 组织使用 `vs-ssh.visualstudio.com` 作为 SSH 主机。如果你的 URL 使用它，请在 `~/.ssh/config` 中添加使用同一密钥的 `Host vs-ssh.visualstudio.com` 条目。

在 Azure DevOps Server 上，SSH URL 类似于 `ssh://devops.example.com:22/<collection>/<project>/_git/<repository>`。请使用 **Clone** 按钮中的 URL：端口和集合取决于你的服务器。

组织管理员可以关闭 SSH 身份验证。如果你的用户设置中没有 **SSH public keys**，请询问管理员，或改用 HTTPS 和个人访问令牌。

Microsoft 官方文档：[使用 SSH 密钥身份验证](https://learn.microsoft.com/en-us/azure/devops/repos/git/use-ssh-keys-to-authenticate)。

如果你还使用 GitComet Pro 的 Azure DevOps 功能，有关平台连接请参阅 [Azure DevOps](/gitcomet-pro/forge-connections/azure-devops/)。

## Bitbucket

1. 创建密钥：`ssh-keygen -t ed25519 -C "you@example.com (bitbucket)" -f ~/.ssh/id_bitbucket`
2. 在 Bitbucket Cloud 上，选择设置齿轮，再选择 **Personal Bitbucket settings → SSH keys**（[bitbucket.org/account/settings/ssh-keys](https://bitbucket.org/account/settings/ssh-keys/)），然后选择 **Add key**。
3. 输入标签，粘贴公钥，然后选择 **Add key**。
4. 测试连接：

   ```bash
   ssh -T git@ssh.bitbucket.org
   ```

   密钥可用时，返回的消息会说明你已通过 SSH 密钥进行身份验证，并且 shell 访问已禁用。

SSH URL 格式：`git@ssh.bitbucket.org:workspace/repository.git`

对于现有的 Bitbucket Cloud SSH 远程仓库，请将远程 URL 中的 `bitbucket.org` 替换为 `ssh.bitbucket.org`，仓库路径保持不变。[Atlassian 将于 2026 年 12 月 10 日停用 `bitbucket.org` 上的 SSH](https://community.atlassian.com/forums/discussion/3234032/)。HTTPS 远程仓库不受影响。

在 Bitbucket Data Center 上，通过你的头像 → **Manage account → SSH keys** 添加密钥。其 SSH 服务通常在端口 7999 上监听，因此请使用仓库的 **Clone** 对话框中的 URL，例如 `ssh://git@bitbucket.example.com:7999/project/repository.git`。

Atlassian 官方文档：

- Bitbucket Cloud：在 [Linux](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-linux/)、[macOS](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-macos/) 或 [Windows](https://support.atlassian.com/bitbucket-cloud/docs/set-up-personal-ssh-keys-on-windows/) 上设置个人 SSH 密钥
- Bitbucket Data Center：[供个人使用的 SSH 用户密钥](https://confluence.atlassian.com/bitbucketserver/ssh-user-keys-for-personal-use-776639793.html)

## Gitea 和 Forgejo

Gitea、Forgejo 以及托管服务 gitea.com 和 Codeberg（运行 Forgejo）的步骤相同。请在每个步骤中使用你所用服务的主机名：

| 服务 | 主机 | SSH 密钥页面 |
| --- | --- | --- |
| gitea.com | `gitea.com` | [gitea.com/user/settings/keys](https://gitea.com/user/settings/keys) |
| Codeberg | `codeberg.org` | [codeberg.org/user/settings/keys](https://codeberg.org/user/settings/keys) |
| 你自己的服务器 | 其主机名 | `https://<server>/user/settings/keys` |

1. 创建密钥。对于 gitea.com：

   ```bash
   ssh-keygen -t ed25519 -C "you@example.com (gitea)" -f ~/.ssh/id_gitea
   ```

2. 在 `~/.ssh/config` 中为该服务添加 `Host` 条目，如[让 SSH 使用该密钥](#point-ssh-at-the-key)中所示。
3. 打开你的头像，再选择 **Settings → SSH / GPG Keys**（即表格中的 SSH 密钥页面），然后在 **Manage SSH keys** 下选择 **Add key**。
4. 输入名称，粘贴公钥，然后选择 **Add key**。
5. 可以选择密钥旁边的 **Verify**，并按照说明证明该密钥归你所有。
6. 测试连接：

   ```bash
   ssh -T git@gitea.com
   ```

   密钥可用时，会返回一条包含你的账户名和密钥名的问候语，例如 `Hi there, <username>! You've successfully authenticated with the SSH key named <name>.`，后面跟着 `Gitea does not provide shell access.` Forgejo 服务器显示的是 Forgejo 而不是 Gitea。

   首次连接时会要求你确认服务器的主机密钥。gitea.com 提供 RSA 主机密钥，其指纹为 `SHA256:Fo6Tm/SLyse8uglFB1JShqQWchU0kcPzSRueD1O9K0I`。

SSH URL 格式：`git@gitea.com:owner/repository.git`；在 Codeberg 上为 `git@codeberg.org:owner/repository.git`。

自托管服务器可能使用不同的 SSH 用户或端口。请使用仓库页面上显示的 SSH URL，并让 `~/.ssh/config` 中的 `User` 和 `Port` 与之一致。

Gitea 没有关于 SSH 密钥的用户指南。Codeberg 的官方文档也适用于 Gitea 和 Forgejo 服务器：[将 SSH 密钥添加到你的账户](https://docs.codeberg.org/security/ssh-key/)。

如果你还使用 GitComet Pro 的 Gitea 和 Forgejo 功能，有关平台连接请参阅 [Gitea 和 Forgejo](/gitcomet-pro/forge-connections/gitea-and-forgejo/)。

## 在 GitComet 中使用密钥

使用平台的 SSH URL 克隆，或将现有的 HTTPS 远程仓库切换为 SSH：

```bash
git remote set-url origin git@gitlab.com:group/project.git
```

之后 GitComet 会在获取、拉取和推送时使用该密钥。如果密钥有密码短语且未加载到 agent 中，GitComet 会要求你输入。自动获取不会打开提示，因此请使用 `ssh-add` 加载密钥，或运行一次 **Fetch all** 来输入密码短语。

## 故障排除

**`Permission denied (publickey)`。** 平台没有接受 SSH 提供的任何密钥。请检查你添加的是否为 `IdentityFile` 所指密钥的 `.pub` 文件，以及 `Host` 条目是否与远程 URL 中的主机完全一致。运行 `ssh -vT git@<host>` 可查看 SSH 尝试了哪些密钥文件。

**`Too many authentication failures`。** SSH 在正确的密钥之前提供了多个其他密钥。请在 `~/.ssh/config` 中该主机的条目里添加 `IdentitiesOnly yes`。

**在终端中可用，但在 GitComet 中不可用。** GitComet 必须能访问与终端相同的 SSH agent 和 `~/.ssh/config`。在 Linux 和 macOS 上，请从已设置 `SSH_AUTH_SOCK` 的会话中启动 GitComet。在 Windows 上，请确保 Git 和 GitComet 使用同一个 SSH 客户端。

**`Host key verification failed`。** 服务器的主机密钥不在 `~/.ssh/known_hosts` 中，或者已更改。请在终端中运行 `ssh -T git@<host>`，将指纹与平台公布的指纹进行比较，然后接受。如果主机密钥已更改，而平台没有公布这一更改，请不要接受。
