#!/usr/bin/env bash
# Before Claude edits a file, show the AGENTS.md in that file's directory, if any.
set -euo pipefail
input="$(cat)"
file="$(printf '%s' "$input" | python3 -c 'import json,sys; print(json.load(sys.stdin).get("tool_input",{}).get("file_path",""))')"
[[ -z "$file" ]] && exit 0
dir="$(dirname "$file")"
root="${CLAUDE_PROJECT_DIR:-$(pwd)}"
if [[ -f "$dir/AGENTS.md" && "$dir" != "$root" ]]; then
  echo "Rules for $dir (AGENTS.md):"
  cat "$dir/AGENTS.md"
fi
exit 0
