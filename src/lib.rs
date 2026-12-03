//! GitComet's translations for Rust products.
//!
//! Enable one Cargo feature per surface you need (`desktop`, `desktop-pro`,
//! `mail`). The build embeds only those surfaces, and only English and the
//! languages whose status in `locales.json` is `launch`, each file compressed.
//! A file is decompressed the first time it is asked for, so at run time only
//! English and the chosen language are ever expanded.
//!
//! The crate hands out Fluent resources as text; the product owns its Fluent
//! runtime. Fallback is per message, chosen language then English, and is the
//! product's to apply: add [`fallback_chain`] to the bundle in order.
//!
//! ```ignore
//! for file in gitcomet_translations::files("desktop", "ar") {
//!     bundle.add_resource(FluentResource::try_new(file.text()).unwrap());
//! }
//! ```

#![forbid(unsafe_code)]

pub mod pseudo;

use std::borrow::Cow;

/// Writing direction of a language.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Direction {
    Ltr,
    Rtl,
}

/// Where a language stands in `locales.json`.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Status {
    /// The language everything is written in.
    Source,
    /// A shipped language.
    Launch,
    /// `en-XA` or `ar-XB`, present only in non-release builds with the `pseudo` feature.
    Pseudo,
}

/// How much of a language people have tuned, from `status.json`. Pickers and
/// the AI disclosure word themselves by it.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub enum Tier {
    Source,
    /// Translated by AI; few or no human edits yet.
    Ai,
    /// At least a quarter edited or reviewed by people.
    Tuned,
    /// At least 95% reviewed, with nothing stale.
    Reviewed,
}

/// The codes to send Stripe for a language. Spanish users in Spain get
/// `es`; the manifest's region overrides are not embedded yet.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Stripe {
    pub checkout: &'static str,
    pub portal: &'static str,
    pub customer: &'static str,
}

/// One language from `locales.json`.
#[derive(Debug, Clone, Copy, PartialEq, Eq)]
pub struct Locale {
    /// BCP 47 tag, such as `zh-Hant`.
    pub tag: &'static str,
    /// The language's name in itself, for a picker.
    pub name: &'static str,
    /// The language's name in English.
    pub english: &'static str,
    pub dir: Direction,
    pub status: Status,
    pub tier: Tier,
    /// Which regional CJK font family to use: `SC`, `TC`, `JP` or `KR`.
    pub cjk: Option<&'static str>,
    /// OS locale patterns that select this language; `*` matches any suffix.
    pub os: &'static [&'static str],
    pub stripe: Stripe,
}

/// One embedded file.
#[derive(Debug)]
pub struct File {
    pub surface: &'static str,
    pub locale: &'static str,
    /// Path inside the surface, such as `history.ftl`.
    pub path: &'static str,
    len: usize,
    data: &'static [u8],
}

impl File {
    /// The file's text, decompressed.
    pub fn text(&self) -> String {
        let bytes = miniz_oxide::inflate::decompress_to_vec_with_limit(self.data, self.len)
            .expect("embedded at build time, so it decompresses");
        String::from_utf8(bytes).expect("catalogs are UTF-8")
    }
}

include!(concat!(env!("OUT_DIR"), "/embedded.rs"));

/// Every language this build carries: English, the launch languages and, in a
/// development build with the `pseudo` feature, the two pseudo-languages.
pub fn locales() -> &'static [Locale] {
    LOCALES
}

/// A language by its exact tag.
pub fn locale(tag: &str) -> Option<&'static Locale> {
    LOCALES.iter().find(|l| l.tag == tag)
}

/// The source language, English.
pub fn source() -> &'static Locale {
    locale(SOURCE).expect("the source language is always embedded")
}

/// The surfaces this build embeds, one per enabled feature.
pub fn surfaces() -> &'static [&'static str] {
    SURFACES
}

/// The commit of the translations repository this build embeds, when known.
pub fn revision() -> Option<&'static str> {
    REVISION
}

/// The files of one surface in one language, in path order. Empty for a
/// surface that is not enabled or a language with nothing translated yet.
pub fn files(surface: &str, locale: &str) -> impl Iterator<Item = &'static File> {
    let surface = surface.to_owned();
    let locale = locale.to_owned();
    FILES
        .iter()
        .filter(move |f| f.surface == surface && f.locale == locale)
}

/// One file's text, or `None` if this build does not embed it.
pub fn file(surface: &str, locale: &str, path: &str) -> Option<Cow<'static, str>> {
    FILES
        .iter()
        .find(|f| f.surface == surface && f.locale == locale && f.path == path)
        .map(|f| Cow::Owned(f.text()))
}

/// The languages to load, in order, for per-message fallback: the chosen
/// language, then English. Chinese scripts never fall back to each other.
pub fn fallback_chain(tag: &str) -> Vec<&'static Locale> {
    let mut out = Vec::new();
    if let Some(l) = locale(tag) {
        out.push(l);
    }
    if tag != SOURCE {
        out.push(source());
    }
    out
}

/// Picks the language for a list of OS locales in preference order, such as
/// `["zh-HK", "en-GB"]`. Falls back to English.
pub fn negotiate<S: AsRef<str>>(preferred: &[S]) -> &'static Locale {
    for want in preferred {
        let want = want.as_ref().replace('_', "-");
        let want = want.split(['.', '@']).next().unwrap_or_default();
        for l in LOCALES.iter().filter(|l| l.status != Status::Pseudo) {
            if l.os.iter().any(|pattern| matches(pattern, want)) {
                return l;
            }
        }
    }
    source()
}

fn matches(pattern: &str, value: &str) -> bool {
    match pattern.strip_suffix('*') {
        Some(prefix) => {
            value.len() >= prefix.len() && value[..prefix.len()].eq_ignore_ascii_case(prefix)
        }
        None => pattern.eq_ignore_ascii_case(value),
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    #[test]
    fn english_is_always_there() {
        assert_eq!(source().tag, "en");
        assert_eq!(source().status, Status::Source);
    }

    #[test]
    fn negotiation_follows_the_manifest() {
        assert_eq!(negotiate(&["zh-HK"]).tag, "zh-Hant");
        assert_eq!(negotiate(&["zh_CN.UTF-8"]).tag, "zh-Hans");
        assert_eq!(negotiate(&["ar-EG", "en-US"]).tag, "ar");
        assert_eq!(negotiate(&["fr-FR", "es-MX"]).tag, "es");
        assert_eq!(negotiate(&["fr-FR"]).tag, "en");
        assert_eq!(locale("ar").unwrap().dir, Direction::Rtl);
        assert_eq!(locale("zh-Hant").unwrap().cjk, Some("TC"));
    }

    #[test]
    fn chinese_never_falls_back_to_chinese() {
        let chain: Vec<_> = fallback_chain("zh-Hant").iter().map(|l| l.tag).collect();
        assert_eq!(chain, ["zh-Hant", "en"]);
    }

    #[test]
    fn only_enabled_surfaces_are_embedded() {
        for f in FILES {
            assert!(
                SURFACES.contains(&f.surface),
                "{} is embedded without its feature",
                f.surface
            );
        }
    }

    #[test]
    fn pseudo_languages_only_when_asked_and_never_in_release() {
        let has_pseudo = LOCALES.iter().any(|l| l.status == Status::Pseudo);
        let wanted = cfg!(feature = "pseudo") && cfg!(debug_assertions);
        assert_eq!(has_pseudo, wanted);
    }
}
