#!/bin/bash

# Most my WSL environments are set with appendWindowsPath=false in /etc/wsl.conf,
# so VS Code interoperability between Windows and WSL needs to be re-enabled.
if [[ -n "${WSL_DISTRO_NAME}" ]]; then
  if ! command -v "code" >/dev/null; then
    vscode_bin='/mnt/c/Program Files/Microsoft VS Code/bin'
    if [ -d "$vscode_bin" ]; then
      case ":$PATH:" in
        *":$vscode_bin:"*) ;;
        *) export PATH="$PATH:$vscode_bin" ;;
      esac
    fi
    unset vscode_bin
  fi
fi
