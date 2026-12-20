---
name: review
description: Review a diff (staged changes, a branch, or a pull request) against the project and cm-agents rules and give a 0-100 score with findings. Checks framework fit, placement, naming, inheritance, readability, typing, core principles, Django safety and security.
---

# /review

Target: the staged diff by default; or a branch (`/review feature/1427-x`), or a PR number.

1. Read the project review checklist and `AGENTS.md` files, then these base rules in `${CLAUDE_PLUGIN_ROOT}/rules/`: `review-checklist.md` (score), `review-style.md` (how to write findings), `principles.md`, `security.md`, `django-conventions.md` and `testing.md`. Project rules win.
2. **Hard gates.** Run, or read CI results for: lint, tests, `python manage.py makemigrations --check --dry-run`, and coverage of changed lines (`diff-cover` at 80%). Any failure means score 0; still list the findings.
3. **Findings.** Go through the checklist sections in order. Framework fit first. For every finding, record severity, category, rule tag, file, line, a one-line message, and the existing code you compared against. Only report what you can point to in the diff. When the code might be intended, add `(confirm)` and ask instead of asserting (see `review-style.md`).
4. **Security.** Check every item in section 9 and `security.md`. Mark confirmed high or critical issues as blockers with their OWASP category.
5. **Score.** 100 minus 10 per major and 3 per minor. Pass is 80 or more with no blockers.
6. **Output.** A short summary for people, then each finding written as `review-style.md` says (`**Minor · DRY**` header, what is wrong, what to reuse, what to change), then the JSON block described in `review-checklist.md`. Problems that predate the diff go in a separate "Pre-existing" list.

Pattern disagreements (where you think the project's own pattern is wrong) go in a separate "Suggestions" list and don't affect the score.
