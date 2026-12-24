---
title: "Linux"
description: "Linux पर apt, Fedora RPM, AUR, GURU, Nix, Homebrew, AppImage, deb पैकेज या रिलीज़ के tarball से GitComet इंस्टॉल करें और डेस्कटॉप की ज़रूरतें जाँचें।"
section: Installation
sectionTitle: "इंस्टॉलेशन"
sectionOrder: 2
order: 4
origin: ai
---

अपनी distribution और प्रोसेसर के हिसाब से पैकेज चुनें: x86-64 या ARM64। GitComet को Git 2.53 या उससे नया चाहिए, और डेस्कटॉप ऐप को graphical session।

## apt (Debian/Ubuntu)

Debian पर आधारित सिस्टम पर आधिकारिक apt repository इस्तेमाल करें।

```bash
curl -fsSL https://apt.gitcomet.dev/gitcomet-archive-keyring.gpg | sudo tee /usr/share/keyrings/gitcomet-archive-keyring.gpg >/dev/null
curl -fsSL https://apt.gitcomet.dev/gitcomet.sources | sudo tee /etc/apt/sources.list.d/gitcomet.sources >/dev/null
sudo apt update
sudo apt install gitcomet
```

आधिकारिक apt पैकेज में GUI की runtime dependencies पहले से दर्ज हैं। Debian, Ubuntu या WSLg पर tarball या binary ख़ुद डाउनलोड किया है, तो उन्हें अलग से इंस्टॉल करें। GitComet फ़ॉन्ट ढूँढने के लिए Fontconfig, rendering के लिए Vulkan या EGL, और Wayland session में Wayland libraries इस्तेमाल करता है:

```bash
sudo apt install libfontconfig1 libxcb1 libxkbcommon0 libxkbcommon-x11-0 libvulkan1 libegl1 libwayland-client0 libwayland-egl1
```

## RPM (Fedora)

[GitComet की रिलीज़](https://github.com/Auto-Explore/GitComet/releases) से अपने प्रोसेसर का `.rpm` डाउनलोड करें। x86-64 के लिए `x86_64` और ARM64 के लिए `aarch64` चुनें। इसे डाउनलोड वाले फ़ोल्डर से इंस्टॉल करें और उदाहरण के फ़ाइल नाम की जगह अपने पैकेज का नाम लिखें:

```bash
sudo dnf install ./name-of-downloaded-file.rpm
```

यह RPM Fedora 42 और उससे नए संस्करणों पर चलता है और इसे glibc 2.35 या उससे नया चाहिए। RHEL 9 और उस पर आधारित distributions में glibc 2.34 है, इसलिए वहाँ यह पैकेज इंस्टॉल नहीं होगा।

## AUR (Arch Linux)

`gitcomet-bin` पैकेज Arch पर आधारित सिस्टम पर रिलीज़ के binaries इंस्टॉल करता है, x86-64 और ARM64 के लिए।

```bash
git clone https://aur.archlinux.org/gitcomet-bin.git
cd gitcomet-bin && makepkg -si
```

पैकेज का पेज:

- [GitComet का AUR पैकेज](https://aur.archlinux.org/packages/gitcomet-bin)

## GURU (Gentoo Linux)

Gentoo पर GURU इस्तेमाल करें।

```bash
emerge --ask dev-vcs/gitcomet
```

## Homebrew

GitComet का Homebrew cask Linux का AppImage इंस्टॉल करता है और `gitcomet` command देता है:

```bash
brew tap auto-explore/gitcomet
brew install --cask gitcomet
```

अगर आपके सिस्टम पर AppImage नहीं चलते, तो apt, Fedora RPM, AUR पैकेज, `.deb` या रिलीज़ का tarball चुनें।

## Nix और NixOS

GitComet को बिना इंस्टॉल किए चलाएँ:

```bash
nix run nixpkgs#gitcomet
```

या इसे अपनी यूज़र profile में जोड़ें:

```bash
nix profile install nixpkgs#gitcomet
```

NixOS पर GitComet को सिस्टम configuration में जोड़ें:

```nix
environment.systemPackages = with pkgs; [
  gitcomet
];
```

Configuration को `sudo nixos-rebuild switch` से लागू करें। आपके channel में पैकेज है या नहीं, यह [Nixpkgs की पैकेज सूची](https://search.nixos.org/packages?show=gitcomet&query=gitcomet) में देखें।

## AppImage

आप Linux AppImage से GitComet ख़ुद भी इंस्टॉल कर सकते हैं:

1. [GitComet की रिलीज़](https://github.com/Auto-Explore/GitComet/releases) से अपने architecture का `.AppImage` डाउनलोड करें।
2. फ़ाइल को executable बनाएँ।
3. AppImage चलाएँ।

```bash
chmod +x gitcomet-v*-linux-*.AppImage
./gitcomet-v*-linux-*.AppImage
```

ये commands डाउनलोड वाले फ़ोल्डर में चलाएँ, और ध्यान रखें कि pattern से सिर्फ़ वही AppImage मेल खाए जिसे आप खोलना चाहते हैं। AppImage को सीधे खोलने से `gitcomet` आपके `PATH` में नहीं जुड़ता; [difftool और mergetool के सेटअप](/diff-and-merge-tools/) में उसका पूरा path दें।

## Debian पैकेज या रिलीज़ का tarball

GitHub Releases पर `.deb` पैकेज और `.tar.gz` archives भी हैं। अपने architecture की Linux फ़ाइल चुनें। डाउनलोड किए हुए `.deb` को `sudo apt install ./name-of-downloaded-file.deb` से इंस्टॉल करें और फ़ाइल नाम की जगह असली पैकेज का नाम लिखें।

Tarball हो तो archive खोलें और उसके अंदर का `gitcomet` binary चलाएँ। Debian या Ubuntu पर ऊपर बताई गई runtime libraries इंस्टॉल करें।

## Wayland, X11 और WSLg

GitComet पहले Wayland इस्तेमाल करता है और ज़रूरत पड़ने पर X11। WSL में WSLg session इस्तेमाल करें और distribution के अंदर Linux build और runtime libraries इंस्टॉल करें। सिर्फ़ terminal वाला WSL session डेस्कटॉप ऐप के लिए ज़रूरी display नहीं देता।

## जाँच

```bash
git --version
gitcomet --help
```

AppImage या निकाले गए binary के लिए `gitcomet` की जगह उसका असली path लिखें। फिर ऐप खोलें और एक लोकल repository खोलकर graphical environment भी जाँच लें।
