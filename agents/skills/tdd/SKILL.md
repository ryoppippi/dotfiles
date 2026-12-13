---
name: tdd
description: Applies TDD when asked for a failing test or regression test.
---

Test observable behaviour through the public interface, using project terms
from `CONTEXT.md` or ADRs. Explore unfamiliar APIs, prototypes and data first.

Prefer the narrowest existing check. If a test would be disposable or require
brittle mocks, a broad harness, slow end-to-end setup, production-only state
or unrelated fixture changes, use a focused reproduction.

## One behaviour at a time

1. **Red** — Reproduce the failure and confirm the reason. If the test passes
   or fails for another reason, fix the test first. Make flaky cases deterministic.
2. **Green** — Make the smallest change that passes. For related bugs, test
   the shared cause once.
3. **Refactor** — Rerun affected tests after each step. Change assertions only
   when the intended behaviour changes.

Use [test design](references/testing.md) to judge coverage,
[test doubles](references/mocking.md) for external dependencies and `vitest`
for Vitest conventions.

Report the failing and passing runs and nearby checks. If you could not
demonstrate the initial failure, explain why and name the closest check.
