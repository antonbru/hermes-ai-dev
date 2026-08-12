#!/usr/bin/env bash
# Install hermes-ai-dev skills into ~/.hermes/skills/
set -euo pipefail

HERE="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
DEST="${HERMES_HOME:-$HOME/.hermes}/skills"

mkdir -p "$DEST"

for skill in user-spec-planning evidence-gated-review proportional-execution project-knowledge; do
  if [ -d "$HERE/../skills/$skill" ]; then
    cp -r "$HERE/../skills/$skill" "$DEST/"
    echo "Installed: $skill → $DEST/$skill"
  else
    echo "WARN: skill $skill not found, skipping"
  fi
done

echo ""
echo "Done. Skills are available after restarting the Hermes session."
echo "Try: «спланируй фичу X» → user-spec-planning"
