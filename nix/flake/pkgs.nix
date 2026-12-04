{ inputs, ... }:
{
  perSystem =
    { system, ... }:
    {
      # Overriding the `pkgs` module argument means every `perSystem` module —
      # including treefmt-nix and repo-hooks — sees the overlaid package set.
      _module.args.pkgs = import ../mk-pkgs.nix { inherit inputs system; };
    };
}
