#!/usr/bin/env bash
# Print the project's root AGENTS.md so Claude starts every session with it.
set -euo pipefail
root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
if [[ -f "$root/AGENTS.md" ]]; then
  echo "Project rules from AGENTS.md:"
  cat "$root/AGENTS.md"
fi
