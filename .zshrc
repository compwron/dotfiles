# Sourced from ~/.zshrc, which holds machine-specific settings.

# startup banner
whoami
date
uptime

# asdf (0.16+ only needs its shims on PATH)
export PATH="${ASDF_DATA_DIR:-$HOME/.asdf}/shims:$PATH"

# history
HISTSIZE=5000
SAVEHIST=5000
setopt HIST_IGNORE_ALL_DUPS

# git
alias gcom="git checkout main"
alias gpr="git pull --rebase"
alias gb="git branch"
alias gco="git checkout"
alias gaa="git add -A"
alias gcaa="git commit --amend -C HEAD"
alias gic="git commit -m"
alias gfile="git show --name-only"
alias gitloc="git ls-files | xargs wc -l"
alias gs="git status"
alias log="git log --pretty=format:'%Cgreen%ad%Creset %C(yellow)%h%Creset%C(yellow)%d%Creset %s %C(cyan)[%an]%Creset %Cred(%ar)%Creset' --date=short --graph" # hides macOS's /usr/bin/log
alias glog="git log --oneline --decorate --color --graph"

# other
alias c="claude"
alias s="open -a 'Sublime Text'"
alias h="history 1 | grep " # plain `history` only lists recent entries in zsh
alias profile="s ~/repositories/dotfiles/.zshrc"
alias profilesrc="source ~/.zshrc"
alias rep="cd ~/repositories"
alias hi="ping 8.8.8.8"
alias hai="traceroute 8.8.8.8"
alias chrome="open -a 'Google Chrome'"
alias ll="ls -l"
alias shrug="echo \"¯\_(ツ)_/¯\" | pbcopy"
alias serial="ioreg -l | grep IOPlatformSerialNumber"
alias myip="ifconfig | grep 'inet ' | grep -v 127.0.0.1 | cut -d\   -f2"
alias path='echo -e ${PATH//:/\\n}' # view $PATH with linebreaks
alias psa="ps aux | grep -i "
alias tarthis="tar -pczf "
alias untar="tar -zxvf "
