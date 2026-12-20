# Commit format

Every commit names one issue:

```
#<issue>: <issue title>

<optional body: what changed and why, wrapped at 72 characters>
```

Example: `#1427: Fix max_items limit in scholar list`

- One issue per commit. Split the commit if it touches two issues.
- No type prefix (`feat:`, `fix:`). The kind of change comes from the issue's label.
- Exempt: release commits (`release: v3.1.0`) and Git's own merge and revert messages.

## Version bumps

The version for a release comes from the labels of the issues referenced since the last tag:

| Label on any issue in the release | Bump |
| --- | --- |
| `breaking` | major |
| `enhancement` | minor |
| only `bug`, `quick fix`, `incident` | patch |

An issue with none of these labels blocks the version proposal until it is labelled.

## Branches

- `main`: integration branch.
- `feature/<issue>-<short-name>`, `bug/<issue>-<short-name>`: from `main`.
- `release/v<version>`: cut from `main`; migrations are generated and committed here.
- `hotfix/<issue>-<short-name>`: from the latest release tag.
- Tags `v<version>` on the release branch are what production deploys.
