---
title: Activate on this device
navTitle: Activate on this device
description: Sign in to GitComet Pro with a code, see which devices are connected, and what happens when you work offline.
section: pro-get-started
sectionTitle: Get started
sectionOrder: 102
order: 3
reviewedVersion: "1.0.0"
---

GitComet Pro needs a valid licence on each device. You activate a device by signing in to your GitComet Pro account from the app.

## Connect this machine

1. Open Global Settings → **Account** and select **Connect this machine**. Your browser opens.
2. The app shows a short code and the address to enter it at.
3. In the browser, sign in to your account if asked. On **Connect a device**, enter the code shown in GitComet Pro.
4. The page shows **Device connected**. Return to the app; it checks your licence and unlocks.

Until a licence is checked, Pro shows its licence screen. Open repositories and unfinished work stay in place behind it.

## Devices

Your account's **Devices** page at [pro.gitcomet.dev](https://pro.gitcomet.dev/) lists every machine where GitComet Pro is signed in to your account. Select **Revoke** next to a machine you no longer use, or have lost; it can no longer check its licence. On the device itself, Global Settings → **Account** → **Sign out** signs it out.

## Working offline

Each licence check gives the device a signed licence that keeps working offline for a while. When it runs out, Pro shows **Your licence needs a check**: connect to the internet and select **Check licence** to continue.

Working offline affects only the licence check. Git and your forge connections use their own network access and do not go through GitComet's servers.
