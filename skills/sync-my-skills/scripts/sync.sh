#!/usr/bin/env bash
# Copy skills and Pi config into the my_skills backup folder.
# Usage: sync.sh [--dry-run]
# Override the backup folder with MY_SKILLS_DIR.
set -euo pipefail

BACKUP="${MY_SKILLS_DIR:-$HOME/Documents/personal/my_skills}"
SKILLS_SRC="$HOME/.agents/skills"
PI_SRC="$HOME/.pi/agent"
DRY=""
[[ "${1:-}" == "--dry-run" ]] && DRY="--dry-run"

die() { echo "ERROR: $*" >&2; exit 1; }

[[ -d "$BACKUP" ]] || die "backup folder not found: $BACKUP"
# Guard: never mirror an empty source, or --delete would wipe the backup.
[[ -d "$SKILLS_SRC" && -n "$(ls -A "$SKILLS_SRC")" ]] \
  || die "$SKILLS_SRC is missing or empty. Restore first (see README.md)."
[[ -f "$PI_SRC/settings.json" ]] \
  || die "$PI_SRC/settings.json not found. Restore first (see README.md)."

RSYNC=(rsync -a --copy-links --itemize-changes $DRY --exclude .DS_Store)

echo "== skills -> $BACKUP/skills"
mkdir -p "$BACKUP/skills" "$BACKUP/pi-agent"
"${RSYNC[@]}" --delete "$SKILLS_SRC/" "$BACKUP/skills/"
"${RSYNC[@]}" "$HOME/.agents/.skill-lock.json" "$BACKUP/skills-lock.json"

echo "== pi config -> $BACKUP/pi-agent"
for f in settings.json models.json; do
  [[ -f "$PI_SRC/$f" ]] && "${RSYNC[@]}" "$PI_SRC/$f" "$BACKUP/pi-agent/$f"
done
[[ -f "$PI_SRC/npm/package.json" ]] && mkdir -p "$BACKUP/pi-agent/npm" \
  && "${RSYNC[@]}" "$PI_SRC/npm/package.json" "$BACKUP/pi-agent/npm/package.json"
for d in agents prompts extensions; do
  [[ -d "$PI_SRC/$d" ]] && "${RSYNC[@]}" --delete "$PI_SRC/$d/" "$BACKUP/pi-agent/$d/"
done

# AGENTS.md and APPEND_SYSTEM.md live at the backup root.
# Copy only when the Pi file is not already a symlink to the backup.
for f in AGENTS.md APPEND_SYSTEM.md; do
  if [[ -f "$PI_SRC/$f" && ! -L "$PI_SRC/$f" ]]; then
    "${RSYNC[@]}" "$PI_SRC/$f" "$BACKUP/$f"
  fi
done

if [[ -n "$DRY" ]]; then
  echo "== done (dry run, nothing copied)"
  exit 0
fi

# Commit and push to GitHub when the backup folder is a git repo.
if git -C "$BACKUP" rev-parse --is-inside-work-tree >/dev/null 2>&1; then
  echo "== git"
  git -C "$BACKUP" add -A
  if git -C "$BACKUP" diff --cached --quiet; then
    echo "no changes to commit"
  else
    git -C "$BACKUP" commit -q -m "Sync skills and Pi config ($(date '+%Y-%m-%d %H:%M'))"
    git -C "$BACKUP" --no-pager log --oneline -1
  fi
  git -C "$BACKUP" push -q || die "git push failed. The local commit is safe. Fix the error, then run: git -C $BACKUP push"
  echo "pushed to $(git -C "$BACKUP" remote get-url origin)"
fi

echo "== done"
