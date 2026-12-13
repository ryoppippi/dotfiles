---
name: merge-main
description: Use when asked to merge main into the current branch or sync with main.
---

- Branch — !`git branch --show-current`
- Upstream — !`git rev-parse --abbrev-ref --symbolic-full-name @{u} 2>/dev/null || echo "No upstream configured"`
- Behind/ahead of origin/main — !`git rev-list --left-right --count origin/main...HEAD 2>/dev/null || echo "Unable to compare"`

On `main`, switch to the feature branch first. Fetch and merge `origin/main`
(`upstream/main` for a fork). Resolve conflicts according to both sides'
intent and explain each resolution. Finish conflicted merges with
`git merge --continue`. Run the relevant checks and push.
