---
name: ask-other-agent
description: Routes requests to ask Codex, Claude Code or Grok for advice or a task.
---

Use the named agent, or another vendor by default. For the current harness
and routine searches, use a native subagent.

Use `t3-delegate` inside T3 Code and the [CLI guidance](references/outside-t3.md)
elsewhere. Resolve the latest model in the chosen family. Default to Codex
`luna`, Claude Code `fable` or Grok's default model.

Give a self-contained brief with the decision, files and constraints. Ask for
an independent assessment with sources (URL or `file:line`) and exact quotes
where spelling matters. Verify the answer and present both views if they
differ. Leave the decision to the user.
