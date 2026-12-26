---
name: web-fetch
description: Use when given a URL or asked to look something up on the web, X/Twitter, Bluesky or YouTube.
---

## Search

Start with Codex Web Search in Codex or `WebSearch` in Claude Code.
Follow the global delegation rules for bulky reading. Keep the worker off
the browser and verbatim material in the parent.

- In Claude Code, when sources conflict or need independent verification,
  ask the latest Codex `luna` to use native search and return primary URLs.
- For X search, use Grok's default model and read the URLs with `./tgrab`.
- In T3 Code, use `t3-delegate` in plan mode for either handoff. Elsewhere
  use the [CLI guidance](../telephone/references/outside-t3.md) for `codex exec`
  or `grok -p`.
- If a source is missing, choose [one fallback](references/fallbacks.md).

## Known URL

Run bundled commands from this skill's directory. Send only public URLs to
external readers.

- For a question about a page, use the host's reader (`WebFetch` in Claude Code).
- For full Markdown, prefer the publisher's `.md` or `Accept: text/markdown`.
  For public HTML use keyless [Firecrawl Scrape](https://docs.firecrawl.dev/api-reference/endpoint/scrape).
  Set `onlyMainContent: false` if tables or sections are missing.
  Use `./ax` for local extraction, CSS selectors or rate limits.
- For JavaScript, login or blocked pages, use `ardia browse read <url...>`
  in the user's running Ardia session. Use `ardia browse here --read` for
  their current tab. Without Ardia, try [TinyFish Fetch](references/fallbacks.md)
  for blocked public pages. Reserve [browser automation](references/browser.md)
  for interaction.
- Use `./tgrab <url>` for X and Bluesky posts. For YouTube, transcribe locally
  with `./youtube-transcribe <url> [language]`. Use `./tgrab` for a skim or
  failed audio extraction. Verify names and quotes. Use ElevenLabs Scribe or
  Grok Voice for transcription or speaker labels only on explicit cloud requests.
