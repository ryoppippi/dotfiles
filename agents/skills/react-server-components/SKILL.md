---
name: react-server-components
description: Use when writing or reviewing React Server Components (RSC) or 'use client' boundaries.
---

`scope` defaults to current changes. Apply fixes by default. With `fix=false`,
only propose them.

Read [React Server Components](https://react.dev/reference/rsc/server-components)
and [Next.js composition patterns](https://nextjs.org/docs/app/building-your-application/rendering/composition-patterns).
Keep `'use client'` close to interactivity and server-only work on the server.
Check prop serialisability across the boundary. Allow
[Server Function references](https://react.dev/reference/rsc/use-server).
