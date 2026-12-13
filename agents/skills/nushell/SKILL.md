---
name: nushell
description: Use when writing or reviewing Nushell, the default for new scripts here.
---

Read the relevant [Nushell book](https://www.nushell.sh/book/thinking_in_nu.html)
and [style guide](https://www.nushell.sh/book/style_guide.html). Verify against
the installed version with `nu -c 'help <command>'` and `nu --ide-check 10 <file>`.
Format with `nufmt <file>`.

- Use typed commands and `def main`. Fail with `error make`.
- Transform records and tables with built-in filters. Prefer functional
  pipelines over mutable accumulators and `match` for branching on shape.
- Parse external output immediately and serialise only at the boundary.
  Keep `datetime` and `duration` values typed. Convert to UTC explicitly
  when required.
- Place scripts beside their consumer. In CI, pin `hustcer/setup-nu`'s
  Nushell version and use `shell: nu {0}` as in
  `.github/workflows/_update-flake-reusable.yaml`.
