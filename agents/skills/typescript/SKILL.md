---
name: typescript
description: Checks type assertions when writing or reviewing TypeScript.
---

- Use `satisfies` for literals, mocks, config, fixtures and expected rows.
  Use `as const satisfies` to preserve exact literals or readonly tuples.
- Keep `as` local to cases `satisfies` cannot express. Never use `as any`.
- Suppress errors with `@ts-expect-error <reason>`. Never use `@ts-ignore`.
