#!/usr/bin/env bats

load '../scripts/sandbox.sh'

setup() {
    sandbox_home="$(mktemp -d)"
}

teardown() {
    rm -rf "${sandbox_home}"
}

@test "prepare links configs into the sandbox home" {
    run sandbox_prepare "${sandbox_home}" "${DOTFILES_REPO}"
    [ "$status" -eq 0 ]
    for f in .bashrc .bash_aliases .bash.d .bash_profile .tmux.conf .vimrc \
        .config/starship.toml .config/nvim; do
        [ -e "${sandbox_home}/${f}" ]
    done
}

@test "sandbox shell sees only the sandbox home" {
    sandbox_prepare "${sandbox_home}" "${DOTFILES_REPO}"
    run env -i HOME="${sandbox_home}" PATH="${PATH}" bash --noprofile --norc -c 'echo "$HOME"'
    [ "$output" = "${sandbox_home}" ]
}

@test "unknown argument fails" {
    run sandbox_main --bogus
    [ "$status" -eq 1 ]
}
