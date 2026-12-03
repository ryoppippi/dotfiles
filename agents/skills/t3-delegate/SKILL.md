---
name: t3-delegate
description: Delegates work to another provider or model as a T3 Code child task. Use inside T3 Code when the user asks to delegate, or instead of shelling out to `codex` or `claude -p`.
---

# Delegate inside T3 Code

T3 Code injects the `t3-code` MCP server into its threads, and
`t3-code:delegate_task` runs another provider as a child thread the user can
watch. The tool descriptions are authoritative; this covers what they leave
implicit. Tools may be deferred: try the named tool before calling it absent.
If delegation is unavailable, report that limitation rather than switching
to a CLI or another provider without the user asking.

1. Call `t3-code:orchestrator_capabilities` and take the provider and model from
   its live catalogue. Always pass `target.model`: without it a provider falls
   back to its first advertised model, not its newest.
   Check remaining quota with the `t3-limits` skill before choosing, and route
   away from a provider near its limit. When several accounts share a driver
   (several Claude subscriptions, say), use the one whose window resets
   soonest while it still has headroom: its unused quota expires first.
   Conversely, when Fable has plenty of
   quota to spare and the task is not urgent, send it to Fable: unused quota
   is wasted, and a slower, deeper run costs nothing here.
2. Write a self-contained `task`: the child sees none of this conversation, so
   name the files, the decision at stake, the constraints, and the answer shape.
3. Call `t3-code:delegate_task`:
   - `interactionMode: "plan"` for anything read-only, and say "do not edit
     files" in the task too.
   - Check inherited interaction and runtime modes in capabilities. Edit work
     needs an edit-capable parent; do not escalate permissions to avoid an
     approval prompt. Runtime approvals may need the user’s intervention.
   - Leave `isolation` unset (the shared checkout) unless the child edits files
     while other work continues in this checkout and needs nothing uncommitted.
     Each worktree starts from the last commit, duplicates build outputs, and
     stays on disk long after the child finishes, so read-only children
     (review, research, verification) never get one.
   - `mode: "wait"` when the answer gates your next step; otherwise `"async"`,
     and let the completion notification wake you instead of polling.
   - A fresh, stable `clientRequestId` per round, so retries don't duplicate.
4. For another round, call `delegate_task` again with the original brief, the
   earlier findings, and your responses — not `t3_thread_send`.
5. Use the child thread link returned by T3 verbatim.

For `hasPendingQuestion`, use `t3-code:t3_pending_request` to read the question
and respond with `action: "respond"`, its `requestId`, the child’s `threadId`,
and `answers`, or let the user answer. This cannot approve runtime permissions.
A `waitTimedOut` child is still running: retain its task ID and follow the
response’s `next` instruction for completion; do not poll or start a duplicate.

Design background:
https://github.com/pingdotgg/t3code/blob/main/docs/orchestration-v2/orchestrator-mcp-server.md
