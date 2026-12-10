#!/usr/bin/env sh
# Installs the three skills for Claude Code.
# Usage: ./install.sh            (personal: ~/.claude/skills)
#        ./install.sh --project  (this project: ./.claude/skills)
set -e
DEST="$HOME/.claude/skills"
[ "$1" = "--project" ] && DEST="./.claude/skills"
mkdir -p "$DEST"
for s in project-opportunity-council decision-council socratic-reviewer; do
  rm -rf "$DEST/$s"
  cp -r "$(dirname "$0")/skills/$s" "$DEST/$s"
  echo "installed $s -> $DEST/$s"
done
