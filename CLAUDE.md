# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

Personal macOS dotfiles, used to carry config from one laptop to the next.

## Commands

There is no build step or test suite. Check edited files with:

```sh
bash -n setup.sh && bash -n ready_for_move.sh
zsh -n .zshrc
git config --file .gitconfig --list
brew bundle check --file=Brewfile   # reports whether anything is not installed
```

- `./setup.sh` sets up a new Mac. It is safe to rerun, but it installs software and changes files in `$HOME`, so it is not a dry-run check.
- `./ready_for_move.sh` records the current machine's state before a move. It overwrites `repositories.txt` and `Brewfile` (with `brew bundle dump`, which discards hand edits), so review `git diff` afterwards.

## How the config is loaded

The repo must live at `~/repositories/dotfiles`: `setup.sh`, `.zshrc` and `.gitconfig` refer to that path.

- **zsh and git are layered, not symlinked.** `~/.zshrc` sources the repo's `.zshrc`, and `~/.gitconfig` pulls in the repo's `.gitconfig` with `include.path`. Shared settings go in the repo, machine-specific ones in the home folder files. Edits here take effect on the live machine (new shell, or the next git command).
- `.gitignore_global` is used through `core.excludesfile` in `.gitconfig`; there is no copy in `$HOME`.
- **Sublime Text is symlinked.** `Preferences.sublime-settings` is linked into Sublime's `Packages/User` folder, unless a settings file already exists there.
- `.bash_profile` is not installed by `setup.sh`. The active shell config is `.zshrc`.
