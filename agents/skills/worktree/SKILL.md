---
name: worktree
description: Use when creating, switching or deleting Git worktrees or checking out a PR.
---

Stay in a linked worktree unless asked for another. Create one from the main
worktree only for isolation. A linked worktree's absolute `--git-dir` and
`--git-common-dir` differ.

- Use `wt --nocd <branch> [<start-point>]` or, from the PR repository,
  `wt pr --nocd <number|url>`. Check the branch and status in the returned
  directory before editing. Use `wt path <target>` for an existing checkout.
- Preview removal with `wt remove <target>` or `wt pr <number|url> -d`.
  Check the target and its status. Add `--apply` only for an authorised removal.
  Keep the branch unless the user separately requests its deletion.
- Leave external worktrees unmanaged unless the user explicitly asks to adopt
  them. Respect protection and refusal reasons. Never bypass a refusal with
  force or by changing ownership.
