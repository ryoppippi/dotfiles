# Repro and issue

Include `README.md`, `LICENSE`, `.gitignore` excluding `node_modules`,
`package.json` with `license` and `packageManager`, the lockfile, config,
minimal sources and `repro.js`.

## README order

1. Name the symptom and link the issue. Include exact versions.
2. **Steps** — installation, both scripts and the failing source.
3. **Expected** — baseline output and relevant generated code.
4. **Actual** — error and cause.
5. **Analysis** — hypothesis, commit and verification limits.
6. **How it was found** — anonymised setup, what passed and failed, and
   which layers the repro omits.
7. **Files** — explain the config switch.

## Issue

Title with the symptom and error text. Use **What happens** (source),
**Cause** (generated code comparison), **Analysis**, **Reproduction** (link
and three commands), **Versions** and **How it was found**. Keep shared text
in sync with the README. Create and edit using `--body-file <file>`.
