---
title: Checks and merging
navTitle: Checks and merging
description: Read a pull request's checks and annotations in Review, then merge, update, use auto-merge or a merge queue from Explore in GitComet Pro.
section: pro-review
sectionTitle: Review
sectionOrder: 104
order: 5
reviewedVersion: "1.1.0"
---

Review shows whether a pull request's checks passed. Merging happens in Explore, where the pull request's actions are.

## Checks in Review

Open the **Evidence** tab, or press `E`. **Checks** lists each check as **Passed**, **Failed**, **Running** or **Waiting**. **Annotations** groups the checks' annotations by file and line; choose a check to see its own.

Checks belong to a revision. If you are reading an older revision, Evidence says that the checks are for the newer one on the forge. Branches and worktrees without a pull request have no checks.

## Merge from Explore

Open Explore from the action bar, select **Pull requests** and open the pull request. After you finish a review, **Open pull request page** in Review's **Discussion** tab takes you there too. The actions offered depend on the forge, the repository's settings and your permissions; an action you cannot use explains why in its tooltip.

For version-specific support, see the [forge support matrix](/gitcomet-pro/forge-support-matrix/).

| Forge | Merge methods | Also |
| --- | --- | --- |
| GitHub | Merge, squash, rebase | Auto-merge, merge queue on github.com, update with merge or rebase |
| GitLab | Merge, squash | Auto-merge, merge trains on GitLab 17.11 and later, update with rebase |
| Azure DevOps | Merge, squash, rebase | Auto-complete |
| Bitbucket Cloud | Merge, squash | |
| Bitbucket Data Center | Merge, squash, rebase | |
| Gitea and Forgejo | Merge, squash, rebase | Update with merge or rebase |

**Join merge queue** and **Leave merge queue** appear when the GitHub repository uses a merge queue. **Enable auto-merge** (on Azure DevOps, **Enable auto-complete**) merges the pull request when its requirements are met.

## Clean up after a merge

After a merge, **Clean up leftovers?** lists the local branch, the remote branch and the linked worktree that the pull request left behind. Choose which to delete. See [After a merge](/gitcomet-pro/explore/#after-a-merge).

## Actions and runs

Explore → **Actions** lists the repository's CI runs. Where the forge supports it you can read job logs, **Re-run**, **Re-run failed jobs** and **Cancel run**. A finished job opens at its first failed step; the other steps load when you select them.

## Conflicts

A pull request with conflicts shows **Conflicts** in Review's heading. **Resolve merge** chooses or adds a local worktree with the pull request's branch and merges the base into it, so you can resolve the conflicts there with GitComet's merge tool. Nothing is pushed until you push. [Diff and Merge Tools](/diff-and-merge-tools/) covers the merge tool, and [What is sent and turning AI off](/pro/ai/) covers **Resolve using AI**.
