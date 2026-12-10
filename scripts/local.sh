#!/usr/bin/env bash
# Run the translations pipeline from a maintainer's own machine, with no
# model keys or GitHub App in the repository.
#
#   scripts/local.sh doctor                      what is installed and signed in
#   scripts/local.sh translate [--locale ar] [--surface website] [--no-pr]
#                                                run the panel, open a pull request
#   scripts/local.sh record                      after a merge: records, status, credits
#   scripts/local.sh protect                     require the `check` check on main
#
# The proposers run through the Claude Code and Codex command-line tools, on
# the Claude and ChatGPT subscriptions they are signed in with. A model with no
# "local" block in models.json (the judge) still needs its API key, read from
# the environment or from .env.local, which git ignores.
set -euo pipefail

root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$root"
l10n() { python3 tools/l10n "$@"; }
say() { printf '%s\n' "$*"; }
die() { printf 'local.sh: %s\n' "$*" >&2; exit 1; }

if [ -f .env.local ]; then set -a; . ./.env.local; set +a; fi

repo_slug() { gh repo view --json nameWithOwner --jq .nameWithOwner; }

local_models() {  # name<TAB>how it runs<TAB>secret
  python3 - <<'PY'
import json
for m in json.load(open("models.json"))["models"]:
    local = m.get("local")
    print(m["name"], local["provider"] if local else "api", m["secret"], sep="\t")
PY
}

doctor() {
  local bad=0
  have() { command -v "$1" >/dev/null 2>&1; }
  for tool in python3 git gh; do
    if have "$tool"; then say "ok       $tool"; else say "MISSING  $tool"; bad=1; fi
  done
  if have gh && ! gh auth status >/dev/null 2>&1; then say "SIGN IN  gh auth login"; bad=1; fi
  while IFS=$'\t' read -r name how secret; do
    case "$how" in
      claude-code)
        if ! have claude; then say "MISSING  claude, for $name: https://claude.com/claude-code"; bad=1
        elif printf 'Reply with the word ok.' | env -u ANTHROPIC_API_KEY -u ANTHROPIC_AUTH_TOKEN \
             claude -p --tools "" --no-session-persistence --strict-mcp-config >/dev/null 2>&1; then
          say "ok       claude, signed in ($name)"
        else say "SIGN IN  run claude, then /login ($name)"; bad=1; fi ;;
      codex)
        if ! have codex; then say "MISSING  codex, for $name: npm install -g @openai/codex"; bad=1
        elif codex login status >/dev/null 2>&1; then say "ok       codex, signed in ($name)"
        else say "SIGN IN  codex login ($name)"; bad=1; fi ;;
      api)
        if [ -n "${!secret:-}" ]; then say "ok       $secret is set ($name)"
        else say "MISSING  $secret for $name: put $secret=... in .env.local"; bad=1; fi ;;
    esac
  done < <(local_models)
  [ "$bad" = 0 ] && say "Ready." || die "fix the lines above, then run doctor again"
}

clean_tree() { [ -z "$(git status --porcelain)" ] || die "commit or stash your changes first"; }

open_pr() {  # branch title body
  git push -u origin "$1"
  gh pr create --base main --head "$1" --title "$2" --body "$3"
}

