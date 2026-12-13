---
name: fix-ci
description: Use when asked to fix CI or when GitHub Actions fails on a PR in progress.
---

```
!`git branch --show-current`
!`gh pr checks`
```

Confirm PR status with `gh pr view`. Pending or failed checks, auth errors
and network errors do not establish that a PR is absent. Only for a confirmed
missing PR, inspect `gh run list --branch <current-branch>`.

Read `gh run view <run-id> --log-failed`. Check for a shared cause across jobs
and workflows. Only treat a rerun, retry or relaxed check as a fix for proven
external flakiness, and say so. Stop once no failures remain.
