#!/usr/bin/env bash
# Builds dist/<skill>.zip for each skill, for upload at claude.ai (Settings > Capabilities > Skills).
set -euo pipefail
root="$(cd "$(dirname "$0")/.." && pwd)"
"$root/scripts/sync-shared.sh"
mkdir -p "$root/dist"
for skill in "$root"/skills/*/; do
  name="$(basename "$skill")"
  rm -f "$root/dist/$name.zip"
  (cd "$root/skills" && zip -qr "$root/dist/$name.zip" "$name")
  echo "built dist/$name.zip"
done
