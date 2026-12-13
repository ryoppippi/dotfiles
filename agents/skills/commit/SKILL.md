---
name: commit
description: Creates atomic Conventional Commits. Use before any commit.
---

Check `git status --short`, `git diff HEAD` and `git log --oneline -10`.
Split by what can be reverted independently. Keep moves and their references
together.

- Review the full staged diff before each commit. For partial files use
  `git apply --cached`. Never stage interactively.
- Use `<type>(<scope>): <subject>` and a body explaining the cause and choice
  of fix. Add `[ci skip]` only where allowed and CI is unnecessary.
- Check `git show HEAD` and `git diff --check`. Commit published review fixes
  separately. Amend only unpublished mistakes or on request.

`push` defaults to `false`. For “commit and push” (`push=true`), branch off
`main` or `master` unless direct pushes are allowed. Push after all commits,
ask before setting a missing upstream and report the branch and commits.
