## Settings

# Screen: Settings, General. Label of the language selector.
settings-general-language-label = Language

# Screen: Changes. { $count } is the number of changed files.
changes-file-count = { $count ->
    [one] { $count } file
   *[other] { $count } files
}

# Screen: About. The product name; never translated.
-brand-name = GitComet

# Screen: About dialog. { $version } is the version number.
about-title = About { -brand-name } { $version }
    .aria-label = About { -brand-name }

# Screen: Remotes. Shown when signing in to GitHub fails.
remotes-sign-in-failed = Could not sign in to GitHub.
