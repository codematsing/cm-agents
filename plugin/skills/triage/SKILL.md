---
name: triage
description: Triage new or unlabelled GitHub issues and office requests for the Kanban. Checks each issue's template is complete, proposes type and version labels, a role to own it and open questions, and flags bugs and incidents past the response target. Changes nothing until the user approves.
---

# /triage

For the project lead or coordinator who manages the Kanban. Target: issues with no version label by default, or `/triage 1234 1240`, or `/triage --since 7d`.

Read first: the project's `AGENTS.md` (roles, owners, response targets), `${CLAUDE_PLUGIN_ROOT}/rules/commit-format.md` (version labels) and `${CLAUDE_PLUGIN_ROOT}/rules/definition-of-done.md`.

## Steps
1. **List.** `gh issue list --state open --json number,title,labels,assignees,createdAt,body,type --limit 100`, then keep the target issues.
2. **Check each issue against its form.**
   - Features: goal or context, acceptance criteria as testable Given/When/Then, affected area. Large features also need scope, out of scope and a test plan.
   - Bugs and incidents: steps to reproduce, expected and actual behaviour, proof or traceback.
   - Office requests: requesting office, need, deadline.
   - Note what is missing. Never invent acceptance criteria; propose them as a question.
3. **Labels.** Propose exactly one version label: `breaking`, `enhancement`, `bug`, `quick fix` or `incident`. Add `sao_requested` (or the project's request label) for office requests and `good first issue` for small, well-specified changes in one app with no model change.
4. **Duplicates.** Search open and recently closed issues for the same problem (`gh issue list --search`). Propose linking or closing as duplicate; never close on your own.
5. **Owner by role.** Suggest a role from the project's `AGENTS.md`, not a person, unless the file maps roles to people: urgent incidents and office requests to the lead, main features to the lead developer, `good first issue` work to developers, testing and reporting to the coordinator.
6. **Response target.** Flag bugs and incidents older than the project's target (default 2 days) with no assignee or no linked PR.
7. **Questions.** List questions for the requesting office or the author, grouped by issue.
8. **Show the plan** as one table: issue, missing fields, proposed labels, suggested role, duplicate of, questions, overdue.
9. **Apply only what the user approves**, one issue at a time: `gh issue edit <n> --add-label ...`, and post questions with `gh issue comment`. Never assign people, close issues or change titles unless the user asks.

## Never
- Copy personal data (student numbers, emails, phone numbers) from an issue into comments or the summary.
- Change an issue's type, milestone or project board column without approval.
