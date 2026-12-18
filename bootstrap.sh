#!/bin/bash

if [ "$(lsb_release -is 2>/dev/null)" = "Ubuntu" ]; then
  echo "Running Ubuntu"
else
  echo "Distribution $DISTRIB_ID is not supported"
  exit 1
fi

sudo apt-get update >/dev/null
sudo apt-get install -y curl git >/dev/null

echo "Cloning mloskot/dotfiles..."
rm -rf ~/.dotfiles
git clone https://github.com/mloskot/dotfiles.git ~/.dotfiles >/dev/null
if [[ "${DOTFILES_REF:-main}" != "main" ]]; then
  echo "Switching from main branch to ${DOTFILES_REF}"
  cd ~/.dotfiles || exit 1
  git fetch origin "${DOTFILES_REF}" && git checkout "${DOTFILES_REF}"
  cd - || exit 1
fi

echo "Installation starting..."
source ~/.dotfiles/install.sh