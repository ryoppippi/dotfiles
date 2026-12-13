{ constants, ... }:
{
  perSystem =
    {
      pkgs,
      lib,
      writeNu,
      ...
    }:
    let
      inherit (pkgs.stdenv.hostPlatform) isDarwin;
      inherit (pkgs.llm-agents) codex;
      signedDir = "${constants.darwinHomedir}/.local/share/t3-tools/${baseNameOf (toString codex)}";
      signCodex = import ../../modules/home/programs/codex/sign.nix {
        inherit pkgs;
        directory = signedDir;
        requireIdentity = true;
      };
      tools = import ../../modules/home/programs/t3code/tools.nix {
        inherit pkgs;
        codex = if isDarwin then "${signedDir}/bin/codex" else lib.getExe codex;
      };
    in
    {
      packages.t3-tools = pkgs.linkFarm "t3-tools" (
        lib.mapAttrs' (name: exe: lib.nameValuePair "bin/${name}" exe) tools.binaries
        // {
          "versions.json" = pkgs.writeText "t3-versions.json" (builtins.toJSON tools.versions);
        }
        // lib.optionalAttrs isDarwin { sign-codex = lib.getExe signCodex; }
      );

      apps.update-t3-tools = {
        type = "app";
        program = toString (
          writeNu "update-t3-tools" ''
            def main [] {
              let profile = $env.HOME | path join "${tools.profile}"
              let tmp = mktemp --directory | path expand
              try {
                let lock = $tmp | path join flake.lock
                let bundle = $tmp | path join tools
                ^nix flake update llm-agents nix-claude-code --output-lock-file $lock
                ^nix build --reference-lock-file $lock --no-write-lock-file --out-link $bundle .#t3-tools
                ${lib.optionalString isDarwin "run-external ($bundle | path join sign-codex)"}
                for name in ${builtins.toJSON (builtins.attrNames tools.binaries)} {
                  ^${pkgs.coreutils}/bin/test -x ($bundle | path join bin $name)
                }
                mkdir ($profile | path dirname)
                ^nix build --no-link --profile $profile ($bundle | path expand)
                print "Active versions for new T3 Code and terminal sessions"
                open ($profile | path join versions.json)
              } finally {
                rm --recursive $tmp
              }
            }
          ''
        );
      };
    };
}
