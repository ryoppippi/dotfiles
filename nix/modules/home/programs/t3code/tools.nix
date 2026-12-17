{ pkgs, codex }:
let
  inherit (pkgs) lib;
  packages = {
    claude = pkgs.claude-code;
    cursor-agent = pkgs.llm-agents.cursor-agent;
    agy = pkgs.llm-agents.antigravity-cli;
    inherit (pkgs.llm-agents) opencode pi;
  };
in
{
  profile = ".local/state/nix/profiles/t3-tools";
  binaries = lib.mapAttrs (_: lib.getExe) packages // {
    inherit codex;
  };
  versions = lib.mapAttrs (_: package: package.version) (
    packages // { inherit (pkgs.llm-agents) codex; }
  );
}
