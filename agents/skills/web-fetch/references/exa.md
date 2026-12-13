# Exa

Prefer [Exa MCP](https://exa.ai/mcp) for public queries. `web_search_exa`
and `web_fetch_exa` work without a key. Follow the returned offset for
truncated pages.

For [`exa-js`](https://exa.ai/docs/sdks/typescript-sdk-specification.md)
use Bun and `op://keys/EXA_API_KEY/credential`. Follow
[T3 key handling](inside-t3.md#exa-and-tinyfish-keys) inside T3 Code.
Elsewhere batch searches with one `op read` at runtime.
