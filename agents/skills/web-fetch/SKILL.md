---
name: web-fetch
description: Reads URLs and searches the web, X, Bluesky, and YouTube. Use when the user gives a URL or asks to search the web or look something up.
---

# Web Fetch

With a URL in hand:

- Static page text: `./ax <url>`; `./ax agent-context` has its full guide.
- X/Twitter and Bluesky posts: `./tgrab <url>`; see `./tgrab --help`.
- YouTube transcripts: run `./youtube-transcribe <url> [language]` from this
  skill directory. It transcribes the audio locally with Whisper large-v3
  Q5_0 and prints timestamped subtitles. Pass the spoken language if known.
  The first run caches the model (~1.1 GB) under
  `${XDG_CACHE_HOME:-~/.cache}/web-fetch`.
  - For a quick skim or if audio extraction fails, use `./tgrab <url>` for
    YouTube's available captions.
  - For cloud transcription or speaker labels, use the extracted audio with
    [ElevenLabs Scribe](https://elevenlabs.io/docs/api-reference/speech-to-text/convert)
    or [Grok Voice Transcribe](https://docs.x.ai/developers/model-capabilities/audio/speech-to-text)
    when the user requests cloud processing.
  - Check names and quotations against the source.

Searching, in this order:

1. `exa` — semantic search plus extraction in one call; it returns sources to
   judge rather than a conclusion to trust. [references/exa.md](references/exa.md)
2. `grok -p "<prompt>"` — tweet search through its native X index; feed the URLs
   to `./tgrab` for full content.
3. `codex` — escalation for multi-step digging or synthesis, when exa's results
   are ambiguous, or when exa's 1Password key is unavailable.
   [references/codex.md](references/codex.md)

Inside T3 Code, run grok and codex, and get the exa and TinyFish keys, as
[references/inside-t3.md](references/inside-t3.md) describes.

For JavaScript, login or a blocked `ax` request (401, 403 or bot challenge),
use `ardia browse read <url...>` in the user's running Ardia session.
Use `ardia browse here --read` for the tab the user is viewing.

Without Ardia, use [TinyFish Fetch](references/tinyfish.md) for blocked sites.
Add TinyFish Search alongside `exa` for forum posts, opinions or recent coverage.
For other `ax` or `tgrab` failures, use the host's web tools or `curl`.
Use [browser automation](references/browser.md) only for interaction.

Delegate the reading, not only the fetching: give the whole task to your own
subagent and ask for a digest, so whole pages never enter this context. Two
things stay here: `exa` and TinyFish, whose 1Password keys no Codex sandbox reaches, and anything needed
verbatim, such as API docs, where a digest rewrites the exact names you came for.
