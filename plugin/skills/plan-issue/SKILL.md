---
name: plan-issue
description: Turn an existing thin GitHub issue into an agent-ready plan (scope, out of scope, acceptance criteria, affected areas, implementation plan, test plan, rollback, agent instructions) and post it as a comment for review.
---

# /plan-issue <number>

1. Read the issue, its comments and linked issues/PRs (`gh issue view <n> --comments`).
2. Read the affected code and the nearest `AGENTS.md` files.
3. Write the sections of the large-feature form (see the project's `.github/ISSUE_TEMPLATE/feature-large.yml`, copied from cm-agents `templates/`) that are missing or thin. Keep what the issue already says; don't contradict the author.
4. List open questions at the top.
5. Show the plan. After the developer approves, post it as an issue comment (`gh issue comment`). Never edit the issue body unless asked.
