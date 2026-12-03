//! Checks what a desktop-only build of the crate carries.

#[cfg(test)]
mod tests {
    use gitcomet_translations as t;

    #[test]
    fn only_the_desktop_surface_is_embedded() {
        assert_eq!(t::surfaces(), ["desktop"]);
        assert_eq!(t::files("mail", "ar").count(), 0, "mail text must not be in a desktop build");
        assert_eq!(t::files("docs", "ar").count(), 0, "docs text must not be in a desktop build");
        assert_eq!(t::files("portal", "ja").count(), 0, "portal text must not be in a desktop build");
    }

    #[test]
    fn english_and_arabic_desktop_text_read_back() {
        let en = t::file("desktop", "en", "settings.ftl").expect("English is embedded");
        assert!(en.contains("settings-general-language-label = Language"));
        let ar = t::file("desktop", "ar", "settings.ftl").expect("Arabic is embedded");
        assert!(ar.contains("settings-general-language-label = اللغة"));
        assert_eq!(t::locale("ar").unwrap().dir, t::Direction::Rtl);
        assert_eq!(t::locale("ar").unwrap().tier, t::Tier::Ai);
    }

    #[test]
    fn a_language_without_a_translation_yet_has_no_files() {
        assert_eq!(t::files("desktop", "hi").count(), 0);
        assert!(t::locale("hi").is_some(), "but it is still a launch language");
    }

    #[test]
    fn pseudo_languages_follow_the_feature_and_profile() {
        let xa = t::file("desktop", "en-XA", "settings.ftl");
        if cfg!(feature = "pseudo") && cfg!(debug_assertions) {
            let xa = xa.expect("en-XA is generated");
            assert!(xa.contains("settings-general-language-label = ⟦Ļåñĝûåĝé"), "{xa}");
            let xb = t::file("desktop", "ar-XB", "settings.ftl").expect("ar-XB is generated");
            assert!(xb.contains("\u{202E}Language\u{202C}"), "{xb}");
            assert_eq!(t::locale("ar-XB").unwrap().dir, t::Direction::Rtl);
        } else {
            assert!(xa.is_none(), "pseudo-languages must not be embedded");
            assert!(t::locale("en-XA").is_none());
        }
    }
}
