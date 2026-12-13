---
name: address-pr-review
description: Use when asked to address or fix review comments on the current PR.
---

```
!`gh pr view 2>/dev/null || echo "No PR found for current branch"`
!`gh pr view --comments 2>/dev/null || echo "No comments found"`
```

Fetch inline comments separately with
`gh api --paginate repos/{owner}/{repo}/pulls/<number>/comments`.

Assess each concern and check for the same issue across the change. Push
agreed fixes as follow-up commits with `commit`. Report the fix or reason for
disagreeing for every comment. Use `leaving-pr-comments` for thread replies.
