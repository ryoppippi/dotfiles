## Git

- Stage explicit paths and commit from the index. Never `git add -A` / `.` / `--all` / `-u` or `git commit -a`: the working tree can hold local or private changes that must not be committed.
- Staging for `nix run .#switch` (flakes only see tracked files) is not staging for a commit. Before committing, check `git diff --cached --stat` and unstage whatever the task did not touch.
- If the current directory is already a linked worktree, stay in it. For worktree lifecycle and PR checkouts, use the `worktree` skill rather than raw `git worktree` or `gh pr checkout`.
- Use `create-pr` when opening a PR or stack. Repeat its title check for every PR involved before merging or queuing.
