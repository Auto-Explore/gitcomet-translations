---
title: The review inbox
navTitle: Review
description: Open Review in GitComet Pro to see the pull requests waiting for you, the reviews you have started, and local branches and worktrees you can review.
section: pro-review
sectionTitle: Review
sectionOrder: 104
order: 1
reviewedVersion: "1.1.0"
---

Review is a view in the repository's action bar, next to History. It opens on the review inbox: everything in this repository you could review.

## What the inbox shows

The **Inbox** group in the sidebar filters the list.

- **Your turn**: pull requests where your review is requested, reviews of yours that have new commits, and your own pull requests that need you, for example after a failed check or a request for changes.
- **In progress**: reviews you have started, your own draft pull requests, and local work. Local work is each branch ahead of the base branch, the working tree and each linked worktree.
- **Waiting on others**: every other open pull request.
- **Everything**: all of the above.

Pull requests come from every approved remote of this checkout, so the inbox needs a [forge connection](/pro/forge-connections/) and an [approved repository](/pro/forge-connections/approve-repositories/) to list them. To list one remote only, choose it in place of **All remotes**.

A row shows its **Status**, **Checks** and **Last activity**. A review whose pull request or branch has moved on since you read it shows **New commits**. Press `/` to search the list.

When there is nothing to review, the inbox says **Nothing new to review**.

## Open a review

Select a row to preview it in the Details panel. Choose **Start review**, or **Resume review** for one you have started, or press `Enter`.

## Review something that is not listed

Under **Start a review** in the sidebar:

- **Working tree** reviews staged, unstaged and untracked changes against `HEAD`.
- **A branch or range** compares a base and a head you choose. The comparison starts where the head left the base, as a pull request would.
- **PR by number**, or `Cmd+K` / `Ctrl+K`, opens a pull request that the list has not loaded.

## Reviews without a forge

Branches, worktrees and ranges are reviewed the same way as pull requests: you mark files, write notes and finish with a decision. Without a forge, comments are kept on the device as notes and **Record decision** stores the decision with the content you read. Nothing is sent anywhere.

## Next

- [Review a pull request](/pro/review/review-a-pull-request/)
- [Comments, drafts and threads](/pro/review/comments/)
- [Approve or request changes](/pro/review/verdicts/)
- [Checks and merging](/pro/review/checks-and-merging/)
