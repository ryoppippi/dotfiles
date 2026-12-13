---
name: create-pr
description: Opens single or stacked pull requests. Use before creating any PR.
---

Keep one responsibility per PR. Split independent work and stack only
dependent changes.

1. Check the branch, working tree and existing PR. Use the requested branch.
   Otherwise, if on `main`, create a `feature/`, `fix/` or `chore/` branch.
   Use `commit` for the intended changes.
2. Follow recent merged titles, defaulting to Conventional Commits. Lead with
   the impact. Open the body with `🤖 **<model> opened this on behalf of <user>**`
   unless the user supplied it verbatim. This overrides the PR description
   exception in `leaving-pr-comments`.
3. Describe the user's problem, its cause and why the fix works. Include only
   tests actually run under Testing. Attach real screenshots or short videos
   for visible changes with `--attach`.
4. Push and open ready for review against the requested or default base.
   Use `--body-file <path>` or an inline heredoc with `--body-file -` for
   multiline bodies. Fall back to REST if GraphQL is rate limited.
   For requested or existing stacks, use `gh-stack` and verify parentage.
5. Report all PR URLs from bottom to top. Check CI and review feedback before
   calling the change ready. Use `babysit-pr` for monitoring.
