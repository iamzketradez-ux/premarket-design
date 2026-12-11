#!/usr/bin/env bash
# Copies shared/*.md into each skill's references/ so every skill is self-contained
# (required for claude.ai upload, where a skill can't read files outside its folder).
# shared/ is the source of truth: edit there, then run this.
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
for skill in "$root"/skills/*/; do
  mkdir -p "$skill/references"
  for f in "$root"/shared/*.md; do
    cp "$f" "$skill/references/$(basename "$f")"
  done
  echo "synced shared -> $(basename "$skill")"
done