translate() {
  local args=() pr=1 label=all
  while [ $# -gt 0 ]; do
    case "$1" in
      --locale) args+=(--locale "$2"); label="$2"; shift 2 ;;
      --surface) args+=(--surface "$2"); shift 2 ;;
      --no-pr) pr=0; shift ;;
      *) die "unknown option $1" ;;
    esac
  done
  clean_tree
  git fetch -q origin main
  local branch="l10n/local-${label}-$(date +%Y%m%d-%H%M%S)"
  git checkout -q -b "$branch" origin/main
  local transcript="$root/.transcripts/$branch"
  set +e
  l10n translate --local --transcript "$transcript" ${args[@]+"${args[@]}"} | tee "$root/.transcripts/summary.txt"
  local status=${PIPESTATUS[0]}
  set -e
  say "Transcript: $transcript/transcript.json"
  l10n check
  if git diff --quiet && [ -z "$(git ls-files --others --exclude-standard)" ]; then
    say "Nothing to translate."; git checkout -q -; git branch -q -D "$branch"; return 0
  fi
  git add locales/ meta/ status.json README.md
  git commit -q -m "Translate with the model panel" -m "$(cat "$root/.transcripts/summary.txt")"
  [ "$status" = 0 ] || say "Some messages failed; they are listed above and stay untranslated."
  if [ "$pr" = 1 ]; then
    open_pr "$branch" "Translate with the model panel ($label)" \
      "Run on a maintainer's machine with \`scripts/local.sh translate\`.

\`\`\`
$(cat "$root/.transcripts/summary.txt")
\`\`\`"
  else
    say "Committed on $branch. Push it and open a pull request when you are ready."
  fi
}

record() {
  clean_tree
  git fetch -q origin main
  local branch="l10n/local-records-$(date +%Y%m%d-%H%M%S)"
  git checkout -q -b "$branch" origin/main
  local slug sha pr args=()
  slug="$(repo_slug)"; sha="$(git rev-parse HEAD)"
  pr="$(gh api "repos/$slug/commits/$sha/pulls" --jq '.[0].number // empty' || true)"
  if [ -n "$pr" ]; then
    local author
    author="$(gh api "repos/$slug/pulls/$pr" --jq .user.login)"
    case "$author" in *"[bot]") ;; *) args+=(--author "$author") ;; esac
  fi
  l10n record ${args[@]+"${args[@]}"}
  if [ -n "$pr" ]; then
    for reviewer in $(gh api "repos/$slug/pulls/$pr/reviews" --jq '[.[] | select(.state == "APPROVED") | .user.login] | unique | .[]'); do
      l10n review --reviewer "$reviewer" --base "HEAD~1" || true
    done
  fi
  l10n check
  if git diff --quiet; then say "Records are up to date."; git checkout -q -; git branch -q -D "$branch"; return 0; fi
  git add -A
  git commit -q -m "Update translation records"
  open_pr "$branch" "Update translation records" "Records, markers, status and credits after the latest merge, written by \`scripts/local.sh record\`."
}

protect() {
  local slug; slug="$(repo_slug)"
  say "This requires a pull request and the check named check on the default branch of $slug,"
  say "blocks force pushes, and turns on auto-merge."
  read -r -p "Continue? [y/N] " answer
  [ "$answer" = y ] || [ "$answer" = Y ] || die "stopped"
  gh api -X PATCH "repos/$slug" -F allow_auto_merge=true --jq '"auto-merge: \(.allow_auto_merge)"'
  if gh api "repos/$slug/rulesets" --jq '.[].name' | grep -qx "main needs check"; then
    say "The ruleset is already there."; return 0
  fi
  gh api -X POST "repos/$slug/rulesets" --input - --jq '"ruleset: \(.name) (\(.enforcement))"' <<'JSON'
{
  "name": "main needs check",
  "target": "branch",
  "enforcement": "active",
  "conditions": { "ref_name": { "include": ["~DEFAULT_BRANCH"], "exclude": [] } },
  "rules": [
    { "type": "non_fast_forward" },
    { "type": "pull_request", "parameters": {
        "required_approving_review_count": 0, "dismiss_stale_reviews_on_push": false,
        "require_code_owner_review": false, "require_last_push_approval": false,
        "required_review_thread_resolution": false } },
    { "type": "required_status_checks", "parameters": {
        "strict_required_status_checks_policy": false,
        "required_status_checks": [{ "context": "check" }] } }
  ]
}
JSON
}

case "${1:-}" in
  doctor) doctor ;;
  translate) shift; mkdir -p "$root/.transcripts"; translate "$@" ;;
  record) record ;;
  protect) protect ;;
  *) sed -n '2,14p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit 2 ;;
esac
