#!/usr/bin/env bash
# Link every skill in ./skills into the folders agents read skills from.
# One copy lives here; ~/.agents/skills (Codex and other agents) and
# ~/.claude/skills (Claude Code) point at it. Safe to rerun after adding a skill.
set -euo pipefail

repo="$(cd "$(dirname "$0")" && pwd)"
backup="$HOME/.agents/.cstack-backup/$(date +%Y%m%d-%H%M%S)"
targets=("$HOME/.agents/skills" "$HOME/.claude/skills")

for skill_dir in "$repo"/skills/*/; do
  name="$(basename "$skill_dir")"
  for target in "${targets[@]}"; do
    mkdir -p "$target"
    link="$target/$name"
    if [ -L "$link" ] && [ "$(readlink "$link")" = "${skill_dir%/}" ]; then
      continue
    fi
    if [ -e "$link" ] || [ -L "$link" ]; then
      mkdir -p "$backup/$(basename "$target")"
      mv "$link" "$backup/$(basename "$target")/$name"
      echo "backed up $link"
    fi
    ln -s "${skill_dir%/}" "$link"
    echo "linked $link -> ${skill_dir%/}"
  done
done
