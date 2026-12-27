---
name: review-loop
description: Use for code reviews, 'sol loop' or before opening a PR. Seek cross-vendor review.
---

Adapted from [t3dotgg/tstack](https://github.com/t3dotgg/tstack) `sol-loop`
([MIT](LICENSE)).

## Reviewer

Honour the user's model (`sol loop` means Codex `sol`). Otherwise pick a
cross-vendor reviewer with no further delegation:

- Primary gate (from Claude, Neon, OpenCode or other non-Codex hosts): Codex
  `astra` at `high` effort for Review #1 (`medium` for Recheck #2+ sign-off).
- From Codex: `gemini-helium` (`high` or `xhigh`) first for thorough
  cross-file/state review; `gemini-4-neon` or `muse-ember-1.1` (`high`) as
  fallbacks.
- Dual review (for stateful, concurrent or cross-area changes): on Review #1, run Codex
  `astra` (`high`) and `gemini-helium`
  (`high` or `xhigh`) in parallel and merge their findings into one ledger.
  For rechecks, run `astra` at `medium` first. Once clean, request final
  sign-off from `gemini-helium` at `high`.
- High-stakes or security-sensitive changes: escalate to `claude-mythos-5-2`
  (`high`, dedicated API) alongside Codex `astra` (`high`).

In T3 Code use [the review route](references/inside-t3.md). Elsewhere use
the [read-only CLI flags](../telephone/references/outside-t3.md) for the
selected family. Report an unavailable model without substituting another.

## Scope and brief

Check `git status --short`. Exclude unrelated changes without disturbing them.
Ask if the paths cannot be separated.

- Fetch `origin` and use the merge base with the PR base or default branch.
  Verify `HEAD` matches the PR head or is ahead only by this change.
  Without a remote, use the requested base or `HEAD` for uncommitted work.
- Review from that base through the working tree, including untracked files.
  Keep the same diff command across rounds. Run covering checks first. Fix
  new failures and disclose missing checks or existing failures.
- Send the repository path, base SHA, diff command, scope, intent, exclusions
  and check results. Require read-only review, no commits, pushes, PR comments
  or subagents. Leave scoped files untouched while waiting.
- Require a security check in every review and recheck. Within that round's
  scope, assess changes to trust boundaries, permissions, input handling and
  exposure of sensitive data.

Ask for broken behaviour, affected callers, missed root causes and unnecessary
changes. Skip style unless it hides a bug. Require `VERDICT: APPROVE` or
`VERDICT: CHANGES` and a stable ID, severity, `file:line`, claim and fix per
finding. A `blocker` breaks the intended case. A `should` is a real bug callers
will hit in scope. Everything else is a `nit`.

## Rounds

1. Review the whole change once. Verify findings and severity independently.
   Track each ID, severity and outcome. Fix agreed issues minimally, adding
   a focused regression test when needed. Give evidence for disagreements
   and list declined nits or out-of-scope findings as follow-ups.
2. Rerun checks and `git diff --shortstat <base>`. Trim unnecessary growth.
   Repeat only for open blockers or shoulds, behaviour changes or a diff
   outside the approval. Nits alone and comment, doc or formatting fixes
   need no further round.
3. Send the brief, base diff, changes since the previous round and ledger.
   Limit rechecks to changed code and open IDs. Require `resolved` or
   `still open` with reasons for each.

Allow three rounds. Extend to five only on request or for evidenced open
blockers or shoulds involving security, permissions, auth, data loss, state or
concurrency. After two disputed replies or an exhausted budget, present both
sides for the user to decide. Require explicit approval of the current diff
with no open blocker, should or concern of your own. A timeout or error
never counts as approval.

Push only after the loop and only if asked to push, ship or update the PR.
Include `Reviewed with review-loop: <N> rounds with <model>. Verdict: <verdict>.`
in the PR body. Report rounds, model, verdict, changes, diff sizes before and
after, fixed and declined findings with reasons, and push status.
