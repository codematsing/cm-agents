# Agent guardrails

Rules for any Claude agent working in a project that uses cm-agents. Project `AGENTS.md` files can add to these but not loosen them.

## Always
- Read the nearest `AGENTS.md` files and the project's review checklist before editing.
- Work on a feature, bug or hotfix branch named after the issue.
- Reuse the project's framework classes and patterns before writing new ones.
- Add type hints to every function you write or change.
- Run lint and the related tests before saying work is done, and report the results honestly.
- Keep each commit to one issue, in the `#<issue>: <issue title>` format.
- Update docs, `AGENTS.md` and Mermaid diagrams when behaviour or flows change.

## Stop and ask
- The issue has open questions, or the acceptance criteria are unclear.
- The change needs a model or migration change the issue's plan doesn't mention.
- A fix needs changes outside the issue's affected areas.
- A rule in the review checklist seems wrong for this case.
- Tests fail for reasons unrelated to your change.

## Never
- Push to `main`, a `release/*` branch or a tag, or trigger a production deploy.
- Edit or delete migrations that are already in a release tag.
- Skip hooks (`--no-verify`), disable or skip tests, or lower coverage to get green.
- Commit secrets, `.env` files, credentials, hostnames or real personal data.
- Weaken permission checks, auditing or encryption helpers.
- Refactor code the review didn't flag, or that the developer didn't approve.
