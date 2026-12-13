---
name: report-upstream-bug
description: Use when asked for a minimal repro of an upstream bug or to report it.
---

Confirm the bug on the latest release against a working baseline. Check for
duplicate issues, contribution rules and templates. Prefer an upstream failing
test when possible.

## Reproduction

- Isolate one failure in a clean scratch directory. Declare all dependencies.
  Pin the tool, baseline, runtime and pnpm (`packageManager`) exactly.
- Use one switch with the baseline as default. Provide `repro`, `repro:official`
  and matching `show` scripts. Compare their outputs. Fix a failing baseline
  before drawing conclusions.
- Install from the frozen lockfile in a clean environment and run both cases
  before pushing. Report only verified behaviour. Cite the upstream file and
  commit for a suspected cause and distinguish any untested hypothesis.

## Publication

- Publish a repo or file an issue only when asked. Otherwise show the draft.
  Check files and Git history, including logs, metadata and lockfiles, for
  secrets, private identifiers, paths, URLs, customer and company data.
  Keep private apps anonymous. Never name or link a private repository.
- Use [the templates](references/templates.md). Create one public repo per
  bug in `ryoppippi-bug-repro`, named for the symptom. Use the MIT licence
  with the user's GitHub name and current year.
- Push the repro, file the issue with its URL, then push the issue link to
  the README. Keep commands identical in both and reread the issue after edits.
- Disable issues and projects on the repro. Set
  `pull_request_creation_policy=collaborators_only` and tell the user the
  Settings checkbox removes the pull request tab.
