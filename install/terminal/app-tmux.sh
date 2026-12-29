#!/bin/bash
source ~/.dotfiles/install/backup.sh
backup_file ~/.tmux.conf

source ~/.dotfiles/install/err.sh "${BASH_SOURCE[0]}"
source ~/.dotfiles/install/log.sh "${BASH_SOURCE[0]}"

echolog "Installing tmux"

if ! command -v "tmux" &>/dev/null; then
  sudo apt update -y
  sudo apt install -y tmux tmuxp
  mkdir -p ~/.tmux/plugins
fi

installed_cmd="$(command -v tmux)"
installed_ver="$(tmux -V)"
echolog "Installed ${installed_cmd} ${installed_ver}"

echolog "Installing tmux plugin manager (tpm)"
rm -rf ~/.tmux/plugins/tpm
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm

echolog "Run <leader>+I to install tmux plugins inside tmux"
