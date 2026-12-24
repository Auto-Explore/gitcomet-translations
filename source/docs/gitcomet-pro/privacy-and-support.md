---
title: Privacy and Support
navTitle: Privacy and support
description: What GitComet Pro keeps on your computer and what it sends, how to contact support from the app, and how crash reports work in GitComet Pro.
section: GitComet Pro
sectionTitle: GitComet Pro
sectionOrder: 8
order: 9
---

## What stays on your computer

- **Your repositories.** GitComet Pro works with your Git repositories locally. You choose any files you want to share with support.
- **Forge credentials.** Tokens and sign-ins for your forges are stored in your operating system's keychain. GitComet Pro talks to each forge directly from your computer, and the credentials never reach GitComet Pro's servers. See [Forge Connections](../forge-connections/#connections-stay-on-your-device).
- **AI provider keys** are stored in the keychain too, and AI requests go straight to the provider you chose. AI is off by default. See [AI Features](../ai-features/#privacy).
- **Settings and reviews** are stored in GitComet Pro's own `gitcomet-pro` folders, separate from the free edition's.

GitComet Pro contacts its own servers to connect a computer to your account, to renew your licence, and to check for updates.

## Contact support

Choose **Contact Support** in the bottom bar to report broken functionality, share an improvement idea, or tell us about a crash.

1. Choose a report type and describe what happened.
2. Leave **Send anonymously** checked to omit a reply address. If you want support to reply, uncheck it and enter your email address. Checking it again clears the address.
3. Check the contents of any files you want to share, then choose **Add files** or **Paste screenshot**. You can attach up to five files of any type, totalling 10 MiB before compression. Remove individual files before sending.
4. Choose **Review report**. Check the text, filenames, sizes and any image thumbnails. An anonymous report can still identify you through details you choose to share.
5. Choose **Send report**. If sending fails, you can retry with the same reviewed files.

The form includes the GitComet Pro version, build and platform. It does not look up an account email or include raw logs. Files arrive with their original names and contents. The app can compress them losslessly for transfer.

You can minimize an unfinished report and continue it later from **Contact Support**. You can also email [gitcomet@gitcomet.dev](mailto:gitcomet@gitcomet.dev).

## Crash reports

When GitComet Pro stops unexpectedly, it says so on the next start and offers to send a crash report through the same form. Unlike the free edition, it does not open a GitHub issue.

The startup warning means the last session left an unfinished record. A display connection failure can identify the X11 or Wayland event loop involved. If the only evidence is the session record, the app says the cause is unknown. The record alone cannot tell whether sleep, a system shutdown or another event ended the process.

**Include crash diagnostics** shares the observed exit reason when available and numeric stack locations when the same session captured a panic. An externally terminated process can leave no stack. You can turn diagnostics off and still send your description. A successful report or an explicit dismissal clears the warning for the session you reviewed.

Crash logs are kept locally in the same places as the free edition's, under `gitcomet-pro` instead of `gitcomet`. For example, on Linux they are in `~/.local/state/gitcomet-pro/crashes/`. See [Crash Reports](/troubleshooting/crash-reports/) for the other platforms.
