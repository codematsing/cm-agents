---
name: create-issue
description: Turn a rough request (chat text, email, user report, error link) into a complete GitHub issue using the project's issue forms. For large features, drafts an implementation plan and sub-issues. Shows the draft and asks open questions before filing.
---

# /create-issue

1. **Classify.** Decide the form: bug, incident, small feature, large feature (agent-ready), task, or office request (a request from a client office; `/triage` completes it later). A feature is large if it needs more than about a day of work, a model change, or changes in more than one app.
2. **Check duplicates.** Search open and recently closed issues (`gh issue list --search`). If one matches, link it and stop unless the developer says otherwise.
3. **Gather context.** Read the affected apps' code and `AGENTS.md` files, related docs pages and linked issues. Never copy secrets, hostnames or personal data into the issue; summarise user reports without names or IDs.
4. **Fill the form.** Use the project's `.github/ISSUE_TEMPLATE/*.yml` (from `templates/ISSUE_TEMPLATE/` in cm-agents). Fill every required field. Write acceptance criteria as numbered Given/When/Then scenarios that a test could check.
5. **Large features.** Fill the implementation plan as ordered phases, each small and verifiable. If a phase is more than about a day, propose a sub-issue for it, each with its own acceptance criteria.
6. **Open questions.** List anything you had to guess. Ask the developer before filing; an agent-ready issue must have no open questions.
7. **Labels and type.** Set the issue type and label from the form (`bug`, `enhancement`, `incident`); add `breaking` if it changes behaviour users or other code depend on.
8. **Confirm and file.** Show the full draft. File only after the developer approves, with `gh issue create` (or the team's issue email route). Create sub-issues after the parent and link them.
