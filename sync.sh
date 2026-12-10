#!/usr/bin/env bash
# Sync skills and global instructions from this repo to every agent's own folder.
#
#   ./sync.sh            link everything (symlinks, edits show up everywhere at once)
#   ./sync.sh --copy     copy instead of link (for a tool that does not follow symlinks)
#   ./sync.sh --dry-run  show what would happen, change nothing
#
# Without a local copy of the repo:
#   tmp=$(mktemp -d) && git clone -q --depth 1 https://github.com/TijsDeMulWeb/ai-skills "$tmp" \
#     && "$tmp/sync.sh" --copy && rm -rf "$tmp"
#
# Re-run after adding, renaming or removing a skill. Editing an existing skill needs no re-run
# in link mode.
#
# Safety: the script only creates, replaces or removes things it made itself (symlinks pointing
# into this repo, or copies marked with .synced-from-config). A real file or folder with the
# same name is left alone and reported.

set -euo pipefail

SRC="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
SKILLS_SRC="$SRC/skills"
MARKER=".synced-from-config"

# Where each agent looks for personal skills. Add or remove lines here.
SKILL_TARGETS=(
  "$HOME/.claude/skills"   # Claude Code
  "$HOME/.agents/skills"   # Codex (current location), also Cursor, Gemini CLI, OpenCode
  "$HOME/.codex/skills"    # Codex (older location)
  # "$HOME/.t3/skills"     # T3 Code runs on Claude Code or Codex and uses their skills; enable only if needed
)

# Where each agent looks for global instructions: "target file".
INSTRUCTION_TARGETS=(
  "$HOME/.claude/CLAUDE.md"
  "$HOME/.codex/AGENTS.md"
)

MODE="link"
DRY=0
for arg in "$@"; do
  case "$arg" in
    --copy) MODE="copy" ;;
    --dry-run) DRY=1 ;;
    -h|--help) sed -n '2,17p' "$0"; exit 0 ;;
    *) echo "Unknown option: $arg" >&2; exit 1 ;;
  esac
done

linked=0; copied=0; removed=0; skipped=0

run() {
  if [ "$DRY" -eq 1 ]; then echo "  would: $*"; else "$@"; fi
}

warn() { echo "  skip: $*"; skipped=$((skipped + 1)); }

