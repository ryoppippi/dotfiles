# Outside T3 Code

Keep opinions read-only. Allow edits only for an explicit edit task.
If only a provider is named and no local preference applies, use the latest
Codex `luna`, Claude Code `fable` or Grok's default model.

## Codex

Use `codex exec --skip-git-repo-check --ephemeral --sandbox read-only`
with `-c service_tier=fast`. Resolve `-m` with
[`codex-model.nu [family]`](../scripts/codex-model.nu).
Use `--sandbox workspace-write` for authorised edits.

- Keep `model_reasoning_effort` at least `medium` and `multi_agent` enabled.
- Native search works read-only. Shell network access requires workspace
  write access and `-c sandbox_workspace_write.network_access=true`.
- Run Exa in the parent. For `ax` and `tgrab`, add
  `~/.agents/skills/web-fetch/` to `PATH`.

## Claude Code and Grok

Use `claude -p --model <alias> --permission-mode plan` for opinions. Reserve
paid calls for decisions worth a second opinion. Use `grok -p` for Grok
and `web-fetch` for X searches.
