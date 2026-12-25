---
title: Windows
description: Install GitComet on Windows from the Microsoft Store, a signed MSI installer, or a portable ZIP for x86-64 or ARM64. Check Git requirements and verify setup.
section: Installation
sectionTitle: Installation
sectionOrder: 2
order: 3
---

Choose an x86-64 or ARM64 build for your PC. Install Git 2.53 or newer as well; GitComet uses a local Git executable for repository operations.

## Microsoft Store

{% include "store-badge.njk" %}

## MSI installer

The signed MSI installer is the standard way to install GitComet on Windows:

1. Download the `.msi` installer for your processor from [GitComet releases](https://github.com/Auto-Explore/GitComet/releases).
2. Run the installer.
3. Follow the installation steps in the setup wizard.
4. Launch GitComet from the Start menu or your desktop shortcut.

## Portable ZIP

You can also use the portable `.zip` version if you do not want to run an installer:

1. Download the portable `.zip` file from [GitComet releases](https://github.com/Auto-Explore/GitComet/releases).
2. Extract the archive to a folder of your choice.
3. Open the extracted folder.
4. Launch GitComet from the executable inside that folder.

## Graphics renderer

GitComet's **Automatic** renderer setting tries DirectX 12 when supported. If detection or initialization fails, it starts with DirectX 11 and saves that compatibility preference for future launches. If DirectX 12 fails while GitComet is running, the window switches to DirectX 11 without a restart, and GitComet saves the same preference.

After updating a graphics driver, open Global Settings → **General** → **Graphics** → **Graphics renderer** and choose **Automatic** to try DirectX 12 again. Renderer changes require a restart; the app offers **Restart now** or **Later**. Driver or app updates alone do not reset a saved DirectX 11 preference.

## Verify

After installation, confirm that GitComet launches correctly and can open a local repository.

Open Global Settings with `Ctrl+,`, then select **Executables** to check the detected Git version and path. Use **Custom executable** if your Git installation is not found through **System PATH**.

For command-line diff and merge integration, run `gitcomet.exe setup` from the installed or extracted application directory, or use the full path to the executable. See [Diff and Merge Tools](/diff-and-merge-tools/).
