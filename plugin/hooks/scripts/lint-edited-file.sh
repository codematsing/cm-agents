#!/usr/bin/env bash
# After Claude edits a file, lint and format it, and report remaining problems back to Claude.
set -uo pipefail
input="$(cat)"
file="$(printf '%s' "$input" | python3 -c 'import json,sys; print(json.load(sys.stdin).get("tool_input",{}).get("file_path",""))')"
[[ -z "$file" || ! -f "$file" ]] && exit 0
out=""
case "$file" in
  *.py)
    command -v ruff >/dev/null || exit 0
    ruff check --fix --quiet "$file" >/dev/null 2>&1
    ruff format --quiet "$file" >/dev/null 2>&1
    out="$(ruff check --quiet "$file" 2>&1)" ;;
  *.html)
    command -v djlint >/dev/null || exit 0
    djlint --reformat --quiet "$file" >/dev/null 2>&1
    out="$(djlint --lint --quiet "$file" 2>&1)" ;;
esac
if [[ -n "$out" ]]; then
  echo "Lint problems remain in $file:" >&2
  echo "$out" >&2
  exit 2   # exit 2 sends the message back to Claude
fi
exit 0
