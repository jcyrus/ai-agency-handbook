#!/usr/bin/env bash
# Checks the handbook's links, navigation, skills and model references.
# Works with the Bash 3.2 that ships with macOS.

set -euo pipefail

SCRIPT_DIR="$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd -P)"
cd "$SCRIPT_DIR/.."

MAX_AGE_DAYS=60
FAILED=0

ok() { printf '[OK] %s\n' "$1"; }
warn() { printf '[WARN] %s\n' "$1"; }
fail() {
  printf '[FAIL] %s\n' "$1" >&2
  FAILED=1
}

if [ "${1:-}" = "--help" ]; then
  cat <<'EOF'
Usage:
  bash scripts/validate.sh

Fails when:
  - a relative link points to a missing file
  - a page is missing from SUMMARY.md
  - a skill breaks the Agent Skills format, or a subagent has no name or description
  - AGENTS.md is 200 lines or longer
  - a model version is named outside the pages allowed to do so
  - unfinished text is left outside templates/

Warns when handbook/models.md was last checked more than 60 days ago.
EOF
  exit 0
fi

# Tracked files plus new ones that aren't ignored.
FILES="$(git ls-files --cached --others --exclude-standard | sort -u | while IFS= read -r f; do
  if [ -f "$f" ]; then printf '%s\n' "$f"; fi
done)"
PAGES="$(printf '%s\n' "$FILES" | grep '\.md$')"

# Prints the relative link targets in a page, ignoring code.
# shellcheck disable=SC2016 # the backticks are literal
links_in() {
  awk '/^[[:space:]>]*```/ { fence = !fence; next } !fence' "$1" |
    sed 's/`[^`]*`//g' |
    grep -oE '\]\([^)]+\)' |
    sed -E 's/^\]\(//; s/\)$//; s/#.*$//' |
    grep -vE '^(https?:|mailto:|$)' || true
}

# --- Links ---
before=$FAILED
while IFS= read -r page; do
  dir="$(dirname "$page")"
  while IFS= read -r link; do
    [ -n "$link" ] || continue
    [ -e "$dir/$link" ] || fail "$page: broken link to $link"
  done <<<"$(links_in "$page")"
done <<<"$PAGES"
[ "$FAILED" -ne "$before" ] || ok "Links resolve"

# --- Navigation ---
before=$FAILED
LISTED="$(links_in SUMMARY.md)"
while IFS= read -r page; do
  case "$page" in
    SUMMARY.md | AGENTS.md | CLAUDE.md) continue ;;
  esac
  grep -Fxq -- "$page" <<<"$LISTED" || fail "$page: not listed in SUMMARY.md"
done <<<"$PAGES"
[ "$FAILED" -ne "$before" ] || ok "Every page is in SUMMARY.md"

# --- Skills and subagents ---
frontmatter() {
  awk 'NR == 1 { if ($0 != "---") exit; next } $0 == "---" { exit } { print }' "$1"
}

field() {
  frontmatter "$1" | sed -n "s/^$2:[[:space:]]*//p" | head -n 1
}

before=$FAILED
for dir in skills/*/; do
  dir="${dir%/}"
  file="$dir/SKILL.md"
  if [ ! -f "$file" ]; then
    fail "$dir: no SKILL.md"
    continue
  fi
  name="$(field "$file" name)"
  description="$(field "$file" description)"
  [ "$name" = "$(basename "$dir")" ] || fail "$file: name '$name' doesn't match its folder"
  [[ "$name" =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]] || fail "$file: name may use only lowercase letters, numbers and single hyphens"
  [ "${#name}" -le 64 ] || fail "$file: name is longer than 64 characters"
  [ -n "$description" ] || fail "$file: description is empty"
  [ "${#description}" -le 1024 ] || fail "$file: description is longer than 1024 characters"
  case "$description" in
    '>'* | '|'*) fail "$file: write the description on one line" ;;
    [\"\']*) ;;
    *': '*) fail "$file: quote the description, because it contains a colon and a space" ;;
  esac
  [ "$(wc -l <"$file")" -lt 500 ] || fail "$file: 500 lines or longer"
  extra="$(frontmatter "$file" | grep -oE '^[A-Za-z_-]+:' |
    grep -vE '^(name|description|license|compatibility|metadata|allowed-tools):$' | tr '\n' ' ' || true)"
  [ -z "$extra" ] || fail "$file: fields outside the shared format: $extra"
done
for file in subagents/*.md; do
  [ "$(field "$file" name)" = "$(basename "$file" .md)" ] || fail "$file: name doesn't match the file name"
  [ -n "$(field "$file" description)" ] || fail "$file: description is empty"
done
[ "$FAILED" -ne "$before" ] || ok "Skills and subagents are well formed"

# --- AGENTS.md ---
if [ ! -f AGENTS.md ]; then
  fail "AGENTS.md is missing"
elif [ "$(wc -l <AGENTS.md)" -ge 200 ]; then
  fail "AGENTS.md is 200 lines or longer"
else
  ok "AGENTS.md is under 200 lines"
fi

# --- Model versions and unfinished text ---
MODELS='(Opus|Sonnet|Haiku|Fable|Mythos)[ -][0-9]|claude-[a-z]+-[0-9]|GPT-[0-9]|Gemini[ -]([0-9]|Helium)'
UNFINISHED='(^|[^[:alnum:]_])(TODO|TBD|FIXME)([^[:alnum:]_]|$)|\{\{'

before=$FAILED
while IFS= read -r file; do
  case "$file" in
    scripts/validate.sh | LICENSE) continue ;;
  esac
  # evals/README.md records which model produced each result.
  case "$file" in
    handbook/models.md | CHANGELOG.md | evals/README.md) ;;
    *)
      if hits="$(grep -niE "$MODELS" "$file")"; then
        fail "$file: model version belongs in handbook/models.md: $(head -n 1 <<<"$hits")"
      fi
      ;;
  esac
  case "$file" in
    templates/*) ;;
    # GitHub Actions expressions use double braces.
    .github/*) ;;
    *)
      if hits="$(grep -nE "$UNFINISHED" "$file")"; then
        fail "$file: unfinished text: $(head -n 1 <<<"$hits")"
      fi
      ;;
  esac
done <<<"$FILES"
[ "$FAILED" -ne "$before" ] || ok "Model versions are in one place and no unfinished text remains"

# --- Age of the models page ---
to_epoch() {
  date -j -f '%Y-%m-%d' "$1" +%s 2>/dev/null || date -d "$1" +%s 2>/dev/null
}

checked="$(sed -nE 's/^Last checked: ([0-9]{4}-[0-9]{2}-[0-9]{2})$/\1/p' handbook/models.md | head -n 1)"
if [ -z "$checked" ] || ! then_s="$(to_epoch "$checked")"; then
  fail "handbook/models.md: needs a line like 'Last checked: 2026-01-31'"
else
  age=$((($(date +%s) - then_s) / 86400))
  if [ "$age" -gt "$MAX_AGE_DAYS" ]; then
    warn "handbook/models.md was last checked $age days ago. Follow its update steps."
  else
    ok "Models page was checked within $MAX_AGE_DAYS days"
  fi
fi

if [ "$FAILED" -ne 0 ]; then
  printf '\nValidation failed.\n' >&2
  exit 1
fi
printf '\nAll checks passed.\n'
