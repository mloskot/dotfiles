#!/bin/bash
source ~/.dotfiles/install/err.sh "${BASH_SOURCE[0]}"
source ~/.dotfiles/install/log.sh "${BASH_SOURCE[0]}"

echolog "Installing worktrunk"

VERSION=$(curl -fsSL "https://api.github.com/repos/max-sixty/worktrunk/releases/latest" | grep -Po '"tag_name":\s*"v?\K[0-9.]+')

echolog "Downloading worktrunk ${VERSION}"

mkdir -p "$HOME/.local/bin"
curl -fsSL -o worktrunk.tar.xz \
  "https://github.com/max-sixty/worktrunk/releases/download/v${VERSION}/worktrunk-x86_64-unknown-linux-musl.tar.xz"
tar -xJf worktrunk.tar.xz --directory "$HOME/.local/bin" --strip-components=1 \
  "worktrunk-x86_64-unknown-linux-musl/wt" \
  "worktrunk-x86_64-unknown-linux-musl/git-wt"
rm -f worktrunk.tar.xz
chmod +x "$HOME/.local/bin/wt" "$HOME/.local/bin/git-wt"

installed_cmd="$(command -v wt)"
installed_ver="$(wt --version)"
echolog "Installed ${installed_cmd} ${installed_ver}"
