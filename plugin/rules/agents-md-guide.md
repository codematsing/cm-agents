# Writing AGENTS.md files

Use one root `AGENTS.md` for project-wide conventions and per-app `AGENTS.md` files only where an app has non-obvious domain logic, patterns that differ from the default, or gotchas.

| Root AGENTS.md | Per-app AGENTS.md |
| --- | --- |
| Project-wide conventions | Domain model relationships |
| Lint and typing rules | App-specific patterns |
| Hook behaviour | Gotchas and non-obvious rules |
| Key file map | Pointers to the relevant docs pages |

- Keep it dense: bullets, no prose. Every line costs context.
- Point to docs instead of copying them.
- Update the nearest `AGENTS.md` when a change adds a rule, a gotcha or a key file.
- Never put secrets, hostnames or personal data in it.
