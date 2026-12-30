#!/bin/bash

if ! command -v "git" >/dev/null; then
  return
fi

GIT_EDITOR=nvim
export GIT_EDITOR

# easy signing in terminal
GPG_TTY=$(tty)
export GPG_TTY

# git
alias g='git'
alias gad='git add'
alias gada='git add -A'
alias gbr='git branch'
alias gbra='git branch -a'
alias gbrv='git branch -vv'
alias gci='git commit --signoff'
alias gcia='git commit --amend --signoff'
alias gciae='git commit --amend --no-edit --signoff'
alias gco='git checkout'
alias gcp='git cherry-pick'
alias gcpm='git cherry-pick -x -e -m1'
alias gcpx='git cherry-pick -x -e'
alias gd='git diff'
alias gds='git diff --staged'
alias ghs='git log --pretty=format:"%h %ad | %s%d [%an]" --graph --date=short'
alias gl='git log --pretty=format:"%C(yellow)%h %C(green)%ad %C(yellow)%cd%Cred%d %Creset%s%Cblue [%cn]" --color --decorate --date=short --max-count 30'
alias gla='git log --pretty=format:"%C(yellow)%h %C(green)%ad %C(yellow)%cd%Cred%d %Creset%s%Cblue [%cn]" --color --decorate --date=short --max-count 30 --all'
alias glg='git  log --pretty=format:"%C(yellow)%h %C(green)%ad %C(yellow)%cd%Cred%d %Creset%s%Cblue [%cn]" --color --decorate --date=short --max-count 30 --all --graph'
alias glo='git log  --color --graph --oneline --date=iso'
alias gmb='git merge --log --no-ff'
alias gph='git push'
alias gpl='git pull'
alias gpr='git pull --rebase'
alias grs='git reset'
alias grt='git remote -v'
alias gsh='git show'
alias gst='git status'
alias gsts='git submodule status'
alias gsw='git switch'
alias gwo='git show --date=iso --pretty=fuller --show-signature --no-patch'

alias wip='git add -A && git commit -m "WIP: non-verifed - $(date +%Y-%m-%dT%H:%M:%S)" --no-verify'
alias vwip='git add -A && git commit -m "WIP: verified - $(date +%Y-%m-%dT%H:%M:%S)" --verify'

## Git Custom Comands
### Git Goes Back to Main (updating and deleting previous topic branch, if merged)
alias ggbm='git switch main && git pull origin main && git br -d @{-1} && git fetch --all --prune'
if [[ -f "/mnt/c/Windows/System32/cmd.exe" ]]; then
  alias fork='/mnt/c/Windows/System32/cmd.exe /c "%USERPROFILE%\AppData\Local\Fork\Fork.exe "$(wslpath -w -a .)'
fi
alias gu='gitui'
alias lg='lazygit'

function git-watch() {
  watch -ct -n1 git --no-pager log --color --all --oneline --decorate --graph
}
