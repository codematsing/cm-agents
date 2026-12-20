# Django conventions (base)

Base conventions for Django projects that use cm-agents. A project's own coding guidelines and `docs/review-checklist` add its framework classes and win where they differ.

## Tooling
- Ruff for lint and format, configured in `pyproject.toml`. Format on save; pre-commit runs it too.
- uv manages the project and dependencies from `pyproject.toml`.
- djlint for templates.
- Type hints on every new or changed function, return type included.

## Naming

| Thing | Rule | Example |
| --- | --- | --- |
| Python files, functions, variables | snake_case | `scholar_list.py` |
| Classes | UpperCamelCase | `ScholarListView` |
| Private methods | leading `_` | `_get_item` |
| Booleans: identity or present action | `is_` | `is_active`, `is_graduating` |
| Booleans: possession or past action | `has_` | `has_children`, `has_graduated` |
| Counts | `num_`, never `no_` (reads like a negation) | `num_slots` |
| Docs files (`.rst`, `.md`) | dash-separated | `coding-guidelines.rst` |
| App directories | plural, snake_case | `scholarships/` |
| Models | singular, UpperCamelCase | `Scholarship` |
| URL route | dash-separated | `route="contact-us"` |
| URL name | snake_case | `name="contact_us"` |
| Views (`views.py`) | `<Model><CRUD>View`, `<Model><Action><Object>View` | `ScholarUpdateStatusView` |
| AJAX views | `<Model>Ajax<CRUD>View`, `<Model>Ajax<Action><Object>View` | `ScholarAjaxListView` |
| Forms | `<Model>Form`, `<Model>FormCollection` (forms grouped), `<Model>Formset` (one form repeated) | `ScholarFormCollection` |

## Where things go

| File | Holds |
| --- | --- |
| `models.py` (or a `models/` package) | Models, field defaults, model methods and properties |
| `mixins.py` | Reusable behaviour for views, forms and models |
| `forms.py` | Forms, form collections and formsets |
| `views.py`, `ajax_views.py` (or `ajax/views.py`) | Views |
| `validators.py` | Field validators, shared rather than copied |
| `tasks.py` | Celery tasks |
| `signals.py` | Signal handlers |
| `templatetags/` | Template tags and filters |
| `context_processors.py` | Values passed to every template |
| `tables.py`, `filters.py`, `serializers.py` | Tables, filters, DRF serializers |
| `templates/<app>/` | The app's templates; repeated markup in an `_include.html` |
| `static/` | CSS and JS. No inline `<style>` or long inline `<script>` |

## Overriding order: models, then forms, then views

Set defaults as low as possible so everything above inherits them.

1. **Models** are the root. Give every field `verbose_name`, `help_text`, null/blank as intended, `default`, `choices` and validators where they apply. Foreign keys get a `related_name` (or the model a `default_related_name`). Boolean fields with a pending state use `choices`. `Meta` sets `ordering` (with a tiebreaker), `verbose_name`, `verbose_name_plural` and `permissions`; `db_table_comment` is recommended.
2. **Forms** hold only deviations from the model: widgets, save behaviour, form collections and formsets, and forms reused by several views. Widgets go in `Meta.widgets`, not long field redeclarations.
3. **Views** are the last stop: `fields` or `exclude`, `form_class`, `get_initial`, and rarely `get_form` to filter choices by the request.

If the same widget is needed for a field type across the project, make a custom model field instead of repeating it in every form.

## Models and queries
- Model methods for rules about one record; a manager or queryset method for rules about many.
- `select_related` / `prefetch_related` for relations used in lists. No queries inside loops or per-row template tags.
- Objects fetched in several view methods are cached (`cached_property` or a memoized `get_object`).
- UI helpers on the model (`as_html`, `<field>_as_html`) render through the project's detail templates, not inline HTML strings.

## Migrations
- Every model change has a migration. Follow the project's release rules for where migrations are generated and committed.
- Never edit a migration that is already in a release tag.
- Data migrations are idempotent and reversible where possible.

## Frontend
- Reuse the theme's JS and CSS before writing new code.
- Don't read a library's private internals (`_view`, `_meta` of JS libraries); they break on upgrade.
- Vendored libraries are pinned and loaded only on the pages that use them.
- Static files use `ManifestStaticFilesStorage` (or the project's equivalent) so browsers never run stale JS.
