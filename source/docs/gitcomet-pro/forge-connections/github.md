---
title: GitHub
description: Connect GitComet Pro to github.com, GitHub Enterprise Cloud with data residency (GHE.com), or GitHub Enterprise Server. Lists the fine-grained token permissions each feature needs and what a GHE.com address looks like.
section: GitComet Pro
sectionTitle: GitComet Pro
sectionOrder: 8
order: 2
---

GitComet Pro works with **github.com**, **GitHub Enterprise Cloud with data residency** (an address ending in `.ghe.com`), and **GitHub Enterprise Server**. Which one you have decides how you connect:

| Your GitHub | Its address | Use |
| --- | --- | --- |
| github.com, including Enterprise Cloud organizations hosted there | `github.com` | Browser sign-in, or a [personal access token](#create-a-fine-grained-token) |
| GitHub Enterprise Cloud with data residency (GHE.com) | `SUBDOMAIN.ghe.com`, such as `octocorp.ghe.com` | A [personal access token](#connect-to-ghe-com). Needs GitComet Pro 1.0.6 or later. |
| GitHub Enterprise Server | your server's own address | A personal access token. See the [version support](../../forge-support-matrix/#opening-a-private-pull-request-on-github-enterprise-server). |

Not sure which one you have? Look at the address of a repository in your browser. If it starts with `https://github.com/`, use github.com, even when your company pays for GitHub Enterprise. If it ends in `.ghe.com`, follow [Connect to GHE.com](#connect-to-ghe-com).

## Sign in with your browser

Browser sign-in works for github.com only.

1. Open Global Settings (`Cmd+,` on macOS, `Ctrl+,` on Windows and Linux) and choose **Forge connections**.
2. Choose **Create connection**, then **GitHub**, then **Connect GitHub**.
3. GitComet Pro shows a code. Open GitHub when you are ready, enter the code, and authorize GitComet Pro.
4. Return to GitComet Pro. The connection is saved and lists your repositories.

GitHub App access and local approval are separate. **Choose repositories on GitHub** changes which repositories the app can reach, and you still approve each one on this device.

## Create a fine-grained token

A fine-grained personal access token is limited to the repositories and permissions you choose. GitComet Pro works with one on github.com, GHE.com, and GitHub Enterprise Server releases that offer them.

1. In GitComet Pro, choose **Create connection**, then **GitHub**, then **Use a token**. For GHE.com or GitHub Enterprise Server, enter your address in **Instance URL (HTTPS)** first.
2. Choose **Create token in browser**. GitHub's **New fine-grained personal access token** page opens on that address. You can also reach it from your GitHub profile picture: **Settings → Developer settings → Personal access tokens → Fine-grained tokens**.
3. Enter a name, such as `GitComet Pro`, and an expiration.
4. Under **Resource owner**, choose the account or organization that owns the repositories. A fine-grained token reaches the repositories of one owner. An organization can require an owner's approval before the token works.
5. Under **Repository access**, choose **All repositories** or **Only select repositories**.
6. Under **Permissions → Repository permissions**, set the permissions from the next section. Leave every other row at **No access**.
7. Choose **Generate token**, then copy the token right away. GitHub shows it only once.

### Token permissions

| Repository permission | Access | What GitComet Pro uses it for |
| --- | --- | --- |
| **Metadata** | **Read-only** | List your repositories and read their settings. GitHub selects it for you. |
| **Contents** | **Read and write** | Read files, commits, branches, and diffs. Write access covers merging, updating a pull request's branch, applying a suggested change, and deleting a merged pull request's branch. |
| **Pull requests** | **Read and write** | List and open pull requests, reviews, and review threads. Write access covers creating and editing pull requests, comments, reviews, labels, and reviewer requests. |
| **Issues** | **Read and write** | List and open issues, labels, and assignees. Write access covers creating, editing, and closing issues, and comments, labels, and assignees. |
| **Actions** | **Read and write** | List workflows, runs, jobs, logs, and artifacts. Write access covers starting, rerunning, and canceling runs. |
| **Commit statuses** | **Read-only** | Show the statuses that other services report on a pull request's commits. |

Add one more permission only if you need it:

- **Workflows: Read and write**: needed when a change you make from GitComet Pro touches a file under `.github/workflows`, such as applying a suggested change to a workflow. GitHub refuses those changes without it.
- **Administration: Read-only**: offer the repository's teams when you request reviewers. Without it, you can still enter a team's name yourself.
- **Administration: Read and write**: also publish a local repository as a new repository on GitHub.

Choose a narrower set if you need less:

- **Browse only:** set **Contents**, **Pull requests**, **Issues**, and **Actions** to **Read-only**. You can see pull requests, issues, and runs, but every action that changes something fails with a permission error from GitHub.

A token never gives you more than your own permissions on GitHub. If you cannot merge a pull request in the browser, a token with **Contents: Read and write** will not let you do it either.

### Checks with a fine-grained token

GitHub does not offer a **Checks** permission for fine-grained personal access tokens, so it refuses a fine-grained token that asks for a check run. GitComet Pro 1.0.6 and later reads a pull request's checks through the **Actions** permission instead:

- **GitHub Actions jobs** appear on the **Checks** tab with their state, duration, and logs, the same as with any other token.
- **Commit statuses** appear as usual.
- **Checks from other GitHub Apps**, such as a code scanning or deployment service, cannot be listed. The **Checks** tab says so when a pull request has any.
- **Check annotations** in Review are not available.

If you need the checks from other apps or the annotations, connect with a [classic token](#use-a-classic-token) instead.

GitComet Pro 1.0.5 and earlier show an error on the **Checks** tab with a fine-grained token.

## Use a classic token

A **personal access token (classic)** works wherever your organization or enterprise permits classic tokens. Create one under **Settings → Developer settings → Personal access tokens → Tokens (classic)** with these scopes:

| Scope | What GitComet Pro uses it for |
| --- | --- |
| `repo` | Everything in the [permissions table](#token-permissions), including check runs, for every repository your account can reach. |
| `workflow` | Changing files under `.github/workflows`. Add it only if you need that. |

If your organization uses SAML single sign-on, choose **Configure SSO** beside the token on GitHub and authorize it for the organization. Until you do, GitHub hides that organization's repositories from the token.

## Connect with the token

1. In **Forge connections**, choose **Create connection**, then **GitHub**, then **Use a token**.
2. Fill in the form:
   - **Instance URL (HTTPS):** leave blank for github.com. For GHE.com, enter your enterprise's address, such as `https://octocorp.ghe.com`. For GitHub Enterprise Server, enter your server's address.
   - **Personal / API / access token:** paste the token.
   - **Repository URL (optional):** leave blank.
3. Choose **Connect with token**.

GitComet Pro checks the token by asking GitHub who it belongs to, then saves it in your operating system's keychain. The token never leaves your device except to go to GitHub.

When the connection is saved, its **Repository access** list shows your repositories. Select each repository you want to use in GitComet Pro to approve it on this device.

## Connect to GHE.com

GitHub Enterprise Cloud with data residency gives your enterprise its own address, `SUBDOMAIN.ghe.com`. GitComet Pro 1.0.6 and later connect to it with a token.

1. Sign in to your enterprise in the browser, at `https://SUBDOMAIN.ghe.com`.
2. [Create a fine-grained token](#create-a-fine-grained-token) there, or a [classic token](#use-a-classic-token). A token from github.com does not work on GHE.com: the two are separate services with separate accounts.
3. [Connect with the token](#connect-with-the-token), entering `https://SUBDOMAIN.ghe.com` as the **Instance URL (HTTPS)**. Enter the address you see in the browser, without a path. GitComet Pro finds the API at `api.SUBDOMAIN.ghe.com` itself.

What is different on GHE.com:

- **Browser sign-in is not available.** The connect button is disabled and the form says **Browser sign-in is unavailable for this host in this build**. Use a token.
- **Accounts are managed by your enterprise.** Your username carries your enterprise's short code, such as `mona_octocorp`. Repositories you can reach are the ones your enterprise gives that account.
- **GitHub's native pull request stacks** are read on github.com only.
- Everything else follows the **GitHub.com** column of the [Forge Support Matrix](../../forge-support-matrix/).

If your network allows only listed hosts, GitComet Pro needs to reach `SUBDOMAIN.ghe.com` and `api.SUBDOMAIN.ghe.com` over HTTPS.

Git itself is not affected by any of this. Cloning, fetching, and pushing to a GHE.com repository use your Git credentials or SSH key, with or without a forge connection.

## When the token expires or is revoked

GitHub rejects an expired or revoked token, and the connection shows **Reconnect required**. To fix it:

1. Create a new token with the same permissions, or choose **Regenerate token** beside the old one on GitHub.
2. In GitComet Pro, open the connection's menu and choose **Reconnect**.
3. Choose **Use a token**, paste the new token, and choose **Reconnect with token**.
4. Approve your repositories again. Reconnecting clears the approvals.

## Troubleshooting

**"This host uses GitHub Enterprise Cloud on GHE.com. … This edition currently has no GitComet forge integration."** GitComet Pro 1.0.5 refused every `.ghe.com` address, including connections made with 1.0.4. Update to GitComet Pro 1.0.6 or later. A connection saved earlier works again without reconnecting.

**The token is rejected straight away.** Check that the token was created on the same address you entered. A github.com token does not work on GHE.com or GitHub Enterprise Server, and the other way round.

**A repository is missing from the list.** A fine-grained token lists only the repositories of its **Resource owner** that you selected under **Repository access**. Edit the token on GitHub, then choose **Refresh repositories**. If the owner is an organization, an owner may still need to approve the token. For a classic token, authorize it for your organization's single sign-on.

**The Checks tab says some checks are not shown.** GitHub has no Checks permission for fine-grained tokens, so checks from apps other than GitHub Actions cannot be listed. See [Checks with a fine-grained token](#checks-with-a-fine-grained-token).

**The Checks tab shows a permission error naming Actions.** The token is missing **Actions: Read-only** or higher. Edit the token on GitHub and add it. You do not need to reconnect.

**Pull requests load, but commenting, labeling, or creating fails.** The token has **Pull requests** or **Issues** at **Read-only**. Set them to **Read and write**.

**Merging or updating a branch fails.** The token needs **Contents: Read and write**, and your account needs permission to do the same on GitHub.

**Starting, rerunning, or canceling a run fails.** The token needs **Actions: Read and write**.

**A change to a workflow file is refused.** Add **Workflows: Read and write** to a fine-grained token, or the `workflow` scope to a classic token.

**An error mentions the server's version.** Older GitHub Enterprise Server releases lack some of what GitComet Pro asks for. See the [Forge Support Matrix](../../forge-support-matrix/).
