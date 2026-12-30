# Overlaid nixpkgs instance shared by `perSystem` and the host configurations.
# Kept as a plain function instead of a flake module because the darwin and
# Home Manager configurations need it outside of `perSystem`.
{ inputs, system }:
let
  inherit (inputs)
    nixpkgs
    nixpkgs-gifski
    llm-agents
    nix-bun
    bun2nix
    t3-limits
    brew-nix
    omniwm
    nix-index-database
    ;

  isDarwin = builtins.match ".*-darwin" system != null;
in
import nixpkgs {
  inherit system;
  config.allowUnfree = true;
  overlays = [
    (_final: _prev: {
      llm-agents = llm-agents.packages.${system};
    })
    nix-bun.overlays.default
    bun2nix.overlays.default
    (_final: _prev: {
      t3-limits = t3-limits.packages.${system}.default;
    })
    (import ./overlays/default.nix)
    (final: _prev: {
      wt-cli = final.callPackage "${inputs.wt}/package.nix" {
        withGitSubcommands = true;
      };
      comma-auto-pick = final.callPackage ./packages/comma {
        inherit (nix-index-database.packages.${system}) comma-with-db;
      };
    })
  ]
  ++ nixpkgs.lib.optionals isDarwin [
    brew-nix.overlays.default
    omniwm.overlays.default
    (_final: _prev: {
      inherit (nixpkgs-gifski.legacyPackages.${system}) gifski;
    })
  ];
}
