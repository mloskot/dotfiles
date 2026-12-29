#!/bin/bash
source ~/.dotfiles/install/err.sh "${BASH_SOURCE[0]}"
source ~/.dotfiles/install/log.sh "${BASH_SOURCE[0]}"

mkdir -p ~/.local/share/fonts
pushd /tmp || exit 1

pkgs=(0xProto CascadiaMono UbuntuMono)
for pkg in "${pkgs[@]}"; do
  echolog "Installing font: ${pkg}"
  rm -rf "${pkg}.zip" "${pkg}"
  curl -OL "https://github.com/ryanoasis/nerd-fonts/releases/latest/download/${pkg}.zip"
  unzip "${pkg}.zip" -d "${pkg}"
  pushd "${pkg}" || exit 1
  mv ./*.ttf ~/.local/share/fonts
  popd || exit 1
  rm -rf "${pkg}.zip" "${pkg}"
done

popd || exit 1

echolog "Installing font: JetBrains Mono"
curl -fsSL https://raw.githubusercontent.com/JetBrains/JetBrainsMono/master/install_manual.sh | bash

fc-cache

default_font="0xProto Nerd Font Mono"
echolog "Setting ${default_font} as the default monospace font"
gsettings set org.gnome.desktop.interface monospace-font-name "${default_font} 12"
