# Testing

What `/commit`, `/implement-issue` and `/review` expect from tests. A project's own test docs win where they differ.

## Gates
- Tests pass and lint passes before a PR is opened.
- Changed lines have at least 80% coverage (`diff-cover`), as in `review-checklist.md`.
- `python manage.py makemigrations --check --dry-run` is clean.

## What to test
- Each acceptance criterion in the issue has at least one test, named after it.
- Each bug fix starts with a test that fails before the fix and passes after it.
- Permissions: a test that the allowed role can, and a test that another role or another unit's user cannot (403 or filtered out).
- Edge cases the issue or review names: empty lists, `None` values, inactive records, a redirect with an external `next`, a user who lost access.
- Celery tasks: the task's effect (what it writes), called directly, not through the broker.
- Forms: valid and invalid input, including the validators.

## How to write them
- pytest with `pytest-django`. Follow the style already used in the app; don't mix `TestCase` classes and pytest functions in one app.
- Factories (`factories.py`) for data. No real names, emails or student numbers.
- Shared fixtures go in the nearest `conftest.py`, not copied between test files.
- Tests sit in `<app>/tests/`, one file per area: `test_models.py`, `test_forms.py`, `test_views.py`, `test_ajax_views.py`, `test_tasks.py`.
- Name tests by behaviour: `test_unit_staff_cannot_see_other_units_records`.
- One behaviour per test. Arrange, act, assert, with a blank line between.
- Use `django_assert_num_queries` when a change is about query counts.
- No sleeps, network calls or dependence on test order. Freeze time when dates matter.
- Never skip, delete or weaken a failing test to get green. Fix the code or stop and ask.

## Manual checks
- Long or visual changes also get a manual check on the dev or preprod site, recorded as proof on the issue (`definition-of-done.md`).
