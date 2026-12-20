#!/bin/bash
# Try shell configuration (bash, tmux, starship, nvim, vim) in a throwaway HOME.
# It does not run any installers and it does not touch the real home directory.
# Tools are taken from the host PATH, only their configuration is isolated.

DOTFILES_REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

function sandbox_usage
{
    echo "Usage: $0 [-w|--worktree [REF]] [-h|--help]"
    echo "  (default)         Use the working tree, uncommitted changes included"
    echo "  -w|--worktree REF Use a clean git worktree of REF (default: HEAD)"
    echo "  -h|--help         Show help for $0"
}

# sandbox_prepare SANDBOX_HOME DOTFILES_DIR
# Symlinks DOTFILES_DIR as SANDBOX_HOME/.dotfiles and links the configuration files
function sandbox_prepare
{
    local home="$1" src="$2"
    local cfg="${home}/.dotfiles/config"

    mkdir -p "${home}/.config" "${home}/.local/bin"
    ln -s "${src}" "${home}/.dotfiles"
    ln -s "${cfg}/bash/dot-bashrc" "${home}/.bashrc"
    ln -s "${cfg}/bash/dot-bash_aliases" "${home}/.bash_aliases"
    ln -s "${cfg}/bash/dot-bash.d" "${home}/.bash.d"
    ln -s "${cfg}/bash/dot-bash_profile" "${home}/.bash_profile"
    ln -s "${cfg}/tmux/dot-tmux.conf" "${home}/.tmux.conf"
    ln -s "${cfg}/starship/starship.toml" "${home}/.config/starship.toml"
    ln -s "${cfg}/nvim" "${home}/.config/nvim"
    ln -s "${cfg}/vim/.vimrc" "${home}/.vimrc"
}

function sandbox_run
{
    local home="$1"
    env -i \
        HOME="${home}" USER="${USER}" LOGNAME="${USER}" TERM="${TERM:-xterm-256color}" \
        TMUX_TMPDIR="${home}" \
        PATH="${PATH}" \
        bash -l -i
}

function sandbox_main
{
    local mode=live ref=HEAD
    while [[ $# -gt 0 ]]; do
        case $1 in
            -w|--worktree)
                mode=worktree
                if [[ -n "${2:-}" && "$2" != -* ]]; then ref=$2; shift; fi
                ;;
            -h|--help) sandbox_usage; return 0;;
            *) echo "Unknown argument: $1" >&2; sandbox_usage >&2; return 1;;
        esac
        shift
    done

    local home src="${DOTFILES_REPO}" worktree=""
    home=$(mktemp -d "${TMPDIR:-/tmp}/dotfiles-sandbox.XXXXXX") || return 1

    if [[ $mode == worktree ]]; then
        worktree="${home}.worktree"
        if ! git -C "${DOTFILES_REPO}" worktree add --detach "${worktree}" "${ref}" >&2; then
            rm -rf "${home}"
            return 1
        fi
        src="${worktree}"
    fi

    sandbox_prepare "${home}" "${src}"
    echo "Sandbox HOME: ${home} (${mode}${worktree:+ ${ref}}). Type 'exit' to leave and clean up." >&2

    sandbox_run "${home}" && status=$? || status=$?

    if [[ -n "${worktree}" ]]; then
        git -C "${DOTFILES_REPO}" worktree remove --force "${worktree}"
    fi
    rm -rf "${home}"
    return "${status}"
}

if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
    sandbox_main "$@"
fi
