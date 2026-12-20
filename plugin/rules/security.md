# Security

Details for section 9 of `review-checklist.md`, for Django projects that hold personal data. Confirmed high or critical findings are **blockers**. Anything uncertain is a `(confirm)` finding (see `review-style.md`).

## Access control
- Every view uses the project's login and permission mixins or rules. No view is public by accident.
- Object-level checks wherever a user can see or change records that belong to another user or unit. A list, tab, export or AJAX endpoint must apply the same filter as the detail page.
- AJAX and API endpoints check permissions too; hiding a button is not access control.
- No `fields = "__all__"` on forms that users fill in when the model has fields they must not set (owner, status, approval flags).
- Impersonation (`hijack`) is limited to staff and logged.

## Injection and output
- No raw SQL, `.extra()` or `RawSQL` with user input; use the ORM or parameters.
- No `mark_safe`, `|safe` or `format_html` around user data without escaping it first.
- No `subprocess` with `shell=True`, no `eval`/`exec`, no templates built from user strings.

## Authentication and sessions
- Changes to login, OAuth, password reset or session timeout need a second reviewer.
- No `@csrf_exempt` without a stated reason and another check in its place.
- Secure, HttpOnly session and CSRF cookies; HSTS in production.

## Personal data and privacy
- Student and staff records are personal information under the Philippine Data Privacy Act of 2012 (RA 10173). Collect only what the feature needs.
- No personal data in logs, error trackers (Sentry, GlitchTip), Celery task arguments, cache keys, URLs or query strings. Pass IDs, not names or emails.
- No real personal data in fixtures, tests, screenshots attached as proof, or issues. Use factories and made-up names.
- Use the project's encryption helpers for fields the project encrypts. Never bypass them.
- Exports and reports apply the same access filters as the pages they come from.

## Files
- Check file type and size on upload. Never trust the client's content type alone.
- Serve private files through a permission-checked view, not a public media URL.
- No user-controlled paths. Build paths from IDs and `pathlib`, then check they stay under the storage root.
- No `pickle` or unsafe YAML loading of user input.

## Outbound requests
- No user-controlled URLs in server-side requests (SSRF). If needed, use an allowlist of hosts.
- Set timeouts on every outbound request.

## Settings and deployment
- `python manage.py check --deploy` passes for production settings.
- `DEBUG` off in production; `ALLOWED_HOSTS` explicit.
- Admin tools (Flower, database consoles, metrics) are not bound to `0.0.0.0` or exposed publicly.

## Secrets
- No keys, passwords, tokens or `.env` content in code, fixtures, docs or issues. gitleaks runs in pre-commit and CI.
- A leaked secret is rotated, not just deleted from history.

## Dependencies
- New dependencies need a reason in the PR, a pinned version, a licence that fits the project, and an active upstream.
- `pip-audit` (or Dependabot alerts) has no unresolved high or critical advisory for the change.
- GitHub Actions used in deploy workflows are pinned to a tag or SHA.

## Agents
- Agent-written code gets the same review as human code.
- Agents never get production credentials or deploy rights (see `agent-guardrails.md`).
