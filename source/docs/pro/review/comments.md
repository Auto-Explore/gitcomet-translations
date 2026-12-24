---
title: Comments, drafts and threads
navTitle: Comments, drafts and threads
description: Comment on lines in GitComet Pro, post at once or save a draft for your review, reply to and resolve threads, and continue a pending review.
section: pro-review
sectionTitle: Review
sectionOrder: 104
order: 3
reviewedVersion: "1.1.0"
---

Comments in Review are the forge's own comments. They appear in the diff after the line they are on, and in the **Discussion** tab.

## Comment on lines

1. Select the lines in the diff, or right-click a line, and choose **Comment**. Pressing `C` comments on the selected lines.
2. Write the comment.
3. Choose how to send it:
   - **Comment** posts it to the pull request now.
   - **Save as draft** keeps it until you [finish the review](/pro/review/verdicts/). Drafts are posted together with your verdict.

If posting fails, the composer stays open with your text and says why. When the repository has no forge connection, or the repository is not approved, the comment is kept on the device as a note.

The diff's gutter shows the initials of the people who commented on a line, and the **Changed files** list shows each file's comment count. **Hide comment** hides a comment card in the diff; the gutter marker brings it back.

## Threads

Each comment is a thread. A thread shows its writer, an **Author** badge when the pull request's author wrote it, the time, reactions and replies.

- **Write a reply** answers in the thread.
- **Resolve** resolves it, and **Reopen** reopens it, on forges that support resolving.
- **Edit** and **Delete** change your own comments where the forge allows it.
- A comment whose lines have since changed is marked **Outdated**.

## Pending reviews

On GitHub, Gitea, Forgejo and Bitbucket Data Center, a review you started on the forge's website and did not submit is your pending review. GitComet picks it up: drafts you save join it, and **Finish review** submits it with its comments. While a pending review is open, the forge takes no other review beside it, so **Comment** waits and says so; **Save as draft** still works.

On GitLab, drafts are GitLab draft notes, which you can also see on gitlab.com until they are published.

## Forge extras

Some forges add their own sections to the details tabs:

- **Suggestions** on GitLab lists suggested changes. Applying one commits it to the source branch after you confirm.
- **Tasks and blockers** on Bitbucket lists the pull request's tasks.
- **Merge train** on GitLab 17.11 and later shows the pull request's place in the train.

## Next

[Approve or request changes](/pro/review/verdicts/).
