{
  pkgs,
  config,
  lib,
  homedir,
  dotfilesDir ? "${homedir}/ghq/github.com/ryoppippi/dotfiles",
  system ? null,
  fish-na ? null,
  agentSkillsLib ? null,
  skillRegistry ? null,
  local-skills ? null,
  repoHooksShellHook,
  ...
}:
let
  # Import common helpers once
  helpers = import ../lib/helpers { inherit lib; };
in
{
  imports = [
    # Common packages
    ./packages.nix

    # Git hooks: hk on pre-commit, auto-switching nix config after commits
    (import ./git-hooks.nix {
      inherit
        pkgs
        lib
        dotfilesDir
        repoHooksShellHook
        ;
    })

    # Agent skills for Claude Code (skills from flake inputs)
    (import ./agent-skills.nix {
      inherit
        pkgs
        lib
        agentSkillsLib
        skillRegistry
        local-skills
        config
        ;
    })

    # Program configurations (Claude Code, Codex, Neovim, etc.)
    (import ./programs {
      inherit
        pkgs
        lib
        config
        dotfilesDir
        system
        helpers
        fish-na
        ;
    })

    # Common dotfiles symlinks
    (import ./dotfiles.nix {
      inherit
        pkgs
        lib
        config
        dotfilesDir
        helpers
        ;
    })
  ];

  home.stateVersion = "25.11";

  programs.home-manager.enable = true;
}
