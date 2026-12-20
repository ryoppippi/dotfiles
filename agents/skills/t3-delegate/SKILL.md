---
name: t3-delegate
description: Use in T3 Code when asked to delegate or when a task needs another provider or model.
---

Use `orchestrator_capabilities` and `t3-limits` to choose from the live
catalogue. Set `target.model` explicitly. Try deferred tools by name. If the
requested route is unavailable, report it without switching providers or CLIs.

- When the user leaves the choice open, read
  `~/.config/agent-skills/model-notes.md` if it exists, otherwise read
  [model notes](references/model-notes.md), for task preferences. Use only
  available models and effort levels. Avoid providers near their limit and
  prefer the eligible account whose window resets soonest.
- Give `delegate_task` a self-contained brief with files, decision, constraints
  and expected output. Use `interactionMode: "plan"` and “do not edit files”
  for read-only work. Edits require an edit-capable parent. Never escalate
  permissions to avoid approval.
- Share the checkout. Use `isolation: "worktree"` only for concurrent edits
  independent of uncommitted work.
- Use `mode: "wait"` for a blocking answer, otherwise `"async"`. Keep the task ID
  and follow `next` even after `waitTimedOut`. Never poll or duplicate a task.
  Use the returned thread link verbatim.
- For `hasPendingQuestion`, use `t3_pending_request` or let the user answer.
  Runtime approvals stay with the user.
- Start each new round with `delegate_task`, the brief, findings and responses.
  Use a fresh `clientRequestId` per round and reuse it for retries.
