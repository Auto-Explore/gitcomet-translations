# Screen: Settings, General. Label of the language selector.
# origin: ai
settings-general-language-label = اللغة

# Screen: Changes. { $count } is the number of changed files.
# origin: edited
changes-file-count = { $count ->
    [zero] لا توجد ملفات
    [one] ملف واحد
    [two] ملفان
    [few] { $count } ملفات
    [many] { $count } ملفًا
   *[other] { $count } ملف
}

-brand-name = GitComet

about-title = حول { -brand-name } { $version }
    .aria-label = حول { -brand-name }

remotes-sign-in-failed = تعذّر تسجيل الدخول إلى GitHub.
