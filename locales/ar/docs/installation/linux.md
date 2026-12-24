---
title: "Linux"
description: "تثبيت GitComet على Linux عبر apt أو Fedora RPM أو AUR أو GURU أو Nix أو Homebrew أو AppImage أو حزم deb أو أرشيفات الإصدارات، والتحقق من متطلبات بيئة سطح المكتب."
section: Installation
sectionTitle: "التثبيت"
sectionOrder: 2
order: 4
origin: ai
---

ينبغي اختيار حزمة تناسب التوزيعة والمعالج: x86-64 أو ARM64. يتطلب GitComet إصدار Git 2.53 أو أحدث، ويتطلب تطبيق سطح المكتب جلسة رسومية.

## apt (Debian/Ubuntu)

على الأنظمة المبنية على Debian، يُستخدم مستودع apt الرسمي.

```bash
curl -fsSL https://apt.gitcomet.dev/gitcomet-archive-keyring.gpg | sudo tee /usr/share/keyrings/gitcomet-archive-keyring.gpg >/dev/null
curl -fsSL https://apt.gitcomet.dev/gitcomet.sources | sudo tee /etc/apt/sources.list.d/gitcomet.sources >/dev/null
sudo apt update
sudo apt install gitcomet
```

تعلن حزمة apt الرسمية اعتماديات تشغيل الواجهة الرسومية. عند تنزيل أرشيف أو ملف تنفيذي يدويًا على Debian أو Ubuntu أو WSLg، يجب تثبيتها على حدة. يستخدم GitComet مكتبة Fontconfig للعثور على الخطوط، وVulkan أو EGL للرسم، ومكتبات Wayland في جلسات Wayland:

```bash
sudo apt install libfontconfig1 libxcb1 libxkbcommon0 libxkbcommon-x11-0 libvulkan1 libegl1 libwayland-client0 libwayland-egl1
```

## RPM (Fedora)

يُنزَّل ملف `.rpm` المناسب للمعالج من [إصدارات GitComet](https://github.com/Auto-Explore/GitComet/releases). يُختار `x86_64` لأنظمة x86-64 أو `aarch64` لأنظمة ARM64. ثم يُثبَّت من مجلد التنزيل مع استبدال اسم الملف في المثال باسم الحزمة المنزَّلة:

```bash
sudo dnf install ./name-of-downloaded-file.rpm
```

تدعم حزمة RPM الإصدار Fedora 42 وما بعده وتتطلب glibc 2.35 أو أحدث. يستخدم RHEL 9 والتوزيعات المبنية عليه glibc 2.34، ولذلك لا يمكن تثبيت هذه الحزمة عليها.

## AUR (Arch Linux)

تثبّت حزمة `gitcomet-bin` الملفات التنفيذية للإصدار على الأنظمة المبنية على Arch، لمعالجات x86-64 وARM64.

```bash
git clone https://aur.archlinux.org/gitcomet-bin.git
cd gitcomet-bin && makepkg -si
```

صفحة الحزمة:

- [حزمة GitComet في AUR](https://aur.archlinux.org/packages/gitcomet-bin)

## GURU (Gentoo Linux)

على أنظمة Gentoo يُستخدم GURU.

```bash
emerge --ask dev-vcs/gitcomet
```

## Homebrew

يثبّت GitComet cask في Homebrew ملف AppImage الخاص بنظام Linux ويوفّر الأمر `gitcomet`:

```bash
brew tap auto-explore/gitcomet
brew install --cask gitcomet
```

إذا كانت ملفات AppImage لا تعمل على النظام، فيمكن اختيار apt أو Fedora RPM أو حزمة AUR أو `.deb` أو أرشيف الإصدار.

## Nix وNixOS

تشغيل GitComet دون تثبيته:

```bash
nix run nixpkgs#gitcomet
```

أو إضافته إلى ملف تعريف المستخدم:

```bash
nix profile install nixpkgs#gitcomet
```

على NixOS، تُضاف حزمة GitComet إلى إعدادات النظام:

```nix
environment.systemPackages = with pkgs; [
  gitcomet
];
```

تُطبَّق الإعدادات عبر `sudo nixos-rebuild switch`. لمعرفة توفر الحزمة في القناة المستخدمة: [قائمة حزم Nixpkgs](https://search.nixos.org/packages?show=gitcomet&query=gitcomet).

## AppImage

يمكن أيضًا تثبيت GitComet يدويًا باستخدام AppImage لنظام Linux:

1. تنزيل ملف `.AppImage` المناسب للمعمارية من [إصدارات GitComet](https://github.com/Auto-Explore/GitComet/releases).
2. جعل الملف قابلًا للتنفيذ.
3. تشغيل AppImage.

```bash
chmod +x gitcomet-v*-linux-*.AppImage
./gitcomet-v*-linux-*.AppImage
```

تُنفَّذ هذه الأوامر في مجلد التنزيل بحيث لا يطابق النمط سوى ملف AppImage المطلوب تشغيله. فتح AppImage مباشرة لا يضيف `gitcomet` إلى `PATH`؛ لذلك يُستخدم مساره الكامل عند [إعداد difftool وmergetool](/diff-and-merge-tools/).

## حزمة Debian أو أرشيف الإصدار

يوفّر GitHub Releases أيضًا حزم `.deb` وأرشيفات `.tar.gz`. ينبغي اختيار ملف Linux المناسب للمعمارية. تُثبَّت حزمة `.deb` المنزَّلة عبر `sudo apt install ./name-of-downloaded-file.deb` مع استبدال اسم الملف باسم الحزمة الفعلي.

أما الأرشيف فيُفك ضغطه ثم يُشغَّل الملف التنفيذي `gitcomet` الموجود داخله. على Debian أو Ubuntu، يجب تثبيت مكتبات التشغيل المذكورة أعلاه.

## Wayland وX11 وWSLg

يفضّل GitComet استخدام Wayland ويلجأ إلى X11 عند الحاجة. ضمن WSL، ينبغي استخدام جلسة WSLg وتثبيت إصدار Linux ومكتبات التشغيل داخل التوزيعة. جلسة WSL ذات الطرفية فقط لا توفّر الشاشة التي يحتاجها تطبيق سطح المكتب.

## التحقق

```bash
git --version
gitcomet --help
```

مع AppImage أو ملف تنفيذي مفكوك الضغط، يُستخدم المسار الفعلي بدلًا من `gitcomet`. ثم يُشغَّل التطبيق ويُفتح مستودع محلي للتحقق من البيئة الرسومية أيضًا.
