#!/usr/bin/env bash
# Build uploadable copies of ai/skills for the Claude, Gemini and Grok apps.
#
# Writes ai/dist/<name>/ and ai/dist/<name>.zip. claude.ai rejects frontmatter
# keys outside the Agent Skills spec, so disable-model-invocation is dropped
# from the copies. The originals keep it.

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
  awk '
    /^---[[:space:]]*$/ { fences++ }
    fences == 1 && /^disable-model-invocation:/ { next }
    { print }
  ' "$skill/SKILL.md" > "$DIST/$name/SKILL.md"
  (cd "$DIST" && zip -qr "$name.zip" "$name")
done

echo "wrote $DIST"
