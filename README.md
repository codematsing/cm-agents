# cm-agents

Open-source agentic development tooling for Django projects: Claude Code skills, hooks, review rules, git hooks and issue templates. Projects pin a version tag of this repo and add their own project-specific rules on top.

This repo holds tooling only. It contains no application code, server details, hostnames, credentials or user data, and must never.

## What's inside

| Path | What it is |
| --- | --- |
| `plugin/skills/` | Claude Code skills (see below) |
| `plugin/rules/` | Base rules the skills read (see below). They live inside the plugin so they install with it |
| `plugin/hooks/` | Claude Code hooks: load `AGENTS.md`, lint edited files |
| `templates/` | GitHub issue forms, PR template, review comment, and starter `AGENTS.md`, `SECURITY.md` and `.pre-commit-config.yaml`, copied into each project |
| `git-hooks/` | `commit-msg`, `prepare-commit-msg` and `pre-push` hooks, usable from pre-commit |
| `.github/workflows/review.yml` | Reusable workflow that runs the review score on a pull request |
| `scripts/` | Helper scripts, such as syncing templates into a project |

## Skills

| Skill | For | What it does |
| --- | --- | --- |
| `/create-issue` | Anyone | Turns a rough request into a complete issue, with sub-issues for large features |
| `/plan-issue <n>` | Lead, lead developer | Turns a thin issue into an agent-ready plan |
| `/triage` | Lead, coordinator | Checks new issues and office requests, proposes labels, owner role and questions, flags overdue bugs |
| `/implement-issue <n>` | Developers | Plan, branch, build in small verified steps, review, commit and open a PR for one issue |
| `/review` | Everyone, CI | Scores a diff 0-100 and writes findings in the team's review style |
| `/commit` | Developers | Lint, tests, docs, review, then a `#<issue>: <title>` commit |

## Rules

| Rule | Covers |
| --- | --- |
| `review-checklist.md` | The review score: hard gates, severities, what each section checks |
| `review-style.md` | How findings are written: `**Minor · DRY**` headers, `(confirm)`, what to reuse, suggested shape |
| `principles.md` | SOLID, DRY, KISS, YAGNI and others, with Django examples and severities |
| `security.md` | Access control, injection, personal data (Philippine Data Privacy Act), files, settings, secrets, dependencies |
| `django-conventions.md` | Naming, where code goes, overriding order (models, forms, views), migrations, frontend |
| `testing.md` | What to test and how (pytest, factories, fixtures, permissions) |
| `definition-of-done.md` | One checklist for people and agents, including proof on the issue |
| `commit-format.md` | `#<issue>: <issue title>`, version labels, branches |
| `agent-guardrails.md` | What agents always do, when they stop and ask, what they never do |
| `agents-md-guide.md` | How to write `AGENTS.md` files |

Skills refer to rules as `${CLAUDE_PLUGIN_ROOT}/rules/<file>`, which Claude Code fills in with the installed plugin's path.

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

Then set the office-request form's label to one the project uses (for example `sao_requested`), and fill in the `<...>` parts of `SECURITY.md`.

### 5. Add project rules

Each project keeps its own `AGENTS.md` files and a `docs/review-checklist.rst` (or `.md`) listing its framework classes, naming rules and domain rules. The skills read the project rules first; they win over the base rules here.

## Recommended alongside

These public skill collections fit well with cm-agents. Install them separately; cm-agents does not copy them.

| Collection | Licence | Why |
| --- | --- | --- |
| [obra/superpowers](https://github.com/obra/superpowers) | MIT | Debugging, test-driven development and verification workflows |
| [trailofbits/skills](https://github.com/trailofbits/skills) | CC BY-SA 4.0 | Security review: differential review, insecure defaults, supply-chain risk |
| [anthropics/skills](https://github.com/anthropics/skills) | per skill | `skill-creator` for writing new skills, `webapp-testing` for Playwright checks |

## Versioning

SemVer tags (`v0.1.0`). The version bump comes from the labels on the issues in the release: `breaking` is major, `enhancement` is minor, `bug` / `quick fix` / `incident` is patch. See `CHANGELOG.md`.

## Licence

MIT. See `LICENSE`.
