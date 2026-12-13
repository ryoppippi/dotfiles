# Inside T3 Code

For another provider, use `t3-delegate` in plan mode with Grok's default
model or the latest Codex `luna`. Ask Codex to use native web search.

## Exa and TinyFish keys

Read required keys once per task with `op read`, `umask 077` and a 15-second
timeout. Write only to `~/.t3/userdata/secrets/files/<task>-<service>-key`.
On failure or timeout, ask once with `request_secret` and `delivery: "file"`.

Reuse the file across commands. Pass only its path to subagents and workflow
agents. Delete files you wrote with `op read` at task end.
