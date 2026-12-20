# Agent Instructions and Skills

Global instructions and skills shared by every coding agent (Claude Code, Codex, …).

- `AGENTS.md` — the global instruction file. Every Claude Code profile (`claudeProfiles` in `nix/modules/home/programs/claude-code/default.nix`) reads it as `CLAUDE.md` in its config directory (user-scope memory is only read under that name); its `@` imports resolve from `~/.config/claude/shared/`. Both are out-of-store symlinks, so edits apply without a switch. Codex (`~/.codex/AGENTS.md`) and Antigravity (`~/.gemini/config/AGENTS.md`) get flattened copies generated at switch time via `nix/modules/home/programs/agents-md.nix`.
- `shared/` — the sections of `AGENTS.md`. A new fragment needs an `@` import in `AGENTS.md` and an entry in `sharedFragments` in `nix/modules/home/programs/agents-md.nix`.
- `skills/` — local skills, enabled automatically by `nix/modules/home/agent-skills.nix` ([agent-skills-nix](https://github.com/Kyure-A/agent-skills-nix)) and deployed to `~/.agents/skills/`, each Claude profile's `skills/`, and Antigravity's `~/.gemini/config/skills/`. External skills are pinned in `../registry/sources/`.

How to write and maintain all of these: the `edit-skills` skill.
