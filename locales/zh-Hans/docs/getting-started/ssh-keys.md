---
title: "SSH 密钥"
description: "了解 SSH 密钥如何为远程 Git 仓库提供安全的身份验证，以及如何管理它们。"
section: Getting Started
sectionTitle: "快速上手"
sectionOrder: 3
order: 4
origin: ai
---

SSH 密钥提供了一种安全的方式来向远程 Git 仓库验证身份，无需每次操作都输入密码。

SSH 不会通过网络发送密码，而是使用加密密钥来证明你的计算机有权访问远程服务。

## GitComet 中的 SSH

对于 SSH 远程仓库，GitComet 使用你本地的 Git 和 SSH 设置。克隆、获取、拉取和推送可以在应用中显示身份验证、私钥密码短语和主机验证提示。每个提示都以通知的形式出现，并一直保留到你回应为止。

如果想使用基于密钥的身份验证，请使用 SSH 远程 URL，例如 `git@github.com:example/project.git`。HTTPS URL 则使用你的 Git 托管平台的 HTTPS 身份验证和凭据助手。更换 SSH 密钥不会改变 HTTPS 远程仓库使用的凭据。

有关在 GitHub、GitLab、Azure DevOps、Bitbucket、Gitea 和 Forgejo 上逐步设置的说明，请参阅[用于 Git 托管平台的 SSH 密钥](/getting-started/ssh-keys-for-git-hosts/)。

下面的命令在终端中使用 OpenSSH 管理密钥。在 Windows 上，请在 Git Bash 中运行这些 shell 示例，或使用与你的 SSH 安装相对应的路径和命令。

## SSH 密钥基础

SSH 身份验证使用一对密钥：

- **私钥**：保存在你的本地计算机上，例如 `~/.ssh/id_ed25519`
- **公钥**：添加到 GitHub 等 Git 托管服务中

`.pub` 扩展名表示该密钥文件是公钥。例如，`~/.ssh/id_ed25519.pub` 是与 `~/.ssh/id_ed25519` 对应的公钥。

私钥只应保存在你信任的设备上。

公钥可以提供给你要进行身份验证的 Git 服务。

## 管理 SSH 密钥

### 查看密钥

首先检查你的计算机上是否已有 SSH 密钥。

在大多数系统上，SSH 密钥保存在 `~/.ssh/` 目录中。

使用以下命令查看现有公钥的类型、指纹和注释：

```bash
ssh-keygen -lf ~/.ssh/id_ed25519.pub
```

### 生成新密钥

当你还没有密钥，或者想为不同的计算机或账户使用单独的密钥时，请生成新密钥。

Ed25519 是目前 Git 身份验证常用的默认选择。

```bash
ssh-keygen -t ed25519 -C "your_email@example.com"
```

### 导入现有密钥

如果你已有来自其他环境的 SSH 密钥对，可以导入它，而不必创建新的密钥对。

请确保私钥安全，并将匹配的公钥添加到你使用的 Git 服务中。

```bash
mkdir -p ~/.ssh
chmod 700 ~/.ssh
cp /path/to/id_ed25519 ~/.ssh/id_ed25519
cp /path/to/id_ed25519.pub ~/.ssh/id_ed25519.pub
chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub
```

### 复制公钥

当 Git 托管服务要求提供你的 SSH 密钥时，它需要的是**公钥**文件的内容。

```bash
cat ~/.ssh/id_ed25519.pub
```

在 Git 托管服务上将该公钥添加到你账户的 SSH 密钥中。如果你的密钥受密码短语保护，可以将它加载到正在运行的 SSH agent 中：

```bash
ssh-add ~/.ssh/id_ed25519
```

如果 GitComet 不断提示或身份验证失败，请确认它可以访问与终端相同的 SSH agent 和密钥配置。首次连接时，请先对照 Git 托管服务公布的指纹核对主机指纹，然后再接受。

### 导出密钥

仅在需要将密钥移到另一个受信任的系统或创建备份时才导出密钥。

请将导出的私钥视为敏感机密。

```bash
cp ~/.ssh/id_ed25519 /path/to/backup/id_ed25519
cp ~/.ssh/id_ed25519.pub /path/to/backup/id_ed25519.pub
```

### 删除密钥

删除不再使用的密钥，尤其是在设备已停用或应撤销访问权限时。

删除密钥时，还应从注册过它的所有 Git 托管服务中移除对应的公钥。

```bash
rm ~/.ssh/id_ed25519 ~/.ssh/id_ed25519.pub
```
