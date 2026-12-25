---
title: "SSH 金鑰"
description: "了解 SSH 金鑰如何為遠端 Git 版本庫提供安全的身分驗證，以及如何管理它們。"
section: Getting Started
sectionTitle: "快速上手"
sectionOrder: 3
order: 4
origin: ai
---

SSH 金鑰提供了一種安全的方式來向遠端 Git 版本庫驗證身分，不需每次操作都輸入密碼。

SSH 不會透過網路傳送密碼，而是使用加密金鑰來證明你的電腦有權存取遠端服務。

## GitComet 中的 SSH

對於 SSH 遠端，GitComet 使用你本機的 Git 和 SSH 設定。拓製、抓取、拉取和推送可以在應用程式中顯示身分驗證、私密金鑰複雜密碼和主機驗證提示。每個提示都以通知的形式出現，並一直保留到你回應為止。

如果想使用以金鑰為基礎的身分驗證，請使用 SSH 遠端 URL，例如 `git@github.com:example/project.git`。HTTPS URL 則使用你的 Git 託管平台的 HTTPS 身分驗證和憑證協助程式。更換 SSH 金鑰不會改變 HTTPS 遠端使用的憑證。

有關在 GitHub、GitLab、Azure DevOps、Bitbucket、Gitea 和 Forgejo 上逐步設定的說明，請參閱[用於 Git 託管平台的 SSH 金鑰](/getting-started/ssh-keys-for-git-hosts/)。

下面的指令在終端機中使用 OpenSSH 管理金鑰。在 Windows 上，請在 Git Bash 中執行這些 shell 範例，或使用與你的 SSH 安裝相對應的路徑和指令。

## SSH 金鑰基礎

SSH 身分驗證使用一對金鑰：

- **私密金鑰**：儲存在你的本機電腦上，例如 `~/.ssh/id_ed25519`
- **公開金鑰**：新增到 GitHub 等 Git 託管服務中

`.pub` 副檔名表示該金鑰檔案是公開金鑰。例如，`~/.ssh/id_ed25519.pub` 是與 `~/.ssh/id_ed25519` 對應的公開金鑰。

私密金鑰只應儲存在你信任的裝置上。

公開金鑰可以提供給你要進行身分驗證的 Git 服務。

## 管理 SSH 金鑰

### 查看金鑰

首先檢查你的電腦上是否已有 SSH 金鑰。

在大多數系統上，SSH 金鑰儲存在 `~/.ssh/` 目錄中。

使用以下指令查看現有公開金鑰的類型、指紋和註解：

```bash
ssh-keygen -lf ~/.ssh/id_ed25519.pub
```

### 產生新金鑰

當你還沒有金鑰，或者想為不同的電腦或帳號使用個別的金鑰時，請產生新金鑰。

Ed25519 是目前 Git 身分驗證常用的預設選擇。

```bash
ssh-keygen -t ed25519 -C "your_email@example.com"
```

### 匯入現有金鑰

如果你已有來自其他環境的 SSH 金鑰組，可以匯入它，而不必建立新的金鑰組。

請確保私密金鑰安全，並將相符的公開金鑰新增到你使用的 Git 服務中。

```bash
mkdir -p ~/.ssh
chmod 700 ~/.ssh
cp /path/to/id_ed25519 ~/.ssh/id_ed25519
cp /path/to/id_ed25519.pub ~/.ssh/id_ed25519.pub
chmod 600 ~/.ssh/id_ed25519
chmod 644 ~/.ssh/id_ed25519.pub
```

### 複製公開金鑰

當 Git 託管服務要求提供你的 SSH 金鑰時，它需要的是**公開**金鑰檔案的內容。

```bash
cat ~/.ssh/id_ed25519.pub
```

在 Git 託管服務上將該公開金鑰新增到你帳號的 SSH 金鑰中。如果你的金鑰受複雜密碼保護，可以將它載入到正在執行的 SSH agent 中：

```bash
ssh-add ~/.ssh/id_ed25519
```

如果 GitComet 不斷提示或身分驗證失敗，請確認它可以存取與終端機相同的 SSH agent 和金鑰設定。首次連線時，請先對照 Git 託管服務公布的指紋核對主機指紋，然後再接受。

### 匯出金鑰

僅在需要將金鑰移到另一個受信任的系統或建立備份時才匯出金鑰。

請將匯出的私密金鑰視為敏感機密。

```bash
cp ~/.ssh/id_ed25519 /path/to/backup/id_ed25519
cp ~/.ssh/id_ed25519.pub /path/to/backup/id_ed25519.pub
```

### 刪除金鑰

刪除不再使用的金鑰，尤其是在裝置已停用或應撤銷存取權時。

刪除金鑰時，也應從註冊過它的所有 Git 託管服務中移除對應的公開金鑰。

```bash
rm ~/.ssh/id_ed25519 ~/.ssh/id_ed25519.pub
```
