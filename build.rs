//! Embeds the enabled surfaces, in English and every launch language, each
//! file compressed. Pseudo-languages are generated here and never committed.

use std::collections::BTreeMap;
use std::env;
use std::fmt::Write as _;
use std::fs;
use std::path::{Path, PathBuf};

#[path = "src/pseudo.rs"]
#[allow(dead_code)]
mod pseudo;

/// The surfaces this crate can embed, by Cargo feature.
const FEATURES: [(&str, &str); 3] = [
    ("desktop", "CARGO_FEATURE_DESKTOP"),
    ("desktop-pro", "CARGO_FEATURE_DESKTOP_PRO"),
    ("mail", "CARGO_FEATURE_MAIL"),
];

/// Test-only: read a catalog from another directory laid out like this one.
const ROOT_OVERRIDE: &str = "GITCOMET_TRANSLATIONS_ROOT";

fn main() {
    let manifest = PathBuf::from(env::var("CARGO_MANIFEST_DIR").unwrap());
    println!("cargo:rerun-if-env-changed={ROOT_OVERRIDE}");
    let root = env::var_os(ROOT_OVERRIDE)
        .map(PathBuf::from)
        .unwrap_or_else(|| manifest.clone());
    let out_dir = PathBuf::from(env::var("OUT_DIR").unwrap());
    for name in [
        "locales.json",
        "surfaces.json",
        "status.json",
        "source",
        "locales",
    ] {
        println!("cargo:rerun-if-changed={}", root.join(name).display());
    }

    let locales = read_json(&root.join("locales.json"));
    let surfaces = read_json(&root.join("surfaces.json"));
    let status = read_json(&root.join("status.json"));
    let source = locales["source"].as_str().unwrap_or("en").to_string();

    // Every surface that says the Rust package serves it needs a feature here.
    for s in surfaces["surfaces"].as_array().into_iter().flatten() {
        let id = s["id"].as_str().unwrap_or_default();
        let rust = s["packages"]
            .as_array()
            .into_iter()
            .flatten()
            .any(|p| p == "rust");
        if rust && !FEATURES.iter().any(|(f, _)| *f == id) {
            panic!(
                "surfaces.json lists {id} for the Rust package, but Cargo.toml has no {id} feature"
            );
        }
    }

    let enabled: Vec<&str> = FEATURES
        .iter()
        .filter(|(_, var)| env::var_os(var).is_some())
        .map(|(id, _)| *id)
        .collect();
    let release = env::var("PROFILE").as_deref() == Ok("release");
    let pseudo_on = env::var_os("CARGO_FEATURE_PSEUDO").is_some() && !release;
    if env::var_os("CARGO_FEATURE_PSEUDO").is_some() && release {
        println!(
            "cargo:warning=gitcomet-translations: the pseudo feature is ignored in a release build"
        );
    }

    let mut code = String::new();
    let mut tags: Vec<String> = Vec::new();
    writeln!(code, "pub(crate) static LOCALES: &[Locale] = &[").unwrap();
    for loc in locales["locales"].as_array().into_iter().flatten() {
        let status_name = loc["status"].as_str().unwrap_or_default();
        let include = match status_name {
            "source" | "launch" => true,
            "pseudo" => pseudo_on,
            _ => false,
        };
        if !include {
            continue;
        }
        let tag = loc["tag"].as_str().unwrap_or_default().to_string();
        let tier = status["locales"][&tag]["tier"]
            .as_str()
            .unwrap_or(if status_name == "source" {
                "source"
            } else {
                "ai"
            });
        let stripe = &loc["stripe"];
        writeln!(
            code,
            "    Locale {{ tag: {tag:?}, name: {name:?}, english: {english:?}, dir: Direction::{dir}, status: Status::{status}, \
             tier: Tier::{tier}, cjk: {cjk:?}, os: &{os:?}, \
             stripe: Stripe {{ checkout: {sc:?}, portal: {sp:?}, customer: {su:?} }} }},",
            name = loc["name"].as_str().unwrap_or_default(),
            english = loc["english"].as_str().unwrap_or_default(),
            dir = if loc["dir"] == "rtl" { "Rtl" } else { "Ltr" },
            status = match status_name {
                "source" => "Source",
                "pseudo" => "Pseudo",
                _ => "Launch",
            },
            tier = match tier {
                "source" => "Source",
                "tuned" => "Tuned",
                "reviewed" => "Reviewed",
                _ => "Ai",
            },
            cjk = loc["cjk"].as_str(),
            os = strings(&loc["os"]),
            sc = stripe["checkout"].as_str().unwrap_or("en"),
            sp = stripe["portal"].as_str().unwrap_or("en"),
            su = stripe["customer"].as_str().unwrap_or("en"),
        )
        .unwrap();
        tags.push(tag);
    }
    writeln!(code, "];").unwrap();

    // file contents, keyed by (surface, locale, path)
    let mut files: BTreeMap<(String, String, String), Vec<u8>> = BTreeMap::new();
    for surface in &enabled {
        for tag in &tags {
            let status_name = locale_status(&locales, tag);
            if status_name == "pseudo" {
                continue;
            }
            let dir = if *tag == source {
                root.join("source").join(surface)
            } else {
                root.join("locales").join(tag).join(surface)
            };
            for path in walk(&dir) {
                let rel = path
                    .strip_prefix(&dir)
                    .unwrap()
                    .to_string_lossy()
                    .replace('\\', "/");
                files.insert(
                    (surface.to_string(), tag.clone(), rel),
                    fs::read(&path).unwrap(),
                );
            }
        }
        if pseudo_on {
            let english: Vec<(String, Vec<u8>)> = files
                .iter()
                .filter(|((s, t, p), _)| s == surface && *t == source && p.ends_with(".ftl"))
                .map(|((_, _, p), d)| (p.clone(), d.clone()))
                .collect();
            for tag in pseudo::TAGS {
                for (path, data) in &english {
                    let text = String::from_utf8_lossy(data);
                    let made = pseudo::transform(tag, &text).expect("a pseudo tag");
                    files.insert(
                        (surface.to_string(), tag.to_string(), path.clone()),
                        made.into_bytes(),
                    );
                }
            }
        }
    }

    let blobs = out_dir.join("blobs");
    fs::create_dir_all(&blobs).unwrap();
    writeln!(code, "pub(crate) static FILES: &[File] = &[").unwrap();
    for (n, ((surface, tag, path), data)) in files.iter().enumerate() {
        let packed = miniz_oxide::deflate::compress_to_vec(data, 9);
        let blob = blobs.join(format!("{n}.bin"));
        fs::write(&blob, &packed).unwrap();
        writeln!(
            code,
            "    File {{ surface: {surface:?}, locale: {tag:?}, path: {path:?}, len: {len}, data: include_bytes!({blob:?}) }},",
            len = data.len(),
            blob = blob.to_string_lossy(),
        )
        .unwrap();
    }
    writeln!(code, "];").unwrap();
    writeln!(code, "pub(crate) static SURFACES: &[&str] = &{enabled:?};").unwrap();
    writeln!(code, "pub(crate) const SOURCE: &str = {source:?};").unwrap();
    writeln!(
        code,
        "pub(crate) const REVISION: Option<&str> = {:?};",
        revision(&root)
    )
    .unwrap();
    fs::write(out_dir.join("embedded.rs"), code).unwrap();
}

