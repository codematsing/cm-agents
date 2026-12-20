# cm-agents

Open-source agentic development tooling for Django projects: Claude Code skills, hooks, review rules, git hooks and issue templates. Projects pin a version tag of this repo and add their own project-specific rules on top.

This repo holds tooling only. It contains no application code, server details, hostnames, credentials or user data, and must never.

## What's inside

| Path | What it is |
| --- | --- |
| `plugin/` | Claude Code plugin: skills (`/commit`, `/review`, `/create-issue`, `/plan-issue`) and Claude Code hooks |
| `rules/` | Base rules the skills read: review checklist, commit format, agent guardrails, AGENTS.md guide |
| `templates/` | GitHub issue forms, PR template and an `AGENTS.md` starter, copied into each project |
| `git-hooks/` | `commit-msg`, `prepare-commit-msg` and `pre-push` hooks, usable from pre-commit |
| `.github/workflows/review.yml` | Reusable workflow that runs the review score on a pull request |
| `scripts/` | Helper scripts, such as syncing templates into a project |

## Use it in a project

### 1. Install the Claude Code plugin

```
/plugin marketplace add codematsing/cm-agents
/plugin install cm-agents@cm-agents
```

Or commit it to the project's `.claude/settings.json` so every developer gets it:

```json
{
  "extraKnownMarketplaces": {
    "cm-agents": { "source": { "source": "github", "repo": "codematsing/cm-agents" } }
  },
  "enabledPlugins": { "cm-agents@cm-agents": true }
}
```

### 2. Add the git hooks through pre-commit

```yaml
# .pre-commit-config.yaml
repos:
  - repo: https://github.com/codematsing/cm-agents
    rev: v0.1.0
    hooks:
      - id: cm-commit-msg
      - id: cm-prepare-commit-msg
      - id: cm-pre-push-review
```

Then run `pre-commit install --hook-type commit-msg --hook-type prepare-commit-msg --hook-type pre-push`.

### 3. Call the review workflow from CI

```yaml
jobs:
  review:
    uses: codematsing/cm-agents/.github/workflows/review.yml@v0.1.0
    secrets:
      ANTHROPIC_API_KEY: ${{ secrets.ANTHROPIC_API_KEY }}
```

### 4. Copy the templates

```
scripts/sync-templates.sh /path/to/project
```

### 5. Add project rules

Each project keeps its own `AGENTS.md` files and a `docs/review-checklist.rst` (or `.md`) listing its framework classes, naming rules and domain rules. The skills read the project rules first; they win over the base rules here.

## Versioning

SemVer tags (`v0.1.0`). The version bump comes from the labels on the issues in the release: `breaking` is major, `enhancement` is minor, `bug` / `quick fix` / `incident` is patch. See `CHANGELOG.md`.

## Licence

MIT. See `LICENSE`.
