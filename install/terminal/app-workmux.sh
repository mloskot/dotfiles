#!/bin/bash
source ~/.dotfiles/install/err.sh "${BASH_SOURCE[0]}"
source ~/.dotfiles/install/log.sh "${BASH_SOURCE[0]}"

echolog "Installing workmux"

VERSION=$(curl -fsSL "https://api.github.com/repos/raine/workmux/releases/latest" | grep -Po '"tag_name":\s*"v?\K[0-9.]+')

echolog "Downloading workmux ${VERSION}"

mkdir -p "$HOME/.local/bin"
curl -fsSL -o workmux.tar.gz \
  "https://github.com/raine/workmux/releases/download/v${VERSION}/workmux-linux-amd64.tar.gz"
tar -xzf workmux.tar.gz --directory "$HOME/.local/bin" workmux
rm -f workmux.tar.gz
chmod +x "$HOME/.local/bin/workmux"

installed_cmd="$(command -v workmux)"
installed_ver="$(workmux --version)"
echolog "Installed ${installed_cmd} ${installed_ver}"
