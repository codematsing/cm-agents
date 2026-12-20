# Review style

How `/review`, the CI review workflow and people write review findings. The score rules are in `review-checklist.md`; this file covers how each finding is written.

## Comment header

Every finding starts with a bold header: severity, then category.

```
**Minor · DRY**
**Important · framework-deviation**
**Blocker · security**
**Important · behaviour (confirm)**
```

| Severity word | Score severity | Use for |
| --- | --- | --- |
| Blocker | blocker | Bug with user impact, security issue, data loss, missing migration, bypassed permission/audit/encryption helper |
| Important | major | Framework deviation, wrong placement, missing types, missing tests for acceptance criteria, likely bug |
| Minor | minor | Naming, small duplication, readability, magic values, dead code |
| Nit | nit | Taste. Never blocks, never deducts |

## Categories

Use one of these, or two joined by `/` (`coherence/bug`):

`framework-deviation`, `coherence`, `placement`, `naming`, `DRY`, `YAGNI`, `KISS`, `SRP`, `typing`, `magic values`, `readability`, `dead code`, `perf`, `test`, `bug`, `security`, `behaviour`, `visual`, `docs`.

Rule tags from `review-checklist.md` (`[Framework]`, `[OWASP A01]`) still go in the JSON `rule` field.

## "(confirm)"

Add `(confirm)` after the category when the code might be intended and you can't tell from the issue. Ask the question instead of asserting a defect:

> **Important · behaviour (confirm)** `""` now goes to `LoginView`, so `PostListView` is unreachable. If intended, remove the orphaned view and template.

A `(confirm)` finding deducts only if the author confirms it is unintended.

## Body

1. **What is wrong**, in one or two sentences, with `file:line`.
2. **What already exists** that should be reused or matched, with `file:line` (`compared_with` in the JSON). This is the most important part: the review keeps code close to the framework.
3. **What to change.** Concrete. Add a short suggested shape in code when it saves the author time. Keep it pasteable and in the project's style.
4. **Tests** to add, when the finding is a bug or an untested branch.

Keep each finding to one problem. Group repeats of the same problem into one finding with every location listed.

## Scope and tone

- Review the diff, not the whole file. A problem that was already there goes in a separate "Pre-existing" list, outside the score.
- Prefer what the project already uses. If a better library or pattern exists, say so as a non-blocking note and suggest a backlog issue; don't ask for it in this PR.
- Larger upgrades (end-of-life libraries, framework versions) are a separate, non-blocking note.
- Say why, not just what. Name the principle (`principles.md`) when it helps.
- Plain words, no sarcasm, no "just". Thank the author for a good suggestion you decline.

## Examples

> **Minor · DRY** `.module-surface` and `.module-badge` repeat the same bg/fg pair (`static/css/modules.css:41-47` and `:94-99`). Reuse `module-surface` in the markup and merge the selectors.

> **Important · framework-deviation** A new scoring function marks the active sidebar link (`templates/base.html:120`), while the theme already has `addActiveClass` (`static/js/misc.js:23`). It only misses because items load via AJAX: call it again after the load.

> **Minor · perf** `get_object()` runs in `test_func`, `get_initial` and `get_context_data` (about 3 queries). Use `cached_property` or memoize it.
