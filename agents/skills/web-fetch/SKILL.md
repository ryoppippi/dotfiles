---
name: web-fetch
description: Use when given a URL or asked to look something up on the web, X/Twitter, Bluesky or YouTube.
---

## Search

Prefer Codex Web Search when available. Delegate bulky reading to a native
subagent without a browser. Keep verbatim material in the parent.

- Use [Exa](references/exa.md) for semantic search with extracts or when
  Codex search is unavailable. Add [TinyFish](references/tinyfish.md) for
  discussions or recent coverage. Keep API keys in the parent.
- For X search, use Grok and read the resulting URLs with `./tgrab`.
- In T3 Code, follow [provider and key handling](references/inside-t3.md).
  Elsewhere use `grok -p` for Grok or `ask-other-agent` to reach Codex
  from another harness.

## Known URL

Run bundled commands from this skill's directory. Send only public URLs to
external readers.

- Prefer the publisher's Markdown (`.md` or `Accept: text/markdown`).
  For public HTML use keyless [Firecrawl Scrape](https://docs.firecrawl.dev/api-reference/endpoint/scrape).
  Set `onlyMainContent: false` if tables or sections are missing.
  Use `./ax` for local extraction, CSS selectors or rate limits.
- For JavaScript, login or blocked pages, use `ardia browse read <url...>`
  in the user's running Ardia session. Use `ardia browse here --read` for
  their current tab. Without Ardia, try [TinyFish Fetch](references/tinyfish.md)
  for blocked public pages. Reserve [browser automation](references/browser.md)
  for interaction.
- Use `./tgrab <url>` for X and Bluesky posts. For YouTube, transcribe locally
  with `./youtube-transcribe <url> [language]`. Use `./tgrab` for a skim or
  failed audio extraction. Verify names and quotes. Use ElevenLabs Scribe or
  Grok Voice for transcription or speaker labels only on explicit cloud requests.
- For other failures, use the host's web tools or `curl`.
