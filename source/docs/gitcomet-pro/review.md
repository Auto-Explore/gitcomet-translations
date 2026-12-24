---
title: Review
description: Review pull requests, branches, and uncommitted work in GitComet Pro file by file. The inbox shows what waits for you, marks remember the content you read, and Finish review posts your decision.
section: GitComet Pro
sectionTitle: GitComet Pro
sectionOrder: 8
order: 6
reviewedVersion: "1.1.0"
---

Review lets you read a change file by file in GitComet's own file list and diff view, and remembers what you have read. Open it with the **Review** tab beside History.

Review reads the change from your local Git repository. Reviewing never stages, commits, or merges anything.

## The review inbox

Review opens on an inbox of everything you can review in this repository. The sidebar's **Inbox** group filters the list:

| Filter | What it shows |
| --- | --- |
| **Everything** | Every row below. |
| **Your turn** | Pull requests where your review is requested, reviews of yours that have new commits, and your own pull requests that need you, for example after a failed check or a request for changes. |
| **In progress** | Reviews you have started, your own draft pull requests, and local work: branches ahead of the base branch, the working tree, and linked worktrees. |
| **Waiting on others** | Every other open pull request. |

Pull requests come from every approved remote of the checkout that has a [forge connection](../forge-connections/). Choose a remote in place of **All remotes** to list one remote only. Merged pull requests are left out.

**Search reviews**, or `/`, filters the list. The two icon buttons in the list header narrow it to **Needs attention** or **Changed since review**. A row whose pull request or branch has moved on since you read it shows **New commits** in its **Status** column.

Select a row to preview it in the **Details** panel, then choose **Start review** or **Resume review**, or press `Enter`.

### Start a review of something else

Under **Start a review** in the sidebar:

- **Working tree** reviews staged, unstaged, and untracked changes against `HEAD`.
- **A branch or range** compares any base and head. The comparison starts where the head left the base, as a pull request would.
- **PR by number**, or `Cmd+K` / `Ctrl+K`, opens a pull request that the list has not loaded. On GitLab it reads **MR by number**.

## Read and mark files

Select a file to see its diff. Mark each file as reviewed when you have read it. A mark records the content you read: if the file changes afterwards, it shows **Changed since review** and needs review again.

With **Scroll through all files** on in the diff toolbar, Review shows every file in one scrolling view. Each file's header has a checkbox that marks it in place, and `R` marks the current file without scrolling.

With **Auto-mark** on in the diff's bottom bar, a file is marked reviewed once you have visited every change in it. Global Settings → **Code Review** → **Automatically mark viewed files reviewed** sets whether Auto-mark starts on.

On GitHub, files you mark as viewed also sync to the pull request. On other forges, marks stay on this device.

If the author pushes while you are reading, a banner says that a newer revision is waiting. You keep reading the revision you opened until you choose **Advance**; marks on unchanged files carry over.

| Key | Action |
| --- | --- |
| `J` | Next file |
| `K` | Previous file |
| `R` | Mark the file reviewed, or not |
| `U` | Mark the file unreviewed |
| `C` | Comment on the selected lines |
| `E` | Show the checks |
| `Esc` | Back to the inbox |
| `?` | Show these keys |

The same actions are in the command palette under **Review:**. In the inbox, `Up` / `Down` or `K` / `J` move through the rows and `Home` / `End` go to the first or last row.

## Details tabs

The **Details** panel has these tabs for the open review:

- **Context**: what the change is about and where to start, related files, and the owners of the selected file.
- **Evidence**: the pull request's **Checks** and their annotations.
- **Impact**: the selected file's neighbourhood, such as new calls, callers, and related tests.
- **Hotspots**: how often the changed code has changed recently.
- **Discussion**: the pull request's comment threads. Reply, resolve, edit, and delete comments, and add your own on selected lines. Comments whose lines have changed are marked **Outdated**.
- **Activity**: further actions the forge offers for the pull request, such as its notifications.

## Finish a review

Choose **Finish review**. Marking the last file yourself also opens it. GitComet Pro shows how many files you have not reviewed yet, how many threads are open, and how many draft comments it will post. Choose **Comment**, **Approve**, or **Request changes**, then **Finish review** to post your review and its draft comments to the forge.

**Exit review** ends the review without a verdict and posts nothing.

For a branch, a range, or uncommitted work there is nothing to post, so the button says **Record decision** and the decision stays on this device.

After you finish, **Discussion** shows how the review ended, such as **You approved this**, with **Open pull request page** to continue in [Explore](../explore/).

## Review with AI

On a pull request, the **Report** tab holds the AI report, where coding agents you choose review the pull request and a manager model combines their answers into findings. See [AI review reports](../ai-features/#ai-review-reports).

## Stacked pull requests

When a pull request is part of a stack, Review shows the related pull requests and offers stack maintenance such as **Rebase stack**, **Merge bottom PR**, and **Open next PR**.
