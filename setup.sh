#!/bin/bash
# Set up a new Mac from this repo. Safe to run more than once.
set -euo pipefail

DOTFILES="$HOME/repositories/dotfiles"
if [ "$(cd "$(dirname "$0")" && pwd -P)" != "$(cd "$DOTFILES" 2>/dev/null && pwd -P)" ]; then
  echo "Clone this repo to $DOTFILES first: the configs refer to that path." >&2
  exit 1
fi

# Homebrew (also installs the Xcode command line tools)
if ! command -v brew >/dev/null && [ ! -x /opt/homebrew/bin/brew ]; then
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
fi
if ! command -v brew >/dev/null; then
  eval "$(/opt/homebrew/bin/brew shellenv)"
fi
if ! grep -qs 'brew shellenv' "$HOME/.zprofile"; then
  echo "eval \"\$($(command -v brew) shellenv)\"" >> "$HOME/.zprofile"
fi
brew bundle --file="$DOTFILES/Brewfile"

# git: include the shared config, leaving ~/.gitconfig for machine-specific settings
if ! git config --global --get-all include.path | grep -qxF '~/repositories/dotfiles/.gitconfig'; then
  git config --global --add include.path '~/repositories/dotfiles/.gitconfig'
fi

# zsh: source the shared config, leaving ~/.zshrc for machine-specific settings
if ! grep -qsF 'repositories/dotfiles/.zshrc' "$HOME/.zshrc"; then
  printf '\n# shared config from the dotfiles repo\nsource "$HOME/repositories/dotfiles/.zshrc"\n' >> "$HOME/.zshrc"
fi

# Sublime Text settings (an existing file is left alone)
SUBLIME="$HOME/Library/Application Support/Sublime Text/Packages/User"
mkdir -p "$SUBLIME"
if [ ! -e "$SUBLIME/Preferences.sublime-settings" ]; then
  ln -s "$DOTFILES/Preferences.sublime-settings" "$SUBLIME/Preferences.sublime-settings"
elif [ ! -L "$SUBLIME/Preferences.sublime-settings" ]; then
  echo "Kept existing Sublime settings; remove them and rerun to link the repo's."
fi

echo "Done. Open a new terminal to pick up the changes."
