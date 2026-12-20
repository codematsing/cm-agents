#!/usr/bin/env bash
# Copy cm-agents issue forms, the PR template and starter files into a project.
# Usage: scripts/sync-templates.sh /path/to/project
# Issue forms and the PR template are overwritten. Starter files (AGENTS.md,
# SECURITY.md, .pre-commit-config.yaml) are copied only if the project has none.
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
target="${1:?usage: sync-templates.sh /path/to/project}"
mkdir -p "$target/.github/ISSUE_TEMPLATE"
cp "$here"/templates/ISSUE_TEMPLATE/*.yml "$target/.github/ISSUE_TEMPLATE/"
cp "$here/templates/PULL_REQUEST_TEMPLATE.md" "$target/.github/PULL_REQUEST_TEMPLATE.md"

copy_if_missing() {
  local src="$1" dest="$2"
  if [[ -f "$dest" ]]; then
    echo "Kept existing $dest (compare with $src)"
  else
    cp "$src" "$dest"
    echo "Added $dest"
  fi
}
copy_if_missing "$here/templates/AGENTS.md" "$target/AGENTS.md"
copy_if_missing "$here/templates/SECURITY.md" "$target/SECURITY.md"
copy_if_missing "$here/templates/pre-commit-config.yaml" "$target/.pre-commit-config.yaml"

echo "Synced templates into $target."
echo "Remove old .md issue templates if they duplicate the new forms, and set the office-request label to one the project uses."
