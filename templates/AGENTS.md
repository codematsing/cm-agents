# AGENTS.md

<!-- Starter from cm-agents. Keep it dense: bullets, no prose. See cm-agents plugin/rules/agents-md-guide.md. -->

## Project
- What this project is, in one line.
- Stack: Django <version>, Python <version>, Postgres, Redis, Celery.

## Conventions
- Framework classes to reuse: <list base views, forms, models, mixins>.
- Naming: <link to coding guidelines>.
- Lint: ruff (Python), djlint (templates). Type hints on every new or changed function.
- Commits: `#<issue>: <issue title>`. Branches: `feature/<issue>-<name>`, `bug/<issue>-<name>`.

## Rules for agents
- Follow cm-agents `plugin/rules/agent-guardrails.md`.
- <project-specific stop-and-ask rules>

## Key files
- <path> — <why it matters>

## Per-app AGENTS.md
- <app>/AGENTS.md — <what it covers>
