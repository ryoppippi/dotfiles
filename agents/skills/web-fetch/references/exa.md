# Exa

Use Bun and the `exa-js` TypeScript SDK. Check exact option names in the
[SDK specification](https://exa.ai/docs/sdks/typescript-sdk-specification.md).
On `search`, nest `text`, `highlights` and `summary` under `contents`.
On `getContents`, pass them at the top level.

Use `op://keys/EXA_API_KEY/credential`. Follow [T3 key handling](inside-t3.md#exa-and-tinyfish-keys)
inside T3 Code. Elsewhere batch all searches into one script with a single
`op read` at runtime.
