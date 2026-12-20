# Antigravity (Neon / Helium / etc.) global rules.
# Global skills are deployed to ~/.gemini/config/skills by agent-skills.nix.
{ lib, ... }:
let
  agentsMdText = import ../agents-md.nix { inherit lib; };
in
assert lib.assertMsg (
  builtins.stringLength agentsMdText < 24000
) "antigravity: global AGENTS.md exceeds the 24,000-byte per-file cap";
{
  home.file.".gemini/config/AGENTS.md".text = agentsMdText;
}
