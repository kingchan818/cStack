#!/usr/bin/env bash
# Restore project dependencies before touching any global links.
set -euo pipefail

cd "$(dirname "$0")"
npx --yes skills@1.12.1 install --frozen-lockfile --agent universal

# Only publish locked dependencies. Removed skills can still exist on disk.
skills=("$PWD"/skills/*)
locked=$(node -p "Object.keys(require('./skills-lock.json').skills).join('\n')")
while IFS= read -r name; do
  [[ -n "$name" ]] || continue
  if [[ "$name" == */* || -e "skills/$name" || ! -f ".agents/skills/$name/SKILL.md" ]]; then
    echo "Missing or conflicting dependency: $name" >&2
    exit 1
  fi
  skills+=("$PWD/.agents/skills/$name")
done <<< "$locked"

backup="$HOME/.agents/.cstack-backup/$(date +%Y%m%d-%H%M%S)-$$"
targets=("$HOME/.agents/skills" "$HOME/.claude/skills")

for skill_dir in "${skills[@]}"; do
  [[ -f "$skill_dir/SKILL.md" ]] || continue
  name="$(basename "$skill_dir")"
  for target in "${targets[@]}"; do
    mkdir -p "$target"
    link="$target/$name"
    if [ -L "$link" ] && [ "$(readlink "$link")" = "$skill_dir" ]; then
      continue
    fi
    if [ -e "$link" ] || [ -L "$link" ]; then
      dest="$backup/${target#"$HOME"/}"
      mkdir -p "$dest"
      mv "$link" "$dest/$name"
      echo "backed up $link to $dest/$name"
    fi
    ln -s "$skill_dir" "$link"
    echo "linked $link -> $skill_dir"
  done
done
