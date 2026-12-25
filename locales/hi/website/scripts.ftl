# The button that opens and closes the menu on phones, for screen readers.
# origin: ai
script-menu =
    .open = मेन्यू खोलें
    .close = मेन्यू बंद करें

# The button that switches between the light and the dark theme, for screen readers.
# origin: ai
script-theme =
    .light = हल्की थीम पर जाएँ
    .dark = गहरी थीम पर जाएँ

# Home page, Community goal section: the heading while the goal is open and once it is reached, and a badge close to the goal and once it is reached.
# $goal: how many GitHub stars we hope for, such as 1,000.
# origin: ai
script-stars =
    .open = GitHub पर { $goal } स्टार तक पहुँचने में हमारी मदद करें
    .reached = { $goal } स्टार और गिनती जारी है। धन्यवाद!
    .almost = बस थोड़ा और!
    .complete = हमने कर दिखाया!

# Newsletter form: what the form answers.
# origin: ai
script-newsletter =
    .invalid = सदस्यता लेने के लिए सही ईमेल पता डालें।
    .failed = अभी भेजा नहीं जा सका। कृपया फिर से कोशिश करें।
    .subscribed = आपकी सदस्यता हो गई। GitComet से जुड़ने के लिए धन्यवाद!

# Newsletter form: what it answers to a comment.
# origin: ai
script-comment =
    .empty = भेजने से पहले टिप्पणी या सवाल लिखें।
    .sending = भेजा जा रहा है…
    .sent = अपनी राय देने के लिए धन्यवाद।
    .failed = अभी आपका सुझाव भेजा नहीं जा सका। कृपया फिर से कोशिश करें।

# Installation section on phones: the button that shows and hides the installers.
# origin: ai
script-installers =
    .show = डेस्कटॉप इंस्टॉलर दिखाएँ
    .hide = डेस्कटॉप इंस्टॉलर छिपाएँ

# Installation section on phones: the button that copies the link to the download page, and what it says afterwards.
# origin: ai
script-link =
    .copy = डाउनलोड लिंक कॉपी करें
    .copied = लिंक कॉपी हो गया
    .failed = gitcomet.dev/download/ को खुद कॉपी करें

# The button that closes a large video, for screen readers.
# origin: ai
script-video-close = वीडियो बंद करें

# A screenshot: the button that shows it larger, the large view and the button that closes it. Mostly for screen readers.
# $image: what the screenshot shows.
# origin: ai
script-image =
    .expand = पूरे आकार में देखें: { $image }
    .hint = बड़ा करने के लिए क्लिक करें
    .expanded = बड़ा किया गया स्क्रीनशॉट
    .expanded-image = बड़ा किया गया स्क्रीनशॉट: { $image }
    .close = तस्वीर बंद करें

# A row of pictures: its buttons and what screen readers say when the picture changes.
# $number: the number of a picture, such as 2.
# $count: how many pictures there are.
# $label: the name of a picture.
# origin: ai
script-pictures =
    .label = तस्वीर { $number }
    .previous = पिछली तस्वीर
    .next = अगली तस्वीर
    .show = { $label } दिखाएँ
    .position = { $count } में से { $number }: { $label }

# The Copy button beside a block of commands, after it was used.
# $what: what it copies, such as “Homebrew install command”.
# origin: ai
script-copy =
    .copied = कॉपी हो गया
    .copied-what = { $what } कॉपी हो गया
    .retry = फिर से कोशिश करें
    .failed-what = { $what } कॉपी नहीं हो सका
