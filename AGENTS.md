# Dotfiles Repository

ryoppippi's personal dotfiles managed via **Nix Flake** (nix-darwin + home-manager).

## Core Commands

```bash
git add <changed paths> && just switch  # Apply changes
just update                            # Update dependencies
just build                             # Test build
```

`just --list` shows every recipe. Each wraps `nix run .#<app>` with a GitHub token from `gh`; call `nix run .#<app>` directly only where `just` is not installed yet.

Nix flakes only see tracked, staged files, so stage the paths you changed before `switch`.

Local changes to `nix/modules/home/programs/codex/default.nix` may contain private repository names; review them before staging or publishing.

## Layout Notes

- `agents/AGENTS.md` is the single global instruction file for every agent, with its sections in `agents/shared/`; skills live in `agents/skills/`. Use the `edit-skills` skill before editing any of them.
- This repository keeps no `CLAUDE.md`: Claude Code loads this `AGENTS.md` through the built-in [`agents-md`](https://github.com/anthropics/claude-code/tree/main/mods/agents-md) plugin.
- `claude/agents/` and `claude/output-styles/` are out-of-store symlinks in every Claude profile directory (`~/.config/claude`, `~/.config/claude-personal-0`, `~/.config/claude-personal-1`), so edits there apply without a switch.
- Git and Ghostty are declarative under `nix/modules/home/programs/`; Fish and Neovim keep plain config in `fish/` and `nvim/`.
- Per-directory notes live in each directory's `README.md` (`nix/`, `fish/`, `nvim/`, `karabiner/`); read the relevant one before editing there.

## Scripting Language Choice

- **Nushell** — the default for any new script. Use the `nushell` skill.
- **Bun Shell or Python** — needs libraries.
- **Bash** — the environment is not ours: Nix build phases, `writeShellApplication`, bootstrap, git hooks.
- **Fish** — interactive config only (`fish/functions/`, abbreviations, completions), never a new script.

## Git Workflow

- This is a personal dotfiles repo: commit and push directly to `main`, overriding the usual feature-branch rule, and open a pull request only when asked.
- Conventional Commits, UK English spelling.
