# Security policy

## Reporting a vulnerability

Please report security problems in cm-agents privately, not in a public issue or pull request.

Use GitHub's private reporting: open the repository's **Security** tab and choose **Report a vulnerability**. Include what is affected (a skill, hook, workflow or template), how to reproduce it, and the impact you expect.

You should get a first reply within 5 working days. We will tell you when a fix is released and credit you in the changelog unless you prefer not to be named.

## Scope

In scope: anything in this repository that runs in a project, such as git hooks, Claude Code hooks, the reusable review workflow, and skills or rules that could lead an agent to leak secrets or personal data or weaken access control.

Out of scope: the applications that use cm-agents. Report those to the application's own maintainers through its `SECURITY.md`.

## Supported versions

Only the latest release tag gets fixes. Projects should upgrade by bumping their pinned tag.
