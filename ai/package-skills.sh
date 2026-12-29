#!/usr/bin/env bash
# Build uploadable copies of ai/skills for the Gemini and Grok apps, or for
# adding single skills to Claude. Writes ai/dist/<name>/ and ai/dist/<name>.zip.

set -euo pipefail

ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DIST="$ROOT/dist"

"$ROOT/validate-skills.sh"

rm -rf "$DIST"
mkdir -p "$DIST"

for skill in "$ROOT/skills"/*/; do
  name="$(basename "$skill")"
  cp -R "${skill%/}" "$DIST/$name"
  find "$DIST/$name" -name .DS_Store -delete
  (cd "$DIST" && zip -qr "$name.zip" "$name")
done

echo "wrote $DIST"
