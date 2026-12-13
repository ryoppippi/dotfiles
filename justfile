set positional-arguments

[private]
default:
    @just --list

# Build and apply the darwin (macOS) or Home Manager (Linux) config
switch *args:
    gh-nix nix run .#switch -- "$@"

# Build without applying
build *args:
    gh-nix nix run .#build -- "$@"

# Update every flake input
update:
    gh-nix nix run .#update

# Update only the llm-agents input
update-ai-tools:
    gh-nix nix run .#update-ai-tools

# Refresh the AI CLIs for T3 Code and the terminal without sudo
update-t3-tools:
    gh-nix nix run --no-write-lock-file .#update-t3-tools

# Re-resolve the external skill pins in registry/sources/
skills-sources-lock:
    gh-nix nix run .#skills-sources-lock

# Pin new Neovim plugins with nvimx (--update moves them all)
nvim-lock *args:
    gh-nix nix run .#nvim-lock -- "$@"

# Run treefmt (--fail-on-change is what CI runs)
fmt *args:
    nix run .#fmt -- "$@"
