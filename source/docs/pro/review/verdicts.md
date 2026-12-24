---
title: Approve or request changes
navTitle: Approve and request changes
description: Finish a review in GitComet Pro with Comment, Approve or Request changes, and see which verdicts each forge accepts.
section: pro-review
sectionTitle: Review
sectionOrder: 104
order: 4
reviewedVersion: "1.1.0"
---

When you have read a pull request, finish the review to send your verdict, your summary and all your drafts to the forge as one review.

## Finish a review

1. Select **Finish review** in the heading. Marking the last file yourself also opens it.
2. Check the summary: how many files are not reviewed yet, how many threads are open, and how many draft comments will be posted.
3. Choose a verdict: **Comment**, **Approve** or **Request changes**. Only the verdicts the forge accepts for this pull request are offered.
4. Write a summary if you want one.
5. Select **Finish review**. The verdict, the summary and your drafts are posted to the forge.

The verdict applies to the revision you are reading. Submitting never merges; see [Checks and merging](/pro/review/checks-and-merging/).

**Exit review** ends the review without a verdict and posts nothing.

After you finish, the **Discussion** tab shows how the review ended, such as **You approved this** or **You asked for changes**. **Open pull request page** opens the pull request in Explore, where you can merge it.

To change your verdict, finish the review again with a different one.

## Verdicts by forge

For version-specific support, see the [forge support matrix](/gitcomet-pro/forge-support-matrix/).

| Forge | Verdicts offered |
| --- | --- |
| GitHub and GitHub Enterprise | Comment, Approve, Request changes |
| GitLab | Comment, Approve. Request changes on GitLab 18.11 and later. |
| Azure DevOps | Comment, Approve |
| Bitbucket Cloud | Comment, Approve, Request changes |
| Bitbucket Data Center | Comment, Approve, Request changes, recorded as **Needs work** |
| Gitea and Forgejo | Comment, Approve, Request changes |

On GitHub, the author of a pull request can only comment on it, and a draft pull request takes only comments. GitComet offers **Comment** alone in both cases. It knows who you are from the forge account of the connection, not from its label.

## Without a forge

A branch, worktree or range has no forge to send to. **Finish review** offers all three decisions and **Record decision** keeps the decision on the device with the content you read.
