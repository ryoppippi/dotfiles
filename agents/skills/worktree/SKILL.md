---
name: worktree
description: Use when creating, switching or deleting Git worktrees or checking out a PR.
---

Stay in a linked worktree unless asked for another. Create one from the main
worktree only for isolation. A linked worktree's absolute `--git-dir` and
`--git-common-dir` differ.

- Use `git wt --nocd <branch> [<start-point>]` or, from the PR repository,
  `git wtpr --nocd <number|url>`. Work in the path on the last stdout line.
  Check the branch and status there before editing.
- Check the target's status before deletion or rename. `git wt -d <branch>`
  and `git wtpr <pr> -d` also delete the branch. To keep it, use
  `git worktree remove <path>`.
- Use `-D` only on request or after safe deletion fails and the user confirms
  discarding the work. Rename with `git wt -m [<old>] <new>`. Use `-M` only
  for an explicitly requested overwrite.
