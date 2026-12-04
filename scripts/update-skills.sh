#!/usr/bin/env bash
set -euo pipefail
repo=$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)
cd "$repo"
if [[ -n $(git status --porcelain) ]]; then
  echo 'Stop: repository contains local changes. Review them first.' >&2
  exit 1
fi
git pull --ff-only
[[ -f "$repo/design-director/SKILL.md" ]] || { echo 'Missing Skill.' >&2; exit 1; }
for root in "$HOME/.claude/skills" "$HOME/.agents/skills"; do
  mkdir -p -- "$root"
  target="$root/design-director"
  if [[ -L "$target" ]]; then
    echo "Skipping symlink: $target. Check its target manually."
    continue
  fi
  if [[ -e "$target" ]]; then
    if [[ -d "$target" ]] && diff -qr -- "$repo/design-director" "$target" >/dev/null; then
      echo "Already current: $target"
      continue
    fi
    # Store backup outside the skill discovery path.
    backup_root="$HOME/.local/share/design-director/backups"
    mkdir -p -- "$backup_root"
    final_backup=$(mktemp -d "$backup_root/backup.XXXXXXXX")
    mv -- "$target" "$final_backup/design-director"
    echo "Previous installation preserved: $final_backup/design-director"
  fi
  cp -a -- "$repo/design-director" "$target"
  echo "Installed: $target"
done
echo 'Reopen your coding-agent session if needed. ChatGPT/Claude.ai uploads are not updated by this script.'
