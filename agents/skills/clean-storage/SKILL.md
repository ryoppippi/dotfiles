---
name: clean-storage
description: Use when asked to free disk space, clear caches or prune finished worktrees.
model: haiku
context: fork
---

Compare `df -h /` before and after. Run the listed cleanup without asking.
Skip missing tools. Report space freed, failures and anything kept. For
anything else, measure with `dust` and ask first. Protect `~/.cache/.bun`,
simulator devices, Xcode archives and browser profiles.

## Caches

- `uv cache clean`, `bun pm cache rm`, `npm cache clean --force`,
  `brew cleanup --prune=all -s` and `xcrun simctl delete unavailable`
- `pnpm store prune --store-dir <dir>` for each existing store in
  `~/.local/share/pnpm/store` and `~/Library/pnpm/store`, then remove
  `~/Library/Caches/pnpm`
- Remove `code_sign_clone.*` under
  `$(getconf DARWIN_USER_TEMP_DIR)/../X/com.google.Chrome.code_sign_clone`
  only if no running process starts there (`ps -axo command=`).
- Remove `~/.cargo/registry/cache`, `~/.cargo/registry/src`, `~/.cargo/git/checkouts`,
  `~/Library/Caches/go-build`, `~/Library/Developer/Xcode/DerivedData`,
  `~/Library/Developer/Xcode/iOS DeviceSupport`, `~/Library/Developer/CoreSimulator/Caches`,
  `~/Library/Caches/com.apple.dt.Xcode` and `~/Library/Caches/ms-playwright`.

## Worktrees and Nix

Run `scripts/clean-worktrees.nu --keep ~/.t3/worktrees` from this skill's
directory. Keep every worktree it retains. If T3 still dominates, report its
size and `storageCleanup` policy in `nix/modules/home/programs/t3code/default.nix`.

Leave garbage collection to `nh-clean`. If `/var/db/nh-clean.stamp` is missing
or over two days old and `pgrep -f 'nh clean'` finds no run, report the last
error in `/var/log/nh-clean.log` and suggest
`! sudo nh clean all --keep-since 7d --keep 3 --optimise`.
