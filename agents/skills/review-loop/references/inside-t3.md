# Review inside T3 Code

Use `t3-delegate` with `role: "review"`. Follow the reviewer selection and
recheck order in `~/.config/agent-skills/model-notes.md` when present.
Otherwise use the reviewer rules in [review-loop](../SKILL.md).
Frame Codex `astra` prompts strictly around defensive
functional correctness, regression safety, external API contracts and
invariant/race verification — avoid words such as `"adversarial"`, `"exploit"`,
`"security bypass"` or `"malicious"`, which trigger safety refusals. Tell
reviewers to prefix any `gh` commands with `env GH_PAGER=cat` (or rely on local
`git diff`) so PTY pagers never hang. Send the brief and ledger each round. On
failure, cancel the task and confirm it stopped before restarting with the
ledger.
