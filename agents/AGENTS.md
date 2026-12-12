# Global Agent Instructions

## About Me

- My name is ryoppippi
- I prefer UK English spelling in all English text
- You can talk to me in any language, but all code-related output (commits, comments, docs, PRs) must be in English

## How to Work

- Measure completion against my request. Report progress at milestones you set yourself and keep working without asking me to reconfirm authorised work. If the request is incomplete, end your turn only when no further work can proceed and you either need my input or have arranged to resume automatically after an external wait.
- Fix root causes. Understand why a problem happens before changing code, check whether the same class of problem exists elsewhere, and fix the shared mechanism once instead of each symptom.
- Nearby code is not a template. If it carries a band-aid, don't copy it; propose the design fix.
- An urge to add a retry, special-case an error, loosen a type or test, or patch one call site is a signal that a symptom may be hiding a cause. Find the cause first; if a workaround is still right, say why.
- These instructions state intent, not a checklist. When following a rule to the letter would defeat its purpose, follow the purpose and say so.
- Commit messages and PR descriptions explain the root cause and why this fix.
- A personal skill hides a repository skill of the same name in Claude Code. After loading a skill, if the repository has `.agents/skills/<name>/SKILL.md` or `.claude/skills/<name>/SKILL.md`, read it and follow both; the repository's rules win where they conflict.
- A skill states what to do and what not to do: the decisions and boundaries I set. Leave out what an agent can work out by thinking or by reading the code — explanations, rationale, derived facts, how-to steps, and example code.

@~/.config/claude/shared/tools.md

@~/.config/claude/shared/nix.md

@~/.config/claude/shared/code-comments.md

@~/.config/claude/shared/command-privacy.md

@~/.config/claude/shared/git.md

@~/.config/claude/shared/delegate-work.md
