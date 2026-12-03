//! Pseudo-languages, made from English at build time and never committed.
//!
//! - `en-XA` accents every letter, brackets each message with `⟦` and `⟧` and
//!   lengthens it by about 40%, so hard-coded English, clipped text and
//!   layouts that cannot grow show up at a glance.
//! - `ar-XB` wraps every run of text in a right-to-left override, so English
//!   reads mirrored and the layout runs right to left with no translation.
//!
//! Only the visible text changes. Ids, comments, placeables, variant keys,
//! attribute names and terms stay byte-identical, so the result is still valid
//! Fluent and every placeholder still resolves.

/// The pseudo-language tags this module can produce.
pub const TAGS: [&str; 2] = ["en-XA", "ar-XB"];

const RLO: char = '\u{202E}';
const PDF: char = '\u{202C}';
const FILLER: &str =
    "one two three four five six seven eight nine ten eleven twelve thirteen fourteen";

/// Turns an English Fluent resource into the given pseudo-language. Returns
/// `None` for a tag that is not a pseudo-language.
pub fn transform(tag: &str, ftl: &str) -> Option<String> {
    let style = match tag {
        "en-XA" => Style::Accented,
        "ar-XB" => Style::Mirrored,
        _ => return None,
    };
    let mut out = String::with_capacity(ftl.len() * 2);
    let lines: Vec<&str> = ftl.split('\n').collect();
    let mut i = 0;
    while i < lines.len() {
        let line = lines[i];
        let starts_message =
            line.chars().next().is_some_and(|c| c.is_ascii_alphabetic()) && line.contains('=');
        if !starts_message {
            // Comments, blank lines, terms and anything unreadable are copied.
            let is_term = line.starts_with('-');
            out.push_str(line);
            i += 1;
            if is_term {
                while i < lines.len() && continues(&lines, i) {
                    out.push('\n');
                    out.push_str(lines[i]);
                    i += 1;
                }
            }
            if i < lines.len() {
                out.push('\n');
            }
            continue;
        }
        let mut entry = String::from(line);
        i += 1;
        while i < lines.len() && continues(&lines, i) {
            entry.push('\n');
            entry.push_str(lines[i]);
            i += 1;
        }
        let eq = entry.find('=').expect("checked above") + 1;
        out.push_str(&entry[..eq]);
        out.push_str(&render(scan(&entry[eq..]), style));
        if i < lines.len() {
            out.push('\n');
        }
    }
    Some(out)
}

fn continues(lines: &[&str], i: usize) -> bool {
    let line = lines[i];
    if line.starts_with([' ', '\t', '}']) {
        return true;
    }
    if line.trim().is_empty() {
        return lines[i..]
            .iter()
            .find(|l| !l.trim().is_empty())
            .is_some_and(|l| l.starts_with([' ', '\t', '}']));
    }
    false
}

#[derive(Clone, Copy)]
enum Style {
    Accented,
    Mirrored,
}

enum Seg {
    Raw(String),
    Text(usize, String),
}

enum Frame {
    Pattern { id: usize, variant: bool },
    Expr { select: bool },
}

fn scan(body: &str) -> Vec<Seg> {
    let chars: Vec<char> = body.chars().collect();
    let mut segs: Vec<Seg> = Vec::new();
    let mut next_id = 1;
    let mut stack = vec![Frame::Pattern {
        id: 0,
        variant: false,
    }];
    let mut i = 0;
    let raw = |segs: &mut Vec<Seg>, s: &str| match segs.last_mut() {
        Some(Seg::Raw(r)) => r.push_str(s),
        _ => segs.push(Seg::Raw(s.to_string())),
    };
    while i < chars.len() {
        let c = chars[i];
        match stack.last() {
            Some(Frame::Pattern { id, variant }) => {
                let (id, variant) = (*id, *variant);
                if c == '{' {
                    raw(&mut segs, "{");
                    stack.push(Frame::Expr { select: false });
                    i += 1;
                    continue;
                }
                if c == '}' && variant {
                    stack.pop();
                    continue;
                }
                if c == '\n' {
                    let mut j = i + 1;
                    while j < chars.len() && matches!(chars[j], ' ' | '\t' | '\n') {
                        j += 1;
                    }
                    let next = chars.get(j).copied();
                    if variant && matches!(next, Some('[' | '*' | '}')) {
                        stack.pop();
                        continue;
                    }
                    if !variant && stack.len() == 1 && next == Some('.') && j > i + 1 {
                        // An attribute: copy its header and start a new pattern.
                        let mut k = j;
                        while k < chars.len() && chars[k] != '=' && chars[k] != '\n' {
                            k += 1;
                        }
                        if chars.get(k) == Some(&'=') {
                            let header: String = chars[i..=k].iter().collect();
                            raw(&mut segs, &header);
                            stack[0] = Frame::Pattern {
                                id: next_id,
                                variant: false,
                            };
                            next_id += 1;
                            i = k + 1;
                            continue;
                        }
                    }
                }
                match segs.last_mut() {
                    Some(Seg::Text(p, t)) if *p == id => t.push(c),
                    _ => segs.push(Seg::Text(id, c.to_string())),
                }
                i += 1;
            }
            Some(Frame::Expr { select }) => {
                let select = *select;
                match c {
                    '"' => {
                        let mut j = i + 1;
                        while j < chars.len() && chars[j] != '"' {
                            j += if chars[j] == '\\' { 2 } else { 1 };
                        }
                        let end = (j + 1).min(chars.len());
                        let lit: String = chars[i..end].iter().collect();
                        raw(&mut segs, &lit);
                        i = end;
                    }
                    '{' => {
                        raw(&mut segs, "{");
                        stack.push(Frame::Expr { select: false });
                        i += 1;
                    }
                    '}' => {
                        raw(&mut segs, "}");
                        stack.pop();
                        i += 1;
                    }
                    '-' if chars.get(i + 1) == Some(&'>') => {
                        raw(&mut segs, "->");
                        if let Some(Frame::Expr { select }) = stack.last_mut() {
                            *select = true;
                        }
                        i += 2;
                    }
                    '[' if select => {
                        let mut j = i;
                        while j < chars.len() && chars[j] != ']' {
                            j += 1;
                        }
                        let key: String = chars[i..(j + 1).min(chars.len())].iter().collect();
                        raw(&mut segs, &key);
                        i = j + 1;
                        stack.push(Frame::Pattern {
                            id: next_id,
                            variant: true,
                        });
                        next_id += 1;
                    }
                    _ => {
                        let mut b = [0; 4];
                        raw(&mut segs, c.encode_utf8(&mut b));
                        i += 1;
                    }
                }
            }
            None => {
                // Unbalanced input: copy the rest as it is.
                let rest: String = chars[i..].iter().collect();
                raw(&mut segs, &rest);
                break;
            }
        }
    }
    segs
}

