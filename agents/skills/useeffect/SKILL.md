---
name: useeffect
description: Use when writing or reviewing React code with useEffect to spot redundant effects.
---

`scope` defaults to current changes. Apply fixes by default. With `fix=false`,
only propose them.

Follow [You Might Not Need an Effect](https://react.dev/learn/you-might-not-need-an-effect)
for derived state, events, chained updates and parent synchronisation.
Keep effects needed to synchronise with external systems.
