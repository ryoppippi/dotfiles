{
  pkgs,
  lib,
  config,
  dotfilesDir,
  helpers,
  fish-na,
  ...
}:
let
  privateHome = ../../../../private/nix/modules/home;
in
{
  imports = [
    # AI tools
    ./ai-tools.nix

    # Fish shell plugin configuration
    (import ./fish {
      inherit
        pkgs
        fish-na
        lib
        config
        ;
    })

    # Claude Code configuration
    (import ./claude-code {
      inherit
        pkgs
        lib
        config
        dotfilesDir
        ;
    })

    # Codex configuration
    (import ./codex {
      inherit
        pkgs
        lib
        config
        dotfilesDir
        ;
    })

    # Antigravity global rules (~/.gemini/config/AGENTS.md)
    ./antigravity

    # GitHub CLI configuration
    (import ./gh.nix {
      inherit
        pkgs
        lib
        config
        ;
    })

    # gh-nix: run commands with GitHub token bridged into Nix access-tokens
    ./gh-nix.nix

    # Git configuration
    (import ./git {
      inherit
        pkgs
        lib
        config
        helpers
        ;
    })

    ./hunk.nix

    # Java (OpenJDK with JAVA_HOME)
    ./java.nix

    # kache: Rust compiler cache shared across worktrees through APFS clones
    ./kache.nix

    # nh: Nix helper CLI (periodic cleanup runs as root in darwin/nh-clean.nix)
    ./nh.nix

    # Neovim configuration
    (import ./neovim {
      inherit
        pkgs
        lib
        config
        dotfilesDir
        helpers
        ;
    })

    # Ghostty terminal configuration
    (import ./ghostty.nix {
      inherit
        pkgs
        lib
        config
        helpers
        ;
    })

    # Bat configuration
    ./bat.nix

    # Direnv configuration with nix-direnv
    ./direnv.nix

    # jj configuration
    (import ./jj.nix {
      inherit
        pkgs
        lib
        config
        helpers
        ;
    })

    # Lazygit configuration
    (import ./lazygit {
      inherit
        pkgs
        lib
        helpers
        config
        ;
    })

    # Pip configuration
    ./pip.nix

    # Vite+ prefers the dev shell's Node.js and package managers
    ./vite-plus.nix
  ]
  ++ (if builtins.pathExists privateHome then [ (import privateHome) ] else [ ]);
}
