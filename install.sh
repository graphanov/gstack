#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
SKILLS_ROOT="$REPO_ROOT/skills"

if [ ! -d "$SKILLS_ROOT" ]; then
  echo "No skills directory found at $SKILLS_ROOT" >&2
  exit 1
fi

TARGETS=(
  "$HOME/.gemini/config/skills"
  "$HOME/.agents/skills"
  "$HOME/.codex/skills"
  "$HOME/.claude/skills"
)

count=0
for skill_dir in "$SKILLS_ROOT"/*/; do
  [ -d "$skill_dir" ] || continue
  skill_name="$(basename "$skill_dir")"
  skill_path="${skill_dir%/}"
  count=$((count + 1))

  for target_dir in "${TARGETS[@]}"; do
    mkdir -p "$target_dir"
    dest="$target_dir/$skill_name"
    if [ -L "$dest" ] || [ -e "$dest" ]; then
      rm -rf "$dest"
    fi
    ln -s "$skill_path" "$dest"
    echo "LINKED: $dest -> $skill_path"
  done
done

echo "Installed $count gstack skill(s) across ${#TARGETS[@]} global agent skill directories."
