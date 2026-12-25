---
title: Review a pull request
navTitle: Review a pull request
description: Read a pull request's changed files in GitComet Pro, mark them reviewed, and use the Context, Evidence, Discussion and Activity tabs.
section: pro-review
sectionTitle: Review
sectionOrder: 104
order: 2
reviewedVersion: "1.1.0"
---

Select a pull request in the [review inbox](/pro/review/) and choose **Start review**. You can also open one from its page in Explore with the **Review** button.

GitComet reads the pull request from your local Git. If the repository already has the pull request's head commit, it opens straight away; otherwise GitComet fetches that one commit first. The forge supplies the pull request's details, viewed files and discussion, never the file content.

## The layout

- The heading shows the title, its state such as **Draft**, **Merged** or **Closed**, a **Conflicts** mark where it applies, the primary actions, and what is being compared. **Finish review** is in the heading, and so is the **Report** tab for an [AI review report](/gitcomet-pro/ai-features/#ai-review-reports).
- The sidebar's **Changed files** tab lists the files, with each file's review mark and comment count. Group and sort the list from its header.
- The diff shows the selected file, inline or side by side, like the diff anywhere else in GitComet. Turn on **Scroll through all files** in the diff toolbar to read every file in one scrolling view.
- The details tabs hold **Context** (the description and code owners), **Evidence** (checks and annotations), **Discussion** (threads and drafts) and **Activity** (who did what, and when). **Impact** and **Hotspots** are there too.

**Open locally** opens the worktree that has the pull request's branch checked out, so you can build and run it. When no worktree has the branch, the button reads **Open as worktree** and adds one.

## Mark files reviewed

Select **Mark reviewed** in the diff's bottom bar, or press `R`. With one file at a time, the next file opens. When you scroll through all files, each file's header has a checkbox, and marking leaves you where you are.

With **Auto-mark** on in the diff's bottom bar, a file is marked reviewed once you have visited every change in it.

The mark records the content you read, not just the file name. If the same content appears after a rebase or on another branch, it stays reviewed.

If the file changes after you marked it, its mark becomes **Changed since review**. Read the change and select **Mark reviewed again**.

On GitHub, marks are synchronised with the pull request's **Viewed** checkboxes in the background, so they match what you see on github.com. Other forges keep the marks on the device.

## Keyboard shortcuts

These work while Review has focus and no text field does. Press `?` in Review to see them.

| Key | Action |
| --- | --- |
| `J` | Next file |
| `K` | Previous file |
| `R` | Mark the file reviewed, or not |
| `U` | Mark the file unreviewed |
| `C` | Comment on the selected lines |
| `E` | Show the checks |
| `Esc` | Back to the inbox |

## Newer revisions

If the author pushes while you are reading, a banner says that a newer revision is waiting, and GitComet keeps showing the one you opened. Your marks, drafts and verdict apply to the revision you are reading. Choose **Advance** to move to the newer revision; marks on unchanged files carry over. **Later** keeps the banner as a **Newer revision waiting** mark.

## Next

[Comments, drafts and threads](/pro/review/comments/).
