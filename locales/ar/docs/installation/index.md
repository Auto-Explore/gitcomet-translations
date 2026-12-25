---
title: "التثبيت"
description: "تثبيت GitComet على macOS أو Windows أو Linux عبر قناة التوزيع المدعومة للمنصة."
section: Installation
sectionTitle: "التثبيت"
sectionOrder: 2
order: 1
origin: ai
---

يمكن تثبيت GitComet عبر مدير حزم أو تنزيل إصدار يناسب نظام التشغيل والمعالج. تتوفر إصدارات سطح المكتب لمعالجات x86-64 وARM64 على Linux وmacOS وWindows.

## المتطلبات

- يجب أن يكون `git` 2.53 أو أحدث مثبّتًا على النظام.
- يحتاج تطبيق سطح المكتب إلى جلسة رسومية. على Linux تُدعم Wayland وX11 وWSLg.

التحقق من إصدار Git في الطرفية:

```bash
git --version
```

يعرض Global Settings ← **Executables** الإصدار والملف التنفيذي اللذين اكتشفهما GitComet. يمكن اختيار **System PATH**، أو اختيار **Custom executable** وتحديد ملف Git التنفيذي المفضّل. يفيد ذلك عندما يعثر تطبيق سطح المكتب والطرفية على تثبيتين مختلفين من Git.

مع إصدار أقدم من Git، يعرض GitComet إشعارًا بالتحديث ويعطّل الميزات التي تتطلب Git أحدث، ومنها صيانة المستودع. عند استخدام أوامر الملفات الكبيرة، ينبغي تثبيت `git-lfs` أو `git-annex` على حدة؛ ويبيّن **Executables** أيضًا ما إذا كانت هذه الأدوات متاحة. على macOS، يبحث GitComet المشغَّل من Finder أو Dock عن هذه الأدوات في مجلدات Homebrew وMacPorts أيضًا؛ التفاصيل في [حل المشكلات على macOS](/installation/macos/#macos-troubleshooting).

## المنصات المدعومة

| المنصة | خيارات التثبيت |
| --- | --- |
| [macOS](/installation/macos/) | Homebrew أو صورة قرص؛ macOS 13 Ventura أو أحدث. |
| [Windows](/installation/windows/) | Microsoft Store أو مثبّت MSI موقّع أو ملف ZIP محمول. |
| [Linux](/installation/linux/) | apt أو Fedora RPM أو AUR أو GURU أو Nix أو Homebrew أو AppImage أو `.deb` أو أرشيف الإصدار. |

## GitHub Releases

يمكن أيضًا تنزيل أحدث الملفات التنفيذية الجاهزة والمثبّتات من GitHub Releases:

- [إصدارات GitComet](https://github.com/Auto-Explore/GitComet/releases)

## البناء من المصدر

البناء من المصدر طريقة تصلح لكل المنصات عند الرغبة في أحدث إصدار تطويري، أو الحاجة إلى بناء محلي، أو إذا كانت المنصة غير مشمولة بطرق الحزم أعلاه.

يلزم تثبيت [Rust](https://rust-lang.org/) بالإصدار الذي يطلبه ملف `Cargo.toml` في النسخة المحلية، إضافة إلى أدوات البناء الأصلية للمنصة:

- **Linux:** Clang وmold 3.0.0 وسلسلة أدوات C/C++ و`pkg-config` ومكتبات تطوير XCB وXKB. على Debian/Ubuntu، تُثبَّت `build-essential clang pkg-config libxcb1-dev libxkbcommon-dev libxkbcommon-x11-dev`. وقبل البناء، يوضح [إعداد المساهمين](https://github.com/Auto-Explore/GitComet/blob/main/CONTRIBUTING.md#getting-started) كيفية تثبيت الإصدار المحدد من رابط mold.
- **macOS:** Xcode وأدوات تطوير Metal التي يحتاجها محرك رسم الواجهة.
- **Windows:** Visual Studio 2022 أو Build Tools مع **Desktop development with C++** وMSVC وWindows 10/11 SDK. حزمة التشغيل القابلة لإعادة التوزيع وحدها لا تكفي لبناء التطبيق.

```bash
git clone https://github.com/Auto-Explore/GitComet.git
cd GitComet
cargo build --release -p gitcomet --features ui-gpui,gix
cargo run --release -p gitcomet --features ui-gpui,gix -- /path/to/repo
```

يحتاج بناء تطبيق سطح المكتب إلى ميزتي الواجهة ومحرك Git الموضحتين أعلاه معًا. إعداد المساهمين الحالي موجود في [CONTRIBUTING.md](https://github.com/Auto-Explore/GitComet/blob/main/CONTRIBUTING.md).

## مواقع ملفات التثبيت

### المسار الافتراضي لمجلد إعدادات GitComet

يحفظ GitComet الجلسة والإعدادات ومظاهر المستخدم في مجلد بيانات تطبيق خاص بكل مستخدم، يُنشأ عند أول تشغيل.

| المنصة | المسار |
| --- | --- |
| Linux | `$XDG_DATA_HOME/gitcomet` (وإلا `~/.local/share/gitcomet`) |
| macOS | `~/Library/Application Support/gitcomet` |
| Windows | `%LOCALAPPDATA%\gitcomet` (وإلا `%APPDATA%\gitcomet`) |

تُقرأ المظاهر المخصصة من مجلد `themes` داخل ذلك المجلد؛ التفاصيل في [المظاهر المخصصة](/themes/custom-themes/).

لسجلات الأعطال موقع منفصل؛ التفاصيل في [تقارير الأعطال](/troubleshooting/crash-reports/).
