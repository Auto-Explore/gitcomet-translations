---
title: "इंस्टॉलेशन"
description: "अपने प्लेटफ़ॉर्म पर समर्थित तरीक़े से macOS, Windows या Linux पर GitComet इंस्टॉल करें।"
section: Installation
sectionTitle: "इंस्टॉलेशन"
sectionOrder: 2
order: 1
origin: ai
---

GitComet को package manager से इंस्टॉल करें या अपने ऑपरेटिंग सिस्टम और प्रोसेसर की रिलीज़ डाउनलोड करें। डेस्कटॉप builds Linux, macOS और Windows पर x86-64 और ARM64 के लिए उपलब्ध हैं।

## ज़रूरतें

- आपके सिस्टम पर `git` 2.53 या उससे नया संस्करण इंस्टॉल होना ज़रूरी है।
- डेस्कटॉप ऐप को graphical session चाहिए। Linux पर Wayland, X11 और WSLg समर्थित हैं।

Terminal में अपना Git संस्करण जाँचें:

```bash
git --version
```

Global Settings → **Executables** में GitComet को मिला संस्करण और executable दिखता है। **System PATH** चुनें, या **Custom executable** चुनकर अपनी पसंद का Git executable दें। जब डेस्कटॉप ऐप और terminal को अलग-अलग Git मिलते हैं, तब यह काम आता है।

Git का संस्करण पुराना होने पर GitComet अपडेट की सूचना दिखाता है और वे सुविधाएँ बंद कर देता है जिन्हें नया Git चाहिए, जैसे repository का रखरखाव। बड़ी फ़ाइलों के commands इस्तेमाल करते हैं तो `git-lfs` या `git-annex` अलग से इंस्टॉल करें; **Executables** यह भी दिखाता है कि ये टूल उपलब्ध हैं या नहीं। macOS पर Finder या Dock से शुरू किया गया GitComet इन टूल को Homebrew और MacPorts के फ़ोल्डरों में भी ढूँढता है; [macOS की समस्याएँ](/installation/macos/#macos-troubleshooting) देखें।

## समर्थित प्लेटफ़ॉर्म

| प्लेटफ़ॉर्म | इंस्टॉल करने के तरीक़े |
| --- | --- |
| [macOS](/installation/macos/) | Homebrew या disk image; macOS 13 Ventura या उससे नया। |
| [Windows](/installation/windows/) | Microsoft Store, signed MSI installer या portable ZIP। |
| [Linux](/installation/linux/) | apt, Fedora RPM, AUR, GURU, Nix, Homebrew, AppImage, `.deb` या रिलीज़ का tarball। |

## GitHub Releases

आप GitHub Releases से सबसे नए तैयार binaries और installers भी डाउनलोड कर सकते हैं:

- [GitComet की रिलीज़](https://github.com/Auto-Explore/GitComet/releases)

## Source से build करना

जब आपको सबसे नया development संस्करण चाहिए, लोकल build चाहिए, या ऊपर के पैकेज आपके प्लेटफ़ॉर्म के लिए नहीं हैं, तब हर जगह source से build करने का रास्ता खुला है।

[Rust](https://rust-lang.org/) का वह संस्करण इंस्टॉल करें जो आपकी लोकल कॉपी का `Cargo.toml` माँगता है, और साथ में अपने प्लेटफ़ॉर्म के native build टूल:

- **Linux:** Clang, mold 3.0.0, C/C++ toolchain, `pkg-config`, और XCB व XKB की development libraries। Debian/Ubuntu पर `build-essential clang pkg-config libxcb1-dev libxkbcommon-dev libxkbcommon-x11-dev` इंस्टॉल करें। Build से पहले तय संस्करण का mold linker इंस्टॉल करने के लिए [contributor setup](https://github.com/Auto-Explore/GitComet/blob/main/CONTRIBUTING.md#getting-started) देखें।
- **macOS:** Xcode और Metal के development टूल, जो UI renderer को चाहिए।
- **Windows:** **Desktop development with C++** के साथ Visual Studio 2022 या Build Tools, MSVC, और Windows 10/11 SDK। सिर्फ़ runtime redistributable से ऐप compile नहीं होगा।

```bash
git clone https://github.com/Auto-Explore/GitComet.git
cd GitComet
cargo build --release -p gitcomet --features ui-gpui,gix
cargo run --release -p gitcomet --features ui-gpui,gix -- /path/to/repo
```

डेस्कटॉप build को ऊपर दिखाए गए UI और Git backend, दोनों features चाहिए। मौजूदा contributor setup के लिए [CONTRIBUTING.md](https://github.com/Auto-Explore/GitComet/blob/main/CONTRIBUTING.md) देखें।

## इंस्टॉल की गई फ़ाइलों की जगह

### GitComet की settings directory का डिफ़ॉल्ट path

GitComet अपना session, settings और थीम हर यूज़र की अलग application data directory में रखता है, जो पहली बार खोलने पर बनती है।

| प्लेटफ़ॉर्म | Path |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet` (न होने पर `~/.local/share/gitcomet`) |
| macOS | `~/Library/Application Support/gitcomet` |
| Windows | `%LOCALAPPDATA%\gitcomet` (न होने पर `%APPDATA%\gitcomet`) |

अपनी थीम इस directory के `themes` फ़ोल्डर से पढ़ी जाती हैं; [अपनी थीम](/themes/custom-themes/) देखें।

Crash logs अलग जगह रखे जाते हैं; [Crash reports](/troubleshooting/crash-reports/) देखें।
