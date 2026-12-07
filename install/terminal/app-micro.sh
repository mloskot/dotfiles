#!/bin/bash
SCRIPT_NAME="${BASH_SOURCE[0]}"
SCRIPT_PATH="$(dirname "$(realpath "${SCRIPT_NAME}")")"
source "${SCRIPT_PATH}/../../err.sh" "${SCRIPT_NAME}"
source "${SCRIPT_PATH}/../../log.sh" "${SCRIPT_NAME}"

PATH=$HOME/.local/bin:$PATH
export PATH

echolog "Installing micro"

VERSION=$(curl -fsSL "https://api.github.com/repos/micro-editor/micro/releases/latest" | grep -Po '"tag_name":\s*"v?\K[0-9.]+')
echolog "Downloading micro ${VERSION}"

curl -fsSL -Lo micro.tar.gz "https://github.com/micro-editor/micro/releases/download/v${VERSION}/micro-${VERSION}-linux64.tar.gz"
mkdir -p ~/.local/bin
tar -xzf micro.tar.gz --directory ~/.local/bin --strip-components=1 "micro-${VERSION}/micro"
rm -f micro.tar.gz

installed_cmd="$(command -v micro)"
installed_ver="$(micro --version)"
echolog "Installed ${installed_cmd} ${installed_ver}"
