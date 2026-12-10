#!/usr/bin/env bash
# Run the translations pipeline from a maintainer's own machine, with no
# model keys or GitHub App in the repository.
#
#   scripts/local.sh doctor     what is installed, and how each CLI is signed in
#   scripts/local.sh translate [--locale ar] [--surface website] [--from REF | --pr N] [--no-pr]
#                               run the panel and open a pull request. --from REF starts
#                               from REF instead of main, so English that is not merged
#                               yet goes in the same pull request; --pr N adds the
#                               translations to pull request N instead
#   scripts/local.sh record     after merges: records, status and credits, on one pull
#                               request from local/records that each run replaces
#   scripts/local.sh protect    rules for main (the check and one approval), who may
#                               bypass them, and which maintainers may change meta/
#
# The proposers run through the Claude Code and Codex command-line tools. Signed
# in with a Claude subscription and with ChatGPT, they count nothing against the
# run cap; signed in with an API key, they are billed and counted at API prices.
# A model with no "local" block in models.json (the judge) still needs its API
# key, read from the environment or from .env.local, which git ignores.
#
# Exit codes: 0 done; 2 translate published part of the work, because some
# messages failed or the run stopped at the cap; 1 nothing could run.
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

sign_in() {  # claude-code | codex -> subscription | api-key | none, asked the way the tool asks
  PYTHONPATH=tools python3 - "$1" <<'PY'
import sys
from l10n import providers
print(providers.sign_in(sys.argv[1]))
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
        else
          case "$(sign_in claude-code)" in
            subscription) say "ok       claude, on a Claude subscription ($name)" ;;
            api-key) say "BILLED   claude is signed in with an API key, so $name is billed and counts against the cap; claude auth login uses a subscription" ;;
            *) say "SIGN IN  claude auth login ($name)"; bad=1 ;;
          esac
        fi ;;
      codex)
        if ! have codex; then say "MISSING  codex, for $name: npm install -g @openai/codex"; bad=1
        else
          case "$(sign_in codex)" in
            subscription) say "ok       codex, signed in with ChatGPT ($name)" ;;
            api-key) say "SIGN IN  codex is signed in with an API key, which the panel refuses; codex login, then choose ChatGPT ($name)"; bad=1 ;;
            *) say "SIGN IN  codex login ($name)"; bad=1 ;;
          esac
        fi ;;
      api)
        if [ -n "${!secret:-}" ]; then say "ok       $secret is set ($name)"
        else say "MISSING  $secret for $name: put $secret=... in .env.local"; bad=1; fi ;;
    esac
  done < <(local_models)
  [ "$bad" = 0 ] && say "Ready." || die "fix the lines above, then run doctor again"
}

clean_tree() { [ -z "$(git status --porcelain)" ] || die "commit or stash your changes first"; }

leave() {  # branch: drop what the run wrote, go back, delete the run's branch
  git reset -q --hard
  git clean -fdq -- locales/ meta/
  git checkout -q -
  git branch -q -D "$1"
}

