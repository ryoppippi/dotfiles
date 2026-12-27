---
name: create-pr
description: Opens single or stacked pull requests. Use before creating any PR and to check titles before merging.
---

Keep one responsibility per PR. Split independent work and stack only
dependent changes.

1. Check the branch, working tree and existing PR. Use the requested branch.
   Otherwise, if on `main`, create a `feature/`, `fix/` or `chore/` branch.
   Use `commit` for the intended changes.
2. Draft the title using the criteria below. Open the body with
   `🤖 **<model> opened this on behalf of <user>**`
   unless the user supplied it verbatim. This overrides the PR description
   exception in `leaving-pr-comments`.
3. Describe the user's problem, its cause and why the fix works. Include only
   tests actually run under Testing. Attach real screenshots or short videos
   for visible changes with `--attach`.
4. Push and open ready for review against the requested or default base.
   Use `--body-file <path>` or an inline heredoc with `--body-file -` for
   multiline bodies. Fall back to REST if GraphQL is rate limited.
   For requested or existing stacks, use `gh-stack` and verify parentage.
5. Run the title check on each published PR, then report all URLs from
   bottom to top. Check CI and review feedback before calling the change
   ready. Use `babysit-pr` for monitoring.

## Title check

Follow the repository's title rules, falling back to recent merged titles
and then Conventional Commits. Lead with the impact. For measured performance
gains, give the improvement, metric and conditions tested.

Treat commit subjects and auto-generated titles as drafts. Read back the
published title of every PR, including each layer of a stack. Verify each
claim and its scope against that PR's own diff and evidence. Correct and
re-read any title that fails these checks. Preserve the verified impact
in the squash subject where repository rules allow.
