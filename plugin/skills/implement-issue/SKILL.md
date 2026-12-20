---
name: implement-issue
description: Take one GitHub issue from plan to pull request. Checks the issue is ready, creates the branch, implements in small verified steps that follow the project's framework, writes tests, runs /review and /commit, and opens a PR with proof. Stops and asks whenever the guardrails say to.
---

# /implement-issue <number>

For developers. One issue per run. Follow `${CLAUDE_PLUGIN_ROOT}/rules/agent-guardrails.md` throughout; stop and ask whenever it says to.

## 1. Ready check
1. Read the issue, its comments and linked issues: `gh issue view <n> --comments`.
2. It must have acceptance criteria, an affected area and no open questions. If not, stop and offer `/plan-issue <n>`.
3. It must have a version label (`breaking`, `enhancement`, `bug`, `quick fix`, `incident`). If not, ask for one.

## 2. Context
1. Read the project's root `AGENTS.md`, the `AGENTS.md` in each affected app, and the project review checklist.
2. Read the base rules in `${CLAUDE_PLUGIN_ROOT}/rules/`: `django-conventions.md`, `principles.md`, `security.md`, `testing.md`, `definition-of-done.md`.
3. Find the existing code that does the closest thing (views, forms, mixins, templates, tasks) and list the framework classes you will reuse. Show this list before writing code.

## 3. Branch
Create the branch from `main` as `${CLAUDE_PLUGIN_ROOT}/rules/commit-format.md` says: `feature/<n>-<short-name>` or `bug/<n>-<short-name>`. Hotfixes branch from the latest release tag as `hotfix/<n>-<short-name>`, only when the user says it is a hotfix.

## 4. Plan
Write a short plan: ordered steps, each small and verifiable, with the test that proves it. Use the issue's implementation plan if it has one. Show it and wait for approval when the issue is a large feature or touches models.

## 5. Build, one step at a time
For each step:
1. For a bug, first write a test that fails because of the bug.
2. Make the change, following the overriding order (models, then forms, then views) and reusing the classes from step 2.3.
3. Add type hints to every function you add or change.
4. Run lint and the tests for the affected apps. Fix before moving on.
5. Stop and ask if the step needs a model change, a migration, a new library or a change outside the affected area that the plan didn't mention.

## 6. Finish
1. Run `/review` on the branch. Fix blockers and the findings the developer approves.
2. Update docs, `AGENTS.md` and Mermaid diagrams as `definition-of-done.md` says.
3. Commit with `/commit` (`#<n>: <issue title>`). One issue per commit.
4. Push the branch and open a PR to `main` with the project's PR template: `Closes #<n>`, what changed, how it was tested, the review score.
5. List the proof still needed for the issue (screenshots or a walkthrough of each acceptance criterion on the dev site). Never attach screenshots with real personal data.

## Report
End with: the PR link, tests added, the review score, findings left open, proof still needed, and any follow-up issues to file.

## Never
- Push to `main`, a `release/*` branch or a tag, merge the PR, or deploy.
- Skip hooks, skip or weaken tests, or lower coverage to get green.
- Work on two issues in one branch.
