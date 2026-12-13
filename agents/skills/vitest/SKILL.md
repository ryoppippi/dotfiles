---
name: vitest
description: Use when writing, fixing or reviewing Vitest tests.
---

Use `tdd` to decide which behaviours need tests. Run the repository's Vitest
command with `--changed` during development.

- Import APIs unless both [globals](https://vitest.dev/config/globals) and
  `vitest/globals` types are enabled. Use `vi.stubEnv()` with `unstubEnvs: true`
  or `vi.unstubAllEnvs()`. Avoid dynamic imports unless testing dynamic loading.
- Name each `it` for one observable behaviour. Split branches or use `it.each`.
  Keep concrete values and assertions in the test. Extract only noisy fixtures.
- Narrow nullable values with `assert`. Use `.toThrow()` or `.rejects` for errors.
- Prefer JSON assertions. For CLI and table output, check meaningful lines
  explicitly and fix the width for responsive output.

Use snapshots only when generated code is the product. In that case use
`toMatchFileSnapshot`, commit the output with its real extension and compile
or type-check it with the target toolchain.
