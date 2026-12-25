---
title: Explore
description: Use GitComet Pro's Explore workspace to browse, filter, create, and merge pull requests, work on issues, and start, follow, and re-run workflow runs across a checkout's approved remotes.
section: GitComet Pro
sectionTitle: GitComet Pro
sectionOrder: 8
order: 5
reviewedVersion: "1.1.0"
---

Explore shows what is happening on the forge for the open repository: its pull requests, issues, and workflow runs. Open it with the **Explore** tab beside History and Review.

Explore needs a [forge connection](../forge-connections/) for the repository's forge, and the repository has to be approved on this device. Until then, Explore shows **Repository approval required** with a button to fix it.

The actions you see depend on your desktop build and forge version. For older GitHub Enterprise Server releases and per-forge capabilities, see the [Forge Support Matrix](../forge-support-matrix/).

## Overview

Explore opens on **Overview**, which shows the open pull requests, issues and runs from every approved remote of the checkout. The sidebar lists **Overview**, then **Pull requests**, **Issues** and **Actions**, each with a count. On GitLab these read **Merge requests** and **Pipelines**.

- **Remotes** in the sidebar narrows every list from **All remotes** to one remote.
- **Saved groups** keep a filter you use often, such as **Opened by me** or **Review requested**. A group stays on this device for this repository and account.
- **New** in the header creates a pull request or an issue.

Select a row to preview it in the **Details** panel. Choose **Open**, or press `Enter`, for the full page. Back and Forward move through the lists, searches and pages you have opened, across Explore, Review and History.

### Search and filter a list

**Search**, or `/`, filters the rows a list has loaded. **Search forge** in the command palette moves to the same field. A saved group can carry search text, which the forge searches itself where it supports that.

A list of pull requests has a view menu in its header with **Open**, **Yours**, **Review requested**, **Drafts**, **Merged** and **Closed**. The **Filters** button narrows the loaded rows by **Author**, **Label**, **Milestone**, **Reviews** and **Assignee**, and **Clear filters** removes them. A filter appears only where the forge's list carries that information.

Click a column heading to sort the loaded rows. Drag a column edge to resize it, and double-click the edge to reset it. The **Status** column starts with the checks that passed out of the total; a trailing `+` means more results are still arriving.

## Pull requests

A pull request page has **Overview**, **Commits** and **Checks** tabs. To read the changed files, choose **Review**, which opens the pull request in [Review](../review/).

Available pull request actions depend on your forge, permissions and the state of the pull request.

- comment, and approve or request changes;
- merge it on the forge, which still applies the forge's required checks and branch rules;
- **Mark pull request ready** or **Convert pull request to draft**, **Close pull request** or **Reopen pull request**, and **Edit** its title and description;
- assign labels, edit assignees and request reviews from searchable lists;
- **Check out** the pull request at its current revision; commit or stash local changes first;
- open it in your browser with **Open on GitHub**, or your forge's name.

On GitHub you can request a review from a team. **Load teams** lists the teams when your token can read them; otherwise type `@organization/team` in the reviewer field.

### Create a pull request

**New** → **Create a pull request** opens the form. On GitLab it reads **Create a merge request**.

1. Choose the branches under **From** and **Into**. The changed files appear under the form, and selecting one shows its diff in **Details**.
2. If the branch or its newest commits are not on the forge yet, choose **Push branch** or **Push commits** in the form.
3. Enter the title and description. The description has **Write** and **Preview** tabs, formatting buttons and the repository's **Templates**.
4. Choose **Open draft pull request** or **Open pull request**. The menu beside the button switches between **Draft** and **Ready for review**. Draft is the default where the forge supports drafts.

With AI on, one request drafts the title and the description. It fills only the fields that are empty. An unfinished pull request stays under **Draft** in the sidebar until you open or discard it.

### After a merge

After you merge, the dialog stays open until the forge confirms the merge. If the merge is queued, **Check again** reads the result without merging a second time.

**Clean up leftovers?** then lists what the pull request left behind, each with a checkbox:

- the local branch, with an option to switch to the base branch first when that branch is checked out;
- the remote branch;
- a linked worktree. Removing a worktree deletes its folder, including ignored files.

Choose **Delete leftovers**, or **Done** to keep everything. A notification says how many leftovers were deleted, or which could not be.

On GitHub, a merged pull request also offers **Delete branch**. It deletes the pull request's branch on the forge after a confirmation, and your local branch stays. The token needs **Contents: Read and write**.

## Issues

On GitHub, GitLab, Gitea and Forgejo, the **Issues** section lists the repository's issues. Open one to read and add comments, edit it, change its labels and assignees, or close and reopen it. **Create issue** opens a new one.

## Actions

**Actions** lists the runs and, under **Workflows**, the workflows available for your forge. Its view menu offers **All runs**, **In progress**, **Failed**, **Passed** and **Workflows**. Open a run to see the jobs, logs or artifacts your connection supports. While a run is still going, Explore follows it and refreshes it until it finishes.

A finished job opens at its first failed or cancelled step, and the other steps load when you select them. **Full log** shows the whole job. On GitHub Enterprise Server before 3.23, Explore loads the whole job log instead.

Depending on the forge, you can **Re-run** a run, **Re-run failed jobs**, **Re-run job**, **Cancel run**, and **Approve workflow** for a run that waits for approval.

### Start a workflow run

1. In **Workflows**, select a workflow and choose **Run workflow**.
2. Choose the branch or tag to run on and fill in the workflow's inputs. The form reads the inputs from the workflow file on the forge at that ref, because that is the file the forge will run.
3. Confirm. GitComet Pro asks before every run, because a run cannot be undone, and never retries one on its own.

Where GitComet can identify the new run, Explore selects it and follows it. The run form is available on GitHub, GitLab, Gitea from 1.25, Forgejo from 15, Bitbucket Cloud, and Azure DevOps for YAML pipelines. With Bitbucket Data Center, use the external CI service to start a build.

Configuration that a workflow file includes or imports from elsewhere is not read, and the form says so.

## What Explore can do depends on your token

Explore can never do more than your forge account and its credential allow. If an action fails or is missing, check the permissions listed for your forge in [Forge Connections](../forge-connections/#forge-setup).
