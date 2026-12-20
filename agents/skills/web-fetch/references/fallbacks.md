# Search and fetch fallbacks

Use one service for the missing evidence. Prefer keyless or connected tools.

- Use [Parallel MCP](https://docs.parallel.ai/integrations/mcp/quickstart)
  for missing primary sources (`web_search`) or full pages (`web_fetch`).
  Both work without signing in.
- Use [Exa MCP](https://exa.ai/mcp) for semantic matches with extracts.
  `web_search_exa` and `web_fetch_exa` work without a key. Follow the
  returned offset for truncated pages.
- Use the host's TinyFish Search for discussions or recent coverage.
  For blocked public pages, use [TinyFish Fetch](https://docs.tinyfish.ai/fetch-api/reference.md)
  with `ttl` set to `0`. Request links separately if the Markdown omits them.

## Direct API calls

If `~/.config/agent-skills/web-fetch-proxy.md` exists (or `EXA_BASE_URL` /
`TINYFISH_*_BASE_URL` are set), use those local loopback proxy endpoints with
their placeholder key instead of reading secrets via `op read`.

Otherwise, keep keys in the parent. Use Bun and [`exa-js`](https://exa.ai/docs/sdks/typescript-sdk-specification.md)
with `op://keys/EXA_API_KEY/credential`. For TinyFish [Search](https://docs.tinyfish.ai/search-api/reference.md)
or Fetch use `op://Employee/TINYFISH_API_KEY/credential`.

Outside T3 Code, batch requests with one `op read` at runtime. In T3 Code,
read each required key once with `op read`, `umask 077` and a 15-second
timeout. Write only to `~/.t3/userdata/secrets/files/<task>-<service>-key`.
On failure or timeout, ask once with `request_secret` and `delivery: "file"`.
Pass only the file path to agents. Delete files you wrote at task end.