fn render(segs: Vec<Seg>, style: Style) -> String {
    let mut first: std::collections::HashMap<usize, usize> = Default::default();
    let mut last: std::collections::HashMap<usize, usize> = Default::default();
    let mut letters: std::collections::HashMap<usize, usize> = Default::default();
    for (n, seg) in segs.iter().enumerate() {
        if let Seg::Text(p, t) = seg
            && !t.trim().is_empty()
        {
            first.entry(*p).or_insert(n);
            last.insert(*p, n);
            *letters.entry(*p).or_default() += t.chars().filter(|c| c.is_alphabetic()).count();
        }
    }
    let mut out = String::new();
    for (n, seg) in segs.into_iter().enumerate() {
        match seg {
            Seg::Raw(r) => out.push_str(&r),
            Seg::Text(p, t) => match style {
                Style::Mirrored => out.push_str(&mirror(&t)),
                Style::Accented => {
                    let mut t: String = t.chars().map(accent).collect();
                    if first.get(&p) == Some(&n) {
                        let at = t.len() - t.trim_start().len();
                        t.insert(at, '⟦');
                    }
                    if last.get(&p) == Some(&n) {
                        let at = t.trim_end().len();
                        let pad = filler(letters.get(&p).copied().unwrap_or(0));
                        t.insert_str(at, &format!("{pad}⟧"));
                    }
                    out.push_str(&t);
                }
            },
        }
    }
    out
}

fn filler(letters: usize) -> String {
    let want = (letters * 2).div_ceil(5); // 40%
    if want == 0 {
        return String::new();
    }
    let mut out = String::new();
    for word in FILLER.split(' ') {
        if out.len() >= want {
            break;
        }
        out.push(' ');
        out.push_str(word);
    }
    out
}

fn mirror(text: &str) -> String {
    text.split('\n')
        .map(|line| {
            let core = line.trim();
            if core.is_empty() {
                return line.to_string();
            }
            let start = line.len() - line.trim_start().len();
            let end = start + core.len();
            format!("{}{RLO}{core}{PDF}{}", &line[..start], &line[end..])
        })
        .collect::<Vec<_>>()
        .join("\n")
}

fn accent(c: char) -> char {
    const FROM: &str = "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ";
    const TO: &str = "åƀçđéƒĝĥîĵķļɱñöþǫŕšţûṽŵẋýžÅƁÇĐÉƑĜĤÎĴĶĻṀÑÖÞǪŔŠŢÛṼŴẊÝŽ";
    match FROM.find(c) {
        Some(n) => TO.chars().nth(n).unwrap_or(c),
        None => c,
    }
}

#[cfg(test)]
mod tests {
    use super::*;

    const EN: &str = "# Screen: Changes. { $count } is the number of files.\n\
changes-file-count = { $count ->\n    [one] One file\n   *[other] { $count } files\n}\n\
\n\
-brand-name = GitComet\n\
about-title = About { -brand-name } { $version }\n    .aria-label = About\n\
plain =\n    First line\n    second line\n";

    #[test]
    fn accented_keeps_the_syntax_and_brackets_each_pattern() {
        let out = transform("en-XA", EN).unwrap();
        assert!(out.contains("# Screen: Changes. { $count } is the number of files."));
        assert!(out.contains("[one] ⟦Öñé ƒîļé one⟧"), "{out}");
        assert!(out.contains("*[other] { $count } ⟦ƒîļéš one⟧"), "{out}");
        assert!(out.contains("-brand-name = GitComet"));
        assert!(
            out.contains("about-title = ⟦Åƀöûţ one⟧ { -brand-name } { $version }"),
            "{out}"
        );
        assert!(out.contains("    .aria-label = ⟦Åƀöûţ one⟧"), "{out}");
        assert!(
            out.contains("plain =\n    ⟦Ƒîŕšţ ļîñé\n    šéçöñđ ļîñé one two⟧"),
            "{out}"
        );
    }

    #[test]
    fn mirrored_wraps_text_but_not_placeables() {
        let out = transform("ar-XB", EN).unwrap();
        assert!(out.contains("[one] \u{202E}One file\u{202C}"), "{out}");
        assert!(
            out.contains("*[other] { $count } \u{202E}files\u{202C}"),
            "{out}"
        );
        assert!(
            out.contains("about-title = \u{202E}About\u{202C} { -brand-name } { $version }"),
            "{out}"
        );
    }

    #[test]
    fn only_pseudo_tags() {
        assert!(transform("ar", EN).is_none());
    }
}
