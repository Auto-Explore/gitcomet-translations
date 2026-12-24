### Words that scripts show while a page is open. Plain text without HTML, and no selection by number:
### the browser receives each one as a finished sentence with places for its variables.

# The button that opens and closes the menu on phones, for screen readers.
script-menu =
    .open = Open menu
    .close = Close menu

# The button that switches between the light and the dark theme, for screen readers.
script-theme =
    .light = Switch to light theme
    .dark = Switch to dark theme

# Home page, Community goal section: the heading while the goal is open and once it is reached, and a badge close to the goal and once it is reached.
# $goal: how many GitHub stars we hope for, such as 1,000.
script-stars =
    .open = Help us reach { $goal } stars on GitHub
    .reached = { $goal } stars and counting. Thank you!
    .almost = Almost there!
    .complete = We did it!

# Newsletter form: what the form answers.
script-newsletter =
    .invalid = Enter a valid email address to subscribe.
    .failed = Could not submit right now. Please try again.
    .subscribed = You’re subscribed. Thanks for following GitComet!

# Newsletter form: what it answers to a comment.
script-comment =
    .empty = Enter a comment or question before sending.
    .sending = Sending...
    .sent = Thanks for sharing your feedback.
    .failed = Could not send your feedback right now. Please try again.

# Installation section on phones: the button that shows and hides the installers.
script-installers =
    .show = Show desktop installers
    .hide = Hide desktop installers

# Installation section on phones: the button that copies the link to the download page, and what it says afterwards.
script-link =
    .copy = Copy download link
    .copied = Link copied
    .failed = Copy gitcomet.dev/download/ manually

# The button that closes a large video, for screen readers.
script-video-close = Close video

# A screenshot: the button that shows it larger, the large view and the button that closes it. Mostly for screen readers.
# $image: what the screenshot shows.
script-image =
    .expand = Expand to full size: { $image }
    .hint = Click to expand
    .expanded = Expanded screenshot
    .expanded-image = Expanded screenshot: { $image }
    .close = Close image

# A row of pictures: its buttons and what screen readers say when the picture changes.
# $number: the number of a picture, such as 2.
# $count: how many pictures there are.
# $label: the name of a picture.
script-pictures =
    .label = Image { $number }
    .previous = Previous image
    .next = Next image
    .show = Show { $label }
    .position = { $number } of { $count }: { $label }

# The Copy button beside a block of commands, after it was used.
# $what: what it copies, such as “Homebrew install command”.
script-copy =
    .copied = Copied
    .copied-what = Copied { $what }
    .retry = Retry
    .failed-what = Failed to copy { $what }
