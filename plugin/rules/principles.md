# Design principles

The principles `/review` checks under section 7 of `review-checklist.md`, with what each means in a Django project and its default severity.

**An established project pattern wins over a general principle.** If the project's framework does something a principle would do differently, follow the project and raise the disagreement as a separate suggestion, outside the score.

## SOLID

| Principle | In a Django project | Default |
| --- | --- | --- |
| Single responsibility | A view handles the request and orchestrates. Business rules live on the model, a model mixin, a service function or `tasks.py`. A management command does the one job its name says. | major |
| Open/closed | Extend base views, forms and mixins by overriding their hooks (`get_queryset`, `get_initial`, `get_form`, `form_valid`). Don't edit a shared base class to serve one app. | major |
| Liskov substitution | An override keeps the parent's contract: same arguments, same return type, same side effects. Call `super()` unless there is a stated reason. | major |
| Interface segregation | Several small mixins over one large base class. Split a class with too many public methods; never silence the lint rule. | minor |
| Dependency inversion | Call the project's helpers (permission rules, storage, encryption, email) instead of the library underneath, so the helper can change in one place. | major |

## Other principles

| Principle | In a Django project | Default |
| --- | --- | --- |
| DRY | Put field defaults (`verbose_name`, `help_text`, `choices`, validators) on the model so forms and views inherit them. Derive constants from `.choices` instead of copying them. Extract on the second copy inside an app; move to shared utils only when two apps use it. | minor, major across apps |
| KISS | Configure an existing library before writing custom code. A Bootstrap component before custom JS; a plugin option before hand-written geometry. | minor |
| YAGNI | No mixin, field, setting or option without a current caller. Remove it until the feature that needs it arrives. | minor |
| Composition over inheritance | Inherit framework classes; don't inherit just to reuse one method. Use a function or a mixin. | minor |
| Least surprise | A getter does not write, restore rows or print. Names with near-identical meanings get distinct names (`is_locked` vs `is_marked_good`). | minor |
| Command-query separation | A method either changes state or returns data, not both, unless the name says so (`get_or_create`). | minor |
| Fail fast | Validate at the boundary: model validators, form `clean_*`, serializer validation. Not deep in templates or tasks. | minor |
| Explicit over implicit | No magic numbers or status codes (`review_status == 2`): use named constants, choices or a model property. | minor |
| Separation of concerns | No business logic in templates. No queries in templates or template tags that run per row. Inline `<style>` and `<script>` go to static files. | major |
| Law of Demeter | Avoid long chains through relations (`a.b.c.d.name`) in views and templates; add a property on the model. | nit to minor |
| Scoped boy-scout rule | Clean up only lines the issue touches. Anything bigger is a new issue. | n/a |

## When principles conflict

1. Correctness and security first.
2. Then the project's existing pattern.
3. Then readability for the next developer.
4. Then the principles above, in the order listed.
