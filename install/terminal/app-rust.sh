#!/bin/bash
source ~/.dotfiles/install/err.sh "${BASH_SOURCE[0]}"
source ~/.dotfiles/install/log.sh "${BASH_SOURCE[0]}"

echolog "Installing Rust"

VERSION="$(curl -fsSL https://api.github.com/repos/rust-lang/rust/releases/latest | grep -Po '"tag_name":\s*"v?\K[0-9]+(\.[0-9]+)+')"

if [[ -d "$HOME/.cargo/env" ]]; then
  . "$HOME/.cargo/env"
fi

installed_ver=""
if command -v rustc &>/dev/null; then
  installed_ver="$(rustc --version | grep -Po '[0-9]+(\.[0-9]+)+' | head -n1)"
fi

if [[ -z "${installed_ver}" ]] || [[ "$(printf '%s\n' "${installed_ver}" "${VERSION}" | sort -V | tail -n1)" != "${installed_ver}" ]]; then
  echolog "Installing Rust ${VERSION}"
  curl --proto '=https' --tlsv1.2 https://sh.rustup.rs -sSf | sh
else
  echolog "Rust ${installed_ver} is up to date"
fi

installed_cmd="$(command -v rustc)"
installed_ver="$(rustc --version)"
echolog "Installed ${installed_cmd} ${installed_ver}"
