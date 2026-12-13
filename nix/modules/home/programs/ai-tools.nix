{
  pkgs,
  lib,
  config,
  dotfilesDir,
}:
let
  tools = import ./t3code/tools.nix {
    inherit pkgs;
    codex = "${config.xdg.dataHome}/codex-signed/bin/codex";
  };

  # Keep completions and companion tools from the pinned packages. Only their
  # entry points should follow the independently updated profile.
  launchers = pkgs.symlinkJoin {
    name = "ai-tool-launchers";
    paths = lib.mapAttrsToList (
      name: pinned:
      pkgs.writeShellScriptBin name ''
        candidate="$HOME/${tools.profile}/bin/${name}"
        if [[ -x "$candidate" ]]; then
          exec "$candidate" "$@"
        fi
        exec ${pinned} "$@"
      ''
    ) tools.binaries;
    postBuild = ''
      ln -s opencode "$out/bin/opencode2"
    '';
  };
in
{
  home.packages = [
    (lib.hiPrio launchers)
    (pkgs.writeShellApplication {
      name = "t3-update";
      runtimeInputs = [ pkgs.just ];
      text = ''
        if [ "$#" -ne 0 ]; then
          echo "usage: t3-update" >&2
          exit 2
        fi
        exec just --justfile ${lib.escapeShellArg "${dotfilesDir}/justfile"} update-t3-tools
      '';
    })
    pkgs.llm-agents.grok
    pkgs.llm-agents.pi
    pkgs.t3-limits
  ];
}