# A path is ours if it is a symlink into this repo, or a copy carrying our marker.
is_ours() {
  local p="$1"
  # A broken link points nowhere, so replacing it loses nothing (for example after moving this repo).
  if [ -L "$p" ] && [ ! -e "$p" ]; then return 0; fi
  if [ -L "$p" ]; then
    case "$(readlink "$p")" in "$SRC"/*) return 0 ;; esac
    # Also ours if it resolves to the same place as a skill in this repo.
    local name; name="$(basename "$p")"
    [ -e "$SKILLS_SRC/$name" ] && [ "$(cd "$p" 2>/dev/null && pwd -P)" = "$(cd "$SKILLS_SRC/$name" && pwd -P)" ] && return 0
    return 1
  fi
  [ -d "$p" ] && [ -f "$p/$MARKER" ]
}

place() { # place <source path> <target path>
  local from="$1" to="$2"
  if [ -e "$to" ] || [ -L "$to" ]; then
    if ! is_ours "$to"; then
      warn "$to exists and is not managed by this script"
      return
    fi
    if [ "$MODE" = "link" ] && [ -L "$to" ] && [ "$(readlink "$to")" = "$from" ]; then
      return # already correct
    fi
    run rm -rf "$to"
  fi
  if [ "$MODE" = "link" ]; then
    run ln -s "$from" "$to"
    linked=$((linked + 1))
  else
    run cp -RL "$from" "$to"
    [ -d "$from" ] && run touch "$to/$MARKER"
    copied=$((copied + 1))
  fi
}

# Skills: every folder in skills/ that holds a SKILL.md, following symlinks to their real place.
skills=()
for dir in "$SKILLS_SRC"/*/; do
  dir="${dir%/}"
  [ -f "$dir/SKILL.md" ] || continue
  skills+=("$(basename "$dir")")
done

for target in "${SKILL_TARGETS[@]}"; do
  echo "$target"

  # Never sync a folder into itself (for example when ~/.claude is a link to this repo).
  if [ -d "$target" ] && [ "$(cd "$target" && pwd -P)" = "$SKILLS_SRC" ]; then
    echo "  skip: this is the repo's own skills folder"
    continue
  fi

  # A skills folder that is itself a broken link (for example to a deleted repo) becomes a real folder.
  if [ -L "$target" ] && [ ! -e "$target" ]; then
    run rm "$target"
    echo "  replaced broken link with a folder"
  fi
  [ -d "$target" ] || run mkdir -p "$target"

  for name in "${skills[@]}"; do
    from="$(cd "$SKILLS_SRC/$name" && pwd -P)"
    place "$from" "$target/$name"
  done

  # Remove what we placed earlier for skills that no longer exist here.
  if [ -d "$target" ]; then
    for entry in "$target"/* ; do
      [ -e "$entry" ] || [ -L "$entry" ] || continue
      name="$(basename "$entry")"
      [ -f "$SKILLS_SRC/$name/SKILL.md" ] && continue
      if [ -L "$entry" ] && [ ! -e "$entry" ]; then
        case "$(readlink "$entry")" in
          */skills/*) run rm "$entry"; removed=$((removed + 1)); echo "  removed broken link: $name" ;;
        esac
      elif [ -d "$entry" ] && [ -f "$entry/$MARKER" ]; then
        run rm -rf "$entry"; removed=$((removed + 1)); echo "  removed stale: $name"
      fi
    done
  fi
done

# Global instructions.
for target in "${INSTRUCTION_TARGETS[@]}"; do
  echo "$target"
  if [ -d "$(dirname "$target")" ] && [ "$(cd "$(dirname "$target")" && pwd -P)" = "$SRC" ]; then
    # The agent's folder is this repo (for example ~/.claude links here): a relative link inside the repo.
    name="$(basename "$target")"
    if [ "$name" = "AGENTS.md" ]; then echo "  skip: this is the repo's own AGENTS.md"; continue; fi
    if [ -L "$SRC/$name" ] && [ "$(readlink "$SRC/$name")" = "AGENTS.md" ]; then continue; fi
    if [ -e "$SRC/$name" ] && [ ! -L "$SRC/$name" ]; then warn "$SRC/$name exists as a real file"; continue; fi
    (cd "$SRC" && run ln -sfn AGENTS.md "$name")
    linked=$((linked + 1))
    continue
  fi
  run mkdir -p "$(dirname "$target")"
  if [ -e "$target" ] && [ ! -L "$target" ]; then
    if [ "$MODE" = "link" ]; then
      backup="$target.backup-$(date +%Y%m%d%H%M%S)"
      run mv "$target" "$backup"
      echo "  moved existing file to $backup"
    elif ! grep -q "synced from" "$target" 2>/dev/null; then
      backup="$target.backup-$(date +%Y%m%d%H%M%S)"
      run mv "$target" "$backup"
      echo "  moved existing file to $backup"
    fi
  fi
  if [ "$MODE" = "link" ]; then
    if [ -L "$target" ] && [ "$(readlink "$target")" = "$SRC/AGENTS.md" ]; then continue; fi
    run ln -sfn "$SRC/AGENTS.md" "$target"
    linked=$((linked + 1))
  else
    run rm -f "$target"
    if [ "$DRY" -eq 1 ]; then echo "  would: copy AGENTS.md to $target"; else
      origin="$(git -C "$SRC" remote get-url origin 2>/dev/null || echo "$SRC")"
      { cat "$SRC/AGENTS.md"; printf '\n<!-- synced from AGENTS.md in %s, edit it there -->\n' "$origin"; } > "$target"
    fi
    copied=$((copied + 1))
  fi
done

echo
[ "$DRY" -eq 1 ] && echo "Dry run, nothing changed."
echo "${#skills[@]} skills. Linked: $linked, copied: $copied, removed: $removed, skipped: $skipped."