translate() {
  local args=() pr=1 label=all from="" number=""
  while [ $# -gt 0 ]; do
    case "$1" in
      --locale) [ $# -ge 2 ] || die "--locale needs a language"; args+=(--locale "$2"); label="$2"; shift 2 ;;
      --surface) [ $# -ge 2 ] || die "--surface needs a surface"; args+=(--surface "$2"); shift 2 ;;
      --from) [ $# -ge 2 ] || die "--from needs a branch or commit"; from="$2"; shift 2 ;;
      --pr) [ $# -ge 2 ] || die "--pr needs a number"; number="$2"; shift 2 ;;
      --no-pr) pr=0; shift ;;
      *) die "unknown option $1" ;;
    esac
  done
  [ -z "$from" ] || [ -z "$number" ] || die "use --from or --pr, not both"
  clean_tree
  git fetch -q origin
  local branch head_ref="" slug=""
  if [ -n "$number" ]; then
    local head_repo
    slug="$(repo_slug)"
    read -r head_repo head_ref < <(gh api "repos/$slug/pulls/$number" --jq '"\(.head.repo.full_name) \(.head.ref)"')
    [ -n "$head_ref" ] || die "cannot read pull request #$number of $slug"
    [ "$head_repo" = "$slug" ] || die "#$number comes from $head_repo; push its English to a branch of $slug, or use --from"
    git fetch -q origin "refs/heads/$head_ref"
    branch="local/pr-$number"
    git checkout -q -B "$branch" FETCH_HEAD
  else
    branch="local/translate-${label}-$(date +%Y%m%d-%H%M%S)"
    git checkout -q -b "$branch" "${from:-origin/main}"
  fi
  # As in CI, the tool and models.json (the models, and the keys they name) come from main.
  git checkout -q origin/main -- tools/ models.json
  local transcript="$root/.transcripts/${branch//\//-}"
  mkdir -p "$transcript"
  set +e
  l10n translate --local --transcript "$transcript" ${args[@]+"${args[@]}"} 2>&1 | tee "$transcript/summary.txt"
  local status=${PIPESTATUS[0]}
  set -e
  say "Transcript: $transcript/transcript.json"
  if [ "$status" != 0 ] && [ "$status" != 2 ]; then
    leave "$branch"
    die "the panel could not run (exit $status), so nothing was committed"
  fi
  if ! l10n check; then
    say "The result fails the check, so nothing was committed. It is left on $branch to look at."
    exit 1
  fi
  git checkout -q HEAD -- tools/ models.json
  git add -A locales/ meta/ status.json README.md
  if git diff --cached --quiet; then
    say "Nothing to translate."
    leave "$branch"
    return "$status"
  fi
  git commit -q -m "Translate with the model panel" -m "$(cat "$transcript/summary.txt")"
  [ "$status" = 0 ] || say "Some messages failed or the run stopped at the cap. They are listed above and stay untranslated."
  local body
  body="Run on a maintainer's machine with \`scripts/local.sh translate\`.

