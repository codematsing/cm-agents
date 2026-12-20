# Changelog

## Unreleased
* Rules: `review-style`, `principles`, `security`, `django-conventions`, `testing`, `definition-of-done`.
* Skills: `/triage` and `/implement-issue`. `/review` now reads the new rules and writes findings in the review style.
* Templates: office request issue form, `SECURITY.md`, review comment, starter `.pre-commit-config.yaml` (Ruff, djLint, gitleaks, cm-agents hooks); PR template asks for proof.
* `SECURITY.md` for cm-agents itself.
* Fix: base rules moved from `rules/` to `plugin/rules/`. Claude Code installs only the plugin folder, so the skills could not read them before.
* Initial scaffold: Claude Code plugin with `/commit`, `/review`, `/create-issue`, `/plan-issue`; base rules; issue forms and PR template; git hooks; reusable review workflow.
