---
name: commit
description: Prepare and make a commit for the staged changes. Lints, runs related tests, writes missing tests, updates docs, AGENTS.md and Mermaid diagrams, reviews and scores the change, refactors approved findings, then drafts the "#<issue>: <issue title>" message and commits after confirmation.
---

# /commit

Work on the staged changes (`git diff --staged`). Stop and ask whenever `${CLAUDE_PLUGIN_ROOT}/rules/agent-guardrails.md` says to.

## Before you start
1. Read the project's root `AGENTS.md`, the `AGENTS.md` nearest each staged file, and the project review checklist (`docs/review-checklist.rst` or `.md`). Then read `${CLAUDE_PLUGIN_ROOT}/rules/review-checklist.md`, `${CLAUDE_PLUGIN_ROOT}/rules/commit-format.md` and `${CLAUDE_PLUGIN_ROOT}/rules/agent-guardrails.md`. Project rules win where they differ.
2. Find the issue number: from the branch name (`feature/1427-...`), or ask. Fetch the issue title with `gh issue view <n> --json title,labels`.
3. If nothing is staged, stop and say so.

## Steps
1. **Lint.** Run the project's pre-commit hooks on the staged files (`pre-commit run`). Stage the auto-fixes.
2. **Test.** Run the tests for the apps the change touches. Report failures; don't continue past failing tests unless the developer says to.
3. **Write tests.** For each changed function, view, form or model behaviour without a test, add or extend tests under the app's `tests/` folder, following the project's existing test style and factories. Cover the acceptance criteria from the issue. Run them; stage them only if they pass.
4. **Type hints.** Add parameter and return types to every function you or the developer changed.
5. **Docs.** Update the matching `docs/` page when behaviour changes. Update the nearest `AGENTS.md` if the change adds a rule, a gotcha or a key file (see `${CLAUDE_PLUGIN_ROOT}/rules/agents-md-guide.md`). If the change adds or alters states, branching logic, an approval step or a hand-off between services, add or update a Mermaid diagram in the matching docs page (update rather than duplicate; keep it under about 15 nodes).
6. **Review.** Run the `/review` skill's procedure on the staged diff. Show the score and the findings.
7. **Refactor.** List the findings you can fix. Fix only the ones the developer approves. Re-run lint and tests, and review again.
8. **Message.** Draft `#<issue>: <issue title>` with a short body describing what changed and why. Show it.
9. **Commit.** After the developer confirms, run `git commit`. Never pass `--no-verify`. Save the review result to `.git/cm-agents/review-<staged tree hash>.json` so the pre-push hook can read it.

## Report
End with: tests added, docs changed, the review score, findings left open, and the commit hash.
