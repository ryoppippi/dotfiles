---
name: edit-skills
description: Use when adding, editing or auditing skills or agent instructions.
---

## Writing

- Keep decisions and boundaries. Link to the source for details and use tooling
  for anything it can enforce. Give each rule one home.
- Add a skill only for recurring work that needs local knowledge or specialist
  judgement. Otherwise extend an existing skill. Retire unused triggers.
- Match the directory and `name` to the user's words, in lowercase with hyphens
  (64 characters at most). Say what the skill does and when to use it in one
  short `description`. Quote literal triggers such as `'日本語で'`.
- Link optional detail in `references/` with a condition for reading it.
  Put repeatable operations in `scripts/`. For live state, use
  [dynamic context](https://code.claude.com/docs/en/skills#inject-dynamic-context).

## Repository

- See `agents/README.md` for local skills and shared instructions.
  Check all references on rename, including tstack rewrites in
  `nix/modules/home/agent-skills.nix`. Restrict targets with a one-line
  `agents: [claude]` under `metadata:`.
- Pin external skills in `registry/sources/`. Stage the manifest and run
  `just skills-sources-lock` together. Review `registry/sources.lock.json`.
  Use `skills.enable` for catalogue IDs or `skills.explicit` for packages and
  transforms in `agent-skills.nix`.
- To deploy, stage the changed paths and run `just switch`.

## Audit

Run `agents/skills/edit-skills/scripts/audit.nu` from the repository root.
Compare names and descriptions for missing or overlapping triggers. Check
bodies for stale commands, broken links and duplication. Report each finding
with its fix in one line, then fix it. If descriptions are truncated, shorten
them before disabling unused skills.
