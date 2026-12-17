#!/usr/bin/env nix
#! nix shell --inputs-from . nixpkgs#nushell --command nu

# The post-* git hooks for this repository, behind one entry point.
#
# git-hooks.nix installs a one-line trampoline as .git/hooks/<name> that execs
# this script with <name> as its first argument. The four post-* hooks all boil
# down to "re-apply what the changed files imply", differing only in the diff
# range that describes what just happened, so they share one implementation
# instead of being four near-copies. pre-commit is hk's, set up from the flake's
# repo-hooks (nix/flake/formatter.nix).
#
# Usage: git-hooks.nu <post-commit|post-checkout|post-merge|post-rewrite> [hook args...]

# Touching any of these means the Nix configuration has to be re-applied.
const NIX_PATTERN = '^(flake\.nix|flake\.lock|nix/|nvim/nvimx-lock/)'
const DICT_PATTERN = '^hex/(dictionary|settings)\.json'

# Paths touched in a diff range. Empty when git cannot resolve the range, which
# is how a missing HEAD^ or ORIG_HEAD has always been treated here.
def changed [range: string]: nothing -> list<string> {
    let result = ^git diff $range --name-only | complete

    if $result.exit_code != 0 {
        []
    } else {
        $result.stdout | lines | where {|path| $path | is-not-empty }
    }
}

# True while a rebase, merge, or cherry-pick is in flight. Those replay commits
# one at a time and only the final state is worth switching to.
def mid-operation []: nothing -> bool {
    let git_dir = ^git rev-parse --git-dir | str trim

    ['rebase-merge', 'rebase-apply', 'MERGE_HEAD', 'CHERRY_PICK_HEAD']
    | any {|entry| $git_dir | path join $entry | path exists }
}

# Re-apply whatever the changed set implies. `occasion` only shapes the message.
# With `remind` the switch is only announced: it asks for sudo, and a pull is
# often run by a tool rather than by hand, so an unattended pull must not raise
# an authentication prompt.
def apply-implied [range: string, occasion: string = '', --remind]: nothing -> nothing {
    let files = changed $range

    if ($files | any {|path| $path =~ $NIX_PATTERN }) {
        # The system should only ever run what main holds; a feature branch or
        # worktree would otherwise activate unmerged configuration.
        if (^git branch --show-current | str trim) != 'main' {
            print $"Nix configuration changed($occasion), but not on main. Skipping switch."
        } else if $remind {
            print $"Nix configuration changed($occasion). Run `just switch` to apply it."
        } else {
            print $"Nix configuration changed($occasion). Applying changes..."
            ^nix run .#switch
        }
    }

    if ($files | any {|path| $path =~ $DICT_PATTERN }) {
        print $"Hex dictionary or settings changed($occasion). Syncing..."
        # The commit has already happened, so a failed sync must not fail the hook.
        do --ignore-errors { ^./hex/dict-sync.nu } | ignore
    }
}

def post-commit []: nothing -> nothing {
    if (mid-operation) {
        return
    }
    apply-implied 'HEAD^..HEAD'
}

# git passes: previous HEAD, new HEAD, and a flag that is 1 for a branch
# checkout and 0 when only files were restored.
def post-checkout [args: list<string>]: nothing -> nothing {
    if ($args | get --optional 2) == '0' or (mid-operation) {
        return
    }
    apply-implied 'HEAD@{1}..HEAD'
}

def post-merge []: nothing -> nothing {
    apply-implied 'HEAD@{1}..HEAD' --remind
}

# git passes either `rebase` or `amend`; amend is post-commit's job.
def post-rewrite [args: list<string>]: nothing -> nothing {
    if ($args | get --optional 0) != 'rebase' {
        return
    }
    apply-implied 'ORIG_HEAD..HEAD' ' after rebase' --remind
}

def main [hook: string, ...args: string]: nothing -> nothing {
    match $hook {
        'post-commit' => (post-commit)
        'post-checkout' => (post-checkout $args)
        'post-merge' => (post-merge)
        'post-rewrite' => (post-rewrite $args)
        _ => {
            print --stderr $"git-hooks: unknown hook ($hook)"
            exit 2
        }
    }
}
