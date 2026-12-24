---
title: Approve repositories
navTitle: Approve repositories
description: Choose which repositories GitComet Pro's forge features may use on this device, and what an approval does and does not restrict.
section: pro-forge-connections
sectionTitle: Forge connections
sectionOrder: 103
order: 2
reviewedVersion: "1.0.0"
---

A forge connection can usually see many repositories. GitComet Pro uses only the ones you approve on this device. No repository starts approved, and reconnecting a connection clears its approvals.

## Approve a repository

1. Open Global Settings → **Forge connections** and select the connection.
2. Under **Repository access**, GitComet lists the repositories the forge offers. Use **Filter repositories** or **Load more repositories** to find one.
3. Select the repository to approve it. It shows **Approved**.

If the list does not include the repository, select **Verify repository URL** and paste its address. Verifying checks that the connection can reach it; it does not approve it. Select it afterwards to approve it.

**Refresh repositories** reloads the list, for example after you change which repositories the GitHub App can access. It keeps your approvals.

To remove an approval, select an approved repository and confirm **Remove approval for this repository?**.

## When a repository is not approved

In the connection's repository list, an unapproved repository shows **Not approved on this device**. Explore's Pull requests, Issues and Actions explain the same thing for a checkout that matches it, with a shortcut to the connection's settings, and Review lists no pull requests for it. Nothing is requested from the forge for that repository until you approve it.

When a checkout's remotes match approved repositories on more than one account, GitComet asks you to choose one from the repository menu or **Choose repository**.

## What an approval covers

Approvals limit what GitComet Pro's forge features do: listing pull requests, reading reviews and checks, posting comments and verdicts, and merging. They do not change:

- the permissions of the token or app at the forge,
- the credentials Git uses for fetch, pull and push,
- what coding agents you run yourself can reach.

For extra protection, restrict access at the forge as well: install the GitHub App on selected repositories only, or use fine-grained or project-scoped tokens.
