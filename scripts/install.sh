#!/usr/bin/env bash
# Installs the handbook's skills (and Claude Code subagents) into a project or
# the user's home folder. Works with the Bash 3.2 that ships with macOS.

set -euo pipefail

SCRIPT_DIR="$(CDPATH='' cd -- "$(dirname -- "$0")" && pwd -P)"
REPO_ROOT="$(CDPATH='' cd -- "$SCRIPT_DIR/.." && pwd -P)"

ok() { printf '[OK] %s\n' "$1"; }
info() { printf '[..] %s\n' "$1"; }
error() { printf '[ERROR] %s\n' "$1" >&2; }

usage() {
  cat <<'EOF'
Usage:
  bash scripts/install.sh --project <path> [options]
  bash scripts/install.sh --user [options]

Where to install (choose one):
  --project <path>   An existing project folder
  --user             Your home folder, for every project

Options:
  --skill <name>     Install one skill only, without subagents
  --tool <name>      claude, codex, agy or all (default: all)
  --dry-run          Show what would happen and change nothing
  --force            Replace files that differ, after moving them to a backup
  --help             Show this message

Codex and Antigravity read .agents/skills. Claude Code reads .claude/skills, so
with --tool all it gets links to the shared copy. Subagents are for Claude Code.
EOF
}

die_usage() {
  error "$1"
  usage >&2
  exit 2
}

TARGET=""
SCOPE=""
SKILL=""
TOOL="all"
DRY_RUN=0
FORCE=0

while [ "$#" -gt 0 ]; do
  case "$1" in
    --project)
      [ -n "${2:-}" ] || die_usage "--project needs a path"
      [ -z "$SCOPE" ] || die_usage "Choose either --project or --user"
      SCOPE="project"
      TARGET="$2"
      shift 2
      ;;
    --user)
      [ -z "$SCOPE" ] || die_usage "Choose either --project or --user"
      SCOPE="user"
      TARGET="$HOME"
      shift
      ;;
    --skill)
      [ -n "${2:-}" ] || die_usage "--skill needs a name"
      SKILL="$2"
      shift 2
      ;;
    --tool)
      [ -n "${2:-}" ] || die_usage "--tool needs a name"
      TOOL="$2"
      shift 2
      ;;
    --dry-run) DRY_RUN=1; shift ;;
    --force) FORCE=1; shift ;;
    --help) usage; exit 0 ;;
    *) die_usage "Unknown argument: $1" ;;
  esac
done

[ -n "$SCOPE" ] || die_usage "Choose --project <path> or --user"

case "$TOOL" in
  claude | codex | agy | all) ;;
  *) die_usage "Unknown tool: $TOOL" ;;
esac

if [ ! -d "$TARGET" ]; then
  error "Folder not found: $TARGET"
  exit 1
fi
TARGET="$(CDPATH='' cd -- "$TARGET" && pwd -P)"

case "$TARGET/" in
  "$REPO_ROOT"/*)
    error "That is the handbook itself. Choose the project you want to install into."
    exit 1
    ;;
esac

# The name becomes part of a path, so accept only a plain skill name.
case "$SKILL" in
  *[!a-z0-9-]*)
    error "Not a valid skill name: $SKILL"
    exit 1
    ;;
esac
if [ -n "$SKILL" ] && [ ! -f "$REPO_ROOT/skills/$SKILL/SKILL.md" ]; then
  error "No skill named $SKILL. Available:"
  for dir in "$REPO_ROOT"/skills/*/; do
    printf '  %s\n' "$(basename "$dir")" >&2
  done
  exit 1
fi

SHARED="$TARGET/.agents/skills"
CLAUDE_SKILLS="$TARGET/.claude/skills"
CLAUDE_AGENTS="$TARGET/.claude/agents"
BACKUP="$TARGET/.handbook-backup/$(date +%Y%m%d-%H%M%S)-$$"

CONFLICTS=0
PHASE="check"

exists() { [ -e "$1" ] || [ -L "$1" ]; }

same() { diff -r "$1" "$2" >/dev/null 2>&1; }

# place <source> <destination> <link target, or empty to copy>
place() {
  src="$1"
  dest="$2"
  link="$3"
  label="${dest#"$TARGET"/}"

  if exists "$dest" && same "$src" "$dest"; then
    if [ "$PHASE" = "apply" ]; then ok "Up to date: $label"; fi
    return 0
  fi

  if [ "$PHASE" = "check" ]; then
    if exists "$dest" && [ "$FORCE" -eq 0 ]; then
      error "Already exists and differs: $label"
      CONFLICTS=$((CONFLICTS + 1))
    fi
    return 0
  fi

  if exists "$dest"; then
    if [ "$DRY_RUN" -eq 1 ]; then
      info "Would back up and replace: $label"
      return 0
    fi
    mkdir -p "$BACKUP/$(dirname "$label")"
    mv "$dest" "$BACKUP/$label"
    info "Backed up to ${BACKUP#"$TARGET"/}/$label"
  elif [ "$DRY_RUN" -eq 1 ]; then
    if [ -n "$link" ]; then info "Would link: $label"; else info "Would copy: $label"; fi
    return 0
  fi

  mkdir -p "$(dirname "$dest")"
  # If .claude/skills is itself a link to .agents/skills, the copy is already there.
  if [ -n "$link" ] && exists "$dest"; then
    ok "Up to date: $label"
  elif [ -n "$link" ]; then
    ln -s "$link" "$dest"
    ok "Linked: $label"
  else
    cp -R "$src" "$dest"
    ok "Copied: $label"
  fi
}

run() {
  for dir in "$REPO_ROOT"/skills/*/; do
    dir="${dir%/}"
    name="$(basename "$dir")"
    if [ -n "$SKILL" ] && [ "$SKILL" != "$name" ]; then continue; fi
    case "$TOOL" in
      codex | agy) place "$dir" "$SHARED/$name" "" ;;
      claude) place "$dir" "$CLAUDE_SKILLS/$name" "" ;;
      all)
        place "$dir" "$SHARED/$name" ""
        place "$dir" "$CLAUDE_SKILLS/$name" "../../.agents/skills/$name"
        ;;
    esac
  done

  if [ -z "$SKILL" ]; then
    case "$TOOL" in
      claude | all)
        for file in "$REPO_ROOT"/subagents/*.md; do
          place "$file" "$CLAUDE_AGENTS/$(basename "$file")" ""
        done
        ;;
    esac
  fi
}

run
if [ "$CONFLICTS" -gt 0 ]; then
  error "Nothing was changed. Review the files above, or use --force to back them up and replace them."
  exit 1
fi

PHASE="apply"
run

if [ "$DRY_RUN" -eq 1 ]; then
  info "Dry run: nothing was changed."
else
  ok "Done. Start a new agent session in $TARGET to load the skills."
fi
