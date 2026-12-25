---
title: GitComet Pro
navTitle: Overview
description: What GitComet Pro adds to GitComet, what it needs, and where to start. Review and approve pull requests on six forges from the desktop.
section: pro-overview
sectionTitle: Overview
sectionOrder: 101
order: 1
reviewedVersion: "1.1.0"
---

GitComet Pro is the paid edition of GitComet. It is the same desktop Git client with pull request review, forge workspaces and optional AI added on top. Everything in the [open-source documentation](/) applies to Pro as well; these pages cover only what Pro adds.

## What Pro adds

- **Review** reads a pull request, a local branch, the working tree or a linked worktree on one screen, from your local Git. You mark files as reviewed, comment on lines, and finish with a verdict that is posted to the forge. See [The review inbox](/pro/review/).
- **Explore** lists the pull requests, issues and CI runs of every approved remote, with merging, auto-merge, merge queues and re-runs where the forge supports them. See [Checks and merging](/pro/review/checks-and-merging/).
- **Forge connections** to GitHub, GitLab, Azure DevOps, Bitbucket, Gitea and Forgejo, hosted or self-hosted. Several accounts can be connected at once. See [Connect a forge](/pro/forge-connections/).
- **Coding agents** you already run, such as Claude Code, Codex, OpenCode and Copilot CLI, appear as sessions next to your history.
- **Optional AI** with your own provider: commit message drafts, explanations in Review, AI review reports on pull requests and help with merge conflicts. AI is off until you turn it on. See [What is sent and turning AI off](/pro/ai/).

## What Pro needs

- A GitComet Pro account and licence. The account is used for sign-in, licensing and updates only; see [Activate on this device](/pro/get-started/activate/).
- The same Git 2.53 or newer as the free edition.
- For forge features, an account on the forge. Credentials stay in your operating system's keychain on the device.

Your repositories, pull requests, comments and forge tokens never pass through GitComet's servers. The desktop talks to your forge directly.

## Start here

1. [Install GitComet Pro](/pro/get-started/install/)
2. [Activate on this device](/pro/get-started/activate/)
3. [Connect a forge](/pro/forge-connections/) and [approve repositories](/pro/forge-connections/approve-repositories/)
4. [Review a pull request](/pro/review/review-a-pull-request/)

Release notes for each version are in the [GitComet Pro changelog](https://gitcomet.dev/pro/changelog/).

The [GitComet Pro reference](/gitcomet-pro/) covers projects and profiles, single sign-on, privacy and support, and the [forge support matrix](/gitcomet-pro/forge-support-matrix/).