\`\`\`
$(cat "$transcript/summary.txt")
\`\`\`"
  if [ -n "$number" ]; then
    git push -q origin "HEAD:refs/heads/$head_ref"
    say "Pushed the translations to #$number."
    git checkout -q -
    git branch -q -D "$branch"
  elif [ "$pr" = 1 ]; then
    git push -q -u origin "$branch"
    gh pr create --base main --head "$branch" --title "Translate with the model panel ($label)" --body "$body"
  else
    say "Committed on $branch. Push it and open a pull request when you are ready."
  fi
  return "$status"
}

record() {
  clean_tree
  git fetch -q origin main
  local slug branch=local/records open
  slug="$(repo_slug)"
  git checkout -q -B "$branch" origin/main
  # Replays each merge and /reviewed comment since the last run, as the
  # after-merge workflow does, with your own GitHub sign-in for reading.
  GH_TOKEN="$(gh auth token)" l10n record --github "$slug"
  l10n check || die "the records fail the check; they are left uncommitted on $branch"
  if [ -z "$(git status --porcelain)" ]; then
    say "Records are up to date."
    git checkout -q -
    git branch -q -D "$branch"
    return 0
  fi
  git add -A
  git commit -q -m "Update translation records" -m "Written by scripts/local.sh record."
  git push -q -f origin "$branch"
  open="$(gh api "repos/$slug/pulls?head=${slug%%/*}:$branch&state=open" --jq '.[0].number // empty')"
  if [ -n "$open" ]; then
    say "Updated #$open with the latest records."
  else
    gh pr create --base main --head "$branch" --title "Update translation records" \
      --body "Records, markers, status and credits since the last run, written by \`scripts/local.sh record\`."
  fi
  git checkout -q -
}

ruleset_json() {  # main|branches app-id
  python3 - "$1" "$2" <<'PY'
import json, sys
kind, app = sys.argv[1], sys.argv[2]
admins = {"actor_id": 5, "actor_type": "RepositoryRole"}  # 5 is the admin role
the_app = [{"actor_id": int(app), "actor_type": "Integration", "bypass_mode": "always"}] if app else []
if kind == "main":
    body = {
        "name": "main needs check and a review", "target": "branch", "enforcement": "active",
        "conditions": {"ref_name": {"include": ["~DEFAULT_BRANCH"], "exclude": []}},
        "rules": [
            {"type": "deletion"},
            {"type": "non_fast_forward"},
            {"type": "pull_request", "parameters": {
                "required_approving_review_count": 1, "dismiss_stale_reviews_on_push": True,
                "require_code_owner_review": False, "require_last_push_approval": True,
                "required_review_thread_resolution": False}},
            {"type": "required_status_checks", "parameters": {
                "strict_required_status_checks_policy": True,
                "required_status_checks": [{"context": "check"}]}},
        ],
        # Admins may merge a pull request without the approval, such as their own
        # local run; the App pushes records and merges its generated pull requests.
        "bypass_actors": [dict(admins, bypass_mode="pull_request")] + the_app,
    }
else:
    body = {
        "name": "l10n branches are the App's", "target": "branch", "enforcement": "active",
        "conditions": {"ref_name": {"include": ["refs/heads/l10n/**"], "exclude": []}},
        "rules": [{"type": "update", "parameters": {"update_allows_fetch_and_merge": False}}],
        "bypass_actors": [dict(admins, bypass_mode="always")] + the_app,
    }
print(json.dumps(body))
PY
}

put_ruleset() {  # slug kind app-id: create the ruleset, or update the one of that name
  local body names id
  body="$(ruleset_json "$2" "$3")"
  names="$(python3 -c 'import json,sys; print(json.loads(sys.argv[1])["name"])' "$body")"
  if [ "$2" = main ]; then names="$names"$'\n'"main needs check"; fi  # its name before
  id="$(gh api "repos/$1/rulesets?per_page=100" | python3 -c '
import json, sys
names = sys.argv[1].splitlines()
print(next((str(r["id"]) for r in json.load(sys.stdin) if r["name"] in names), ""))' "$names")"
  if [ -n "$id" ]; then
    printf '%s' "$body" | gh api -X PUT "repos/$1/rulesets/$id" --input - --jq '"ruleset updated: \(.name)"'
  else
    printf '%s' "$body" | gh api -X POST "repos/$1/rulesets" --input - --jq '"ruleset created: \(.name)"'
  fi
}

set_variable() {  # slug name value
  if gh api "repos/$1/actions/variables/$2" >/dev/null 2>&1; then
    gh api -X PATCH "repos/$1/actions/variables/$2" -f name="$2" -f value="$3" >/dev/null
  else
    gh api -X POST "repos/$1/actions/variables" -f name="$2" -f value="$3" >/dev/null
  fi
  say "variable $2: $3"
}

protect() {
  local slug app maintainers answer
  slug="$(repo_slug)"
  app="${L10N_APP_ID:-$(gh api "repos/$slug/actions/variables/L10N_APP_ID" --jq .value 2>/dev/null || true)}"
  maintainers="${L10N_MAINTAINERS:-$(gh api user --jq .login)}"
  maintainers="${maintainers// /}"
  say "On $slug this will:"
  say "  - require a pull request into main that passes the check named check on an up-to-date"
  say "    branch, with one approval from someone other than its last pusher; a new push"
  say "    dismisses the approval"
  say "  - let repository admins merge a pull request without the approval, such as their own"
  say "    local run"
  if [ -n "$app" ]; then
    say "  - let the translations App ($app) push records to main and merge its own generated"
    say "    pull requests, and let only the App and admins push to l10n/ branches"
  else
    say "  - not yet let the translations App through: L10N_APP_ID is not set. Run this again"
    say "    once the App exists"
  fi
  say "  - name the maintainers who may change meta/ in a pull request (L10N_MAINTAINERS):"
  say "    $maintainers"
  say "  - allow auto-merge"
  read -r -p "Continue? [y/N] " answer
  [ "$answer" = y ] || [ "$answer" = Y ] || die "stopped; nothing was changed"
  gh api -X PATCH "repos/$slug" -F allow_auto_merge=true --jq '"auto-merge: \(.allow_auto_merge)"'
  set_variable "$slug" L10N_MAINTAINERS "$maintainers"
  put_ruleset "$slug" main "$app"
  if [ -n "$app" ]; then put_ruleset "$slug" branches "$app"; fi
}

case "${1:-}" in
  doctor) doctor ;;
  translate) shift; translate "$@" ;;
  record) record ;;
  protect) protect ;;
  *) sed -n '2,23p' "${BASH_SOURCE[0]}" | sed 's/^# \{0,1\}//'; exit 1 ;;
esac
