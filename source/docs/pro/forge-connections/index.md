---
title: Connect a forge
navTitle: Forge connections
description: Connect GitHub, GitLab, Azure DevOps, Bitbucket, Gitea or Forgejo to GitComet Pro with browser sign-in or a token. Hosted and self-hosted servers are supported.
section: pro-forge-connections
sectionTitle: Forge connections
sectionOrder: 103
order: 1
reviewedVersion: "1.0.0"
---

A forge connection lets GitComet Pro read and act on pull requests, issues and CI runs for your repositories. Connections are made on the device, and their credentials stay in your operating system's keychain. Nothing about the connection is stored in your GitComet account.

## Supported forges

| Forge | Hosted | Self-hosted |
| --- | --- | --- |
| GitHub | github.com, and GitHub Enterprise Cloud with data residency on `*.ghe.com` ([setup](/gitcomet-pro/forge-connections/github/#connect-to-ghe-com)) | GitHub Enterprise Server ([version support](/gitcomet-pro/forge-support-matrix/#opening-a-private-pull-request-on-github-enterprise-server)) |
| GitLab | gitlab.com | GitLab self-managed |
| Azure DevOps | Azure DevOps Services | Azure DevOps Server |
| Bitbucket | Bitbucket Cloud | Bitbucket Data Center |
| Gitea | gitea.com | Your own Gitea server |
| Forgejo | Codeberg | Your own Forgejo server |

Feature availability depends on the forge and server version. See the [forge support matrix](/gitcomet-pro/forge-support-matrix/) for version-specific coverage.

## Create a connection

1. Open Global Settings → **Forge connections** and select **Create connection**.
2. Choose the forge.
3. Choose browser sign-in, or **Use a token**. For a self-hosted server, use a token.
4. Follow the steps for your choice below. When the connection is made, GitComet loads the repositories it can see.
5. [Approve the repositories](/pro/forge-connections/approve-repositories/) you want to use on this device. A new connection starts with none approved.

### Browser sign-in

On GitHub, GitComet shows a code before it opens anything. Select **Copy code**, then **Open sign-in page**, and enter the code there. The code stays visible while GitComet waits; **Cancel** stops the attempt.

GitHub access comes through the GitComet Pro GitHub App. After you sign in, select **Choose repositories on GitHub**, choose the account or organisation and **Only select repositories**, then return to GitComet and select **Refresh repositories**. An organisation may need an owner to approve the installation first.

GitLab.com, Azure DevOps Services, gitea.com and Codeberg open the forge's sign-in page in your browser and return to GitComet when you authorise it. If the browser does not open, select **Open sign-in page** again or enter the address yourself. Azure DevOps uses your Microsoft work or school account.

Where browser sign-in is not available for a host, GitComet says so; choose **Use a token** instead.

### Token

Select **Use a token**, then **Create token in browser** to open the forge's token settings, or paste a token you already have. Grant only what you need:

| Forge | Token |
| --- | --- |
| GitHub | A fine-grained personal access token restricted to selected repositories |
| GitLab | An API token with the `api` scope. A project access token can verify a repository URL. |
| Azure DevOps | A personal access token with Code and Build permissions for the actions you use |
| Bitbucket Cloud | An Atlassian API token or access token. Add your Atlassian account email to use it with Basic authentication. App passwords are not supported. |
| Bitbucket Data Center | A username and HTTP access token |
| Gitea and Forgejo | An access token |

For a self-hosted server, enter its HTTPS address, including a port or path where it has one, such as `https://git.example.com:8443/bitbucket`. Azure DevOps also needs the organisation or collection, and Bitbucket Cloud the workspace. Servers you reach over a VPN work, because the desktop connects to them directly.

## Manage connections

Global Settings → **Forge connections** lists each connection with its forge, account, host and status.

- **Enabled** pauses or resumes a connection. Turning it off cancels its pending work but keeps its credential, approvals and local reviews.
- **Reconnect**, from the connection's right-click or action menu, signs in again. Reconnecting starts with no approved repositories.
- **Remove connection** deletes its credential, approvals and local review data from this device, including unsent drafts. It does not revoke the token at the forge; do that in the forge's settings.

Signing in again with the same forge account reuses its connection. Different accounts and hosts stay separate, and GitComet never falls back from one account to another.

On Linux, connections need an unlocked keychain that provides Secret Service, such as GNOME Keyring. If the keychain is locked, GitComet cannot create a connection.
