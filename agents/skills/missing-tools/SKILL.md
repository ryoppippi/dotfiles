---
name: missing-tools
description: Runs missing commands without a global installation.
---

Try `, <command>`, then `direnv exec . <command>`, then
`nix run nixpkgs#<package> -- <args>`. If comma picks the wrong package,
list providers with `, -p <command>` and select one explicitly with Nix.

For missing interpreters, use the shebang to choose the package for
`nix shell nixpkgs#<package> --command ./<script>`.
Use `nix-github-rate-limit` for GitHub fetches.
