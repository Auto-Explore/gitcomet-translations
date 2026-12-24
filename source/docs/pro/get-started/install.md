---
title: Install GitComet Pro
navTitle: Install GitComet Pro
description: Download GitComet Pro for Linux, macOS or Windows from your account, install it next to the free edition, and keep it up to date.
section: pro-get-started
sectionTitle: Get started
sectionOrder: 102
order: 2
reviewedVersion: "1.0.0"
---

GitComet Pro is downloaded from your account, not from the public download page.

## Download

1. Sign in at [pro.gitcomet.dev](https://pro.gitcomet.dev/) and open **Downloads**.
2. Choose the build for your computer and select **Download**.
3. Each build lists its SHA-256 checksum. Compare it with the file you downloaded if you want to verify it.

| Platform | Package |
| --- | --- |
| Linux x86-64 and ARM64 | `.deb`, `.rpm` or `.tar.gz` |
| macOS, Apple silicon and Intel | `.dmg`, signed and notarised |
| Windows x86-64 and ARM64 | `.msi`, signed |

GitComet Pro needs Git 2.53 or newer, like the free edition. [Installation](/installation/) explains how to check your Git version and choose the Git executable GitComet uses.

## Install next to the free edition

GitComet Pro installs as its own application, `gitcomet-pro`, and keeps its files in its own `gitcomet-pro` folder on every platform. The first time it starts, it offers to copy the free edition's session, themes and repository list. It copies them and never moves them, so the free edition stays as it was, and uninstalling Pro leaves it untouched.

## Updates

Pro checks for a new version once a day while the device is signed in. Global Settings → **Account** shows the installed version and when it last checked; select **Check now** to look straight away.

When a new version is available, select **Download**. The package is checked against its published SHA-256. See [Updates](/gitcomet-pro/getting-started/#updates) for how each kind of package finishes the update.

## Next step

[Activate on this device](/pro/get-started/activate/).
