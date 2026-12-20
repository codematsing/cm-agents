# Review checklist (base rules)

The `/review` skill and the CI review workflow score a change against these rules. A project's own checklist (`docs/review-checklist.rst` or `.md`) adds its framework classes, naming rules and domain rules, and wins where they differ.

Every finding must name the rule it breaks in brackets, for example `[Framework]`, `[SRP]`, `[Typing]`, `[OWASP A01]`, and the existing code it compared against. Write findings as `review-style.md` describes; in that file, **Important** means major here.

Related rules: `principles.md` (section 7), `security.md` (section 9), `django-conventions.md` (sections 2, 3 and 8), `testing.md` (hard gates).

## Score

1. **Hard gates** (no AI needed). Any failure sets the score to 0:
   - lint passes
   - tests pass
   - no missing migrations (`makemigrations --check`)
   - changed lines have at least 80% test coverage
2. **Findings.** Start at 100:
   - **blocker**: fails the review whatever the score (bug, security issue, data loss, missing migration, bypassed permission/audit/encryption helper)
   - **major**: minus 10
   - **minor**: minus 3
   - **nit**: no deduction
3. **Pass**: score 80 or more and no blockers.

Output JSON:

```json
{"score": 87, "pass": true, "findings": [{"severity": "minor", "category": "naming", "confirm": false, "rule": "Naming", "file": "apps/x/views.py", "line": 42, "message": "...", "compared_with": "apps/y/views.py:30"}]}
```

## 1. Fit with the existing framework (checked first)
- Uses the project's base views, forms, models, mixins, datatables and permission helpers before writing new ones. **major**; **blocker** if it bypasses permission, auditing or encryption helpers.
- Follows the project's overriding order (for Django: model defaults, then `forms.py`, then `views.py`). **major**
- New patterns, libraries or layers need a stated reason in the PR. **major**
- An established project pattern wins over a general principle. Disagreement with a pattern is raised as a separate suggestion, outside the score.

## 2. Placement
- Views in `views.py` / `ajax_views.py`, forms in `forms.py`, model logic in the model or `mixins.py`, Celery tasks in `tasks.py`, templates under the app. **major**
- Shared helpers go to the shared utils package only when two or more apps use them. **major**
- No imports of another app's private helpers. **major**

## 3. Naming consistency
- Matches the project's naming guide and the nearest existing code for the same idea. **minor**; **major** if it renames a public name.

## 4. Inheritance
- Subclass or use a mixin instead of copying code. **major**
- No inheritance only to reuse one method; use a function or mixin. **minor**
- Overrides call `super()` unless there's a stated reason. **major**
- Too many public methods are fixed by splitting into mixins, never by silencing the lint rule. **major**

## 5. Readability and clean code
- Functions do one thing and stay short (about 40 lines or fewer). **minor**
- Nesting no deeper than 3 levels. **minor**
- Clear names over comments; no magic numbers; no dead or commented-out code. **minor**

## 6. Typing
- Every new or changed function types all parameters and its return value (`-> None` included). **major**
- No `Any` where the real type is known; values that can be `None` are typed `X | None`. **minor**
- Untyped `**kwargs` passthroughs that hide real arguments. **minor**

## 7. Core principles
- SOLID where it applies to the class, DRY, KISS, YAGNI (no unused options or abstractions). **minor** to **major**
- Separation of concerns: no business logic in templates, or in views when a model or service fits. **major**

## 8. Django and data safety
- Queries: `select_related` / `prefetch_related` where needed; no queries in loops. **major**
- Migrations present for model changes. **blocker**
- Every view checks login and permissions; object-level checks where users own records. **blocker**

## 9. Security (OWASP Top 10)
Confirmed high or critical findings are **blockers**.
- **Injection**: raw SQL or `.extra()` with user input; `mark_safe` / `|safe` on user data; shell commands; template injection.
- **Access control**: missing login, permission or object-level checks; mass assignment through `fields = "__all__"`.
- **Authentication and sessions**: changes to login, OAuth, password reset, session timeout; CSRF exemptions.
- **Unsafe deserialization and files**: `pickle`, unsafe YAML, path traversal, missing file type and size checks, files served without permission checks.
- **Sensitive data**: personal data in logs, error trackers or API responses; encryption helpers bypassed.
- **SSRF**: user-controlled URLs in outgoing requests.
- **Secrets**: keys, passwords or `.env` content in code.
