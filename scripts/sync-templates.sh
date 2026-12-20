#!/usr/bin/env bash
# Copy cm-agents issue forms and the PR template into a project.
# Usage: scripts/sync-templates.sh /path/to/project
set -euo pipefail
here="$(cd "$(dirname "$0")/.." && pwd)"
target="${1:?usage: sync-templates.sh /path/to/project}"
mkdir -p "$target/.github/ISSUE_TEMPLATE"
cp "$here"/templates/ISSUE_TEMPLATE/*.yml "$target/.github/ISSUE_TEMPLATE/"
cp "$here/templates/PULL_REQUEST_TEMPLATE.md" "$target/.github/PULL_REQUEST_TEMPLATE.md"
if [[ ! -f "$target/AGENTS.md" ]]; then
  cp "$here/templates/AGENTS.md" "$target/AGENTS.md"
fi
echo "Synced templates into $target. Remove old .md issue templates if they duplicate the new forms."
