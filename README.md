# My zsh files

## Layout

`init.zsh` sources every `conf.d/NN-name.zsh` in numeric order, compiling
each one to a `.zwc` the first time it changes. Each stage is a plain file that
runs top to bottom: the number in its name is the only thing that sets its order.

| Stage | Purpose |
|---|---|
| `00-core` | helpers (`is_darwin`, `is_linux`), Oh-My-Zsh vars, colors |
| `10-env` | environment variables (PATH lives in `~/.zprofile`, via chezmoi) |
| `20-secrets` | `~/.secrets.env` |
| `30-zim` | zim modules (`~/.zimrc`), zstyles, prompt |
| `40-options` | `setopt`, key bindings |
| `50-tools` | fzf, sgpt, devbox |
| `60-completions` | generated completions |
| `70-aliases` | aliases and small helpers |
| `80-work` | `work/$WORK/init.zsh` when `$WORK` is set |
| `90-tmux` | start tmux servers / attach (skipped inside tmux) |

- Add a stage: create `conf.d/NN-name.zsh`.
- Disable a stage: rename it so it no longer ends in `.zsh` (e.g. `.zsh.off`).
- Profile startup: `ZSH_PROFILE=1 zsh -i -c exit`.

## TODOs

- [x] Change PATH ordering to be deterministic
    > Idea: Create a sort of path lockfile with how the PATH should look like
    > and compare at the end how it actually looks
- [x] Remove SDKMAN
- [x] Remove asdf
- [x] Split config into numbered stages (`conf.d/`)
