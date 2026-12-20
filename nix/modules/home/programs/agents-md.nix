# Builds the flattened global AGENTS.md text for agents that do not resolve
# Claude Code's `@~/.config/claude/shared/...` imports (Codex, Antigravity).
{ lib }:
let
  sharedFragments = [
    ../../../../agents/shared/tools.md
    ../../../../agents/shared/nix.md
    ../../../../agents/shared/code-comments.md
    ../../../../agents/shared/command-privacy.md
    ../../../../agents/shared/git.md
    ../../../../agents/shared/delegate-work.md
  ];

  dropClaudeImports =
    text:
    let
      kept = lib.filter (line: !(lib.hasPrefix "@~/.config/claude/shared/" line)) (
        lib.splitString "\n" text
      );
      # Each import sits in its own paragraph, so removing them leaves a run of
      # blank lines where the import block was.
      squashed = lib.foldl' (
        acc: line: if line == "" && acc != [ ] && lib.last acc == "" then acc else acc ++ [ line ]
      ) [ ] kept;
    in
    lib.concatStringsSep "\n" squashed;
in
lib.concatStringsSep "\n" (
  [ (dropClaudeImports (builtins.readFile ../../../../agents/AGENTS.md)) ]
  ++ map builtins.readFile sharedFragments
)
