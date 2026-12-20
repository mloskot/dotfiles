# Shell configuration sandbox

`sandbox.sh` starts a shell with a throwaway `HOME`, so you can try the bash,
tmux, starship, nvim and vim configuration without touching the real home directory.

It does not run any installers. Tools are taken from the host `PATH`;
only their configuration is isolated.

## Usage

```bash
scripts/sandbox.sh                # working tree, uncommitted changes included
scripts/sandbox.sh -w             # clean git worktree of HEAD
scripts/sandbox.sh -w my-branch   # git worktree of any branch or commit
scripts/sandbox.sh -h             # help
```

## What it does

1. Creates a temporary `HOME` and links `.dotfiles` into it.
2. Links configuration of these applications into the temporary `HOME`:
   bash, tmux, starship, nvim, vim.
3. Starts `env -i … bash -l -i` with that `HOME`.
   `TMUX_TMPDIR` points to the temporary `HOME`,
   so tmux in the sandbox cannot attach to your real sessions.

## Exiting

Type `exit` or press `Ctrl+D`.
The script then removes the temporary `HOME` and any worktree.

If tmux is running in the sandbox, exit it first (`Ctrl+D` in each pane or `tmux kill-server`).

If the terminal was killed and cleanup did not run:

```bash
rm -rf /tmp/dotfiles-sandbox.*
git worktree prune
```

## Notes

- The default mode links your working tree. Edits to files in the repository
  are visible after starting a new sandbox.
- tmux plugins (tpm) are not installed in the sandbox.
  nvim downloads its plugins on first start into the temporary `HOME`.
- Isolation covers `HOME` and the environment only.
  Anything written to absolute paths outside `HOME` is not isolated.
