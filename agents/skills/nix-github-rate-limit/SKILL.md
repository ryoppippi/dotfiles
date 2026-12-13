---
name: nix-github-rate-limit
description: Use when Nix or comma fetches from GitHub or hits a GitHub rate limit.
---

Prefix Nix and comma commands with `gh-nix`. If unavailable, set the
`github.com` entry in `NIX_CONFIG`'s `access-tokens` at runtime from
`$(gh auth token)`, `$GITHUB_TOKEN` or `$(ghtkn get)`.
Ask for `gh auth login` only if the chosen source needs it and is signed out.
