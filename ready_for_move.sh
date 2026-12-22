#!/bin/bash
# Record what's installed before moving laptops.
# The git, zsh and Sublime configs already live in this repo, so they need no copying.
set -euo pipefail
cd "$(dirname "$0")"

ls "$HOME/repositories" > repositories.txt
brew bundle dump --force --file=Brewfile

echo "Review with 'git diff', and check ~/.zshrc and ~/.gitconfig for local settings worth keeping."
