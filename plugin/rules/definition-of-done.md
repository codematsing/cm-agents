# Definition of done

One checklist for people and agents. An issue is done when every line that applies is true. `/implement-issue` and the PR template use it.

## Code
- [ ] Every acceptance criterion in the issue is met, and nothing outside its scope changed.
- [ ] Lint and tests pass; changed lines have 80% or more coverage.
- [ ] `/review` score is 80 or more with no blockers, or the open findings are explained in the PR.
- [ ] Type hints on every new or changed function.
- [ ] Migrations handled as the project's release rules say.
- [ ] No secrets, hostnames or real personal data added.

## Docs
- [ ] The matching `docs/` page is updated when behaviour changes.
- [ ] The nearest `AGENTS.md` is updated when the change adds a rule, a gotcha or a key file.
- [ ] Mermaid diagrams are updated when states, approval steps or hand-offs change.

## Proof
- [ ] Proof is attached to the issue: screenshots for quick tickets; a short walkthrough video, ideally narrated, for long ones.
- [ ] Proof shows no real personal data (use test accounts or blur it).
- [ ] Each acceptance criterion is checked off against the proof.

## Process
- [ ] Commits use `#<issue>: <issue title>`.
- [ ] The issue has its type and version label (`bug`, `enhancement`, `breaking`, `quick fix`, `incident`).
- [ ] The PR links the issue (`Closes #<issue>`) and has been approved by the reviewers the project's `AGENTS.md` names.
- [ ] Follow-up work found along the way is filed as new issues, not added to this one.