fn read_json(path: &Path) -> serde_json::Value {
    let text =
        fs::read_to_string(path).unwrap_or_else(|e| panic!("cannot read {}: {e}", path.display()));
    serde_json::from_str(&text)
        .unwrap_or_else(|e| panic!("{} is not valid JSON: {e}", path.display()))
}

fn strings(v: &serde_json::Value) -> Vec<String> {
    v.as_array()
        .into_iter()
        .flatten()
        .filter_map(|s| s.as_str().map(str::to_string))
        .collect()
}

fn locale_status(locales: &serde_json::Value, tag: &str) -> String {
    locales["locales"]
        .as_array()
        .into_iter()
        .flatten()
        .find(|l| l["tag"] == tag)
        .and_then(|l| l["status"].as_str())
        .unwrap_or_default()
        .to_string()
}

fn walk(dir: &Path) -> Vec<PathBuf> {
    let mut out = Vec::new();
    let Ok(entries) = fs::read_dir(dir) else {
        return out;
    };
    for entry in entries.flatten() {
        let path = entry.path();
        let name = entry.file_name();
        if name.to_string_lossy().starts_with('.') {
            continue;
        }
        if path.is_dir() {
            out.extend(walk(&path));
        } else {
            out.push(path);
        }
    }
    out.sort();
    out
}

/// The commit this crate was built from, when Cargo checked it out with Git.
fn revision(root: &Path) -> Option<String> {
    let head = fs::read_to_string(root.join(".git/HEAD")).ok()?;
    let head = head.trim();
    if let Some(reference) = head.strip_prefix("ref: ") {
        return fs::read_to_string(root.join(".git").join(reference))
            .ok()
            .map(|s| s.trim().to_string())
            .or_else(|| packed_ref(root, reference));
    }
    (head.len() == 40).then(|| head.to_string())
}

fn packed_ref(root: &Path, reference: &str) -> Option<String> {
    let packed = fs::read_to_string(root.join(".git/packed-refs")).ok()?;
    packed.lines().find_map(|line| {
        let (sha, name) = line.split_once(' ')?;
        (name == reference).then(|| sha.to_string())
    })
}
