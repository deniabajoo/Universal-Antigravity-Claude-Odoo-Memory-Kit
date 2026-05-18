#!/usr/bin/env bash
set -euo pipefail

if [[ $# -lt 3 ]]; then
  cat <<'EOF'
Usage:
  bash scripts/memory-append.sh /path/to/project DECISIONS.md "Entry title" "Entry body"

Example:
  bash scripts/memory-append.sh . COMMANDS.md "Run tests" "Use npm test for unit tests."
EOF
  exit 1
fi

PROJECT_ROOT="$1"
FILE="$2"
TITLE="$3"
BODY="${4:-}"
TARGET="$PROJECT_ROOT/.agents/memory/$FILE"
mkdir -p "$(dirname "$TARGET")"
DATE="$(date +%F)"
{
  echo
  echo "## $DATE - $TITLE"
  echo
  echo "$BODY"
} >> "$TARGET"

echo "Appended memory to $TARGET"
