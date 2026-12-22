#!/bin/bash

if ! command -v "atuin" >/dev/null; then
    return
fi

if [[ -d $HOME/.atuin/bin ]]; then
    PATH=$PATH:$HOME/.atuin/bin
    export PATH
fi

export ATUIN_NOBIND="true"
eval "$(atuin init bash)"

# bind to ctrl-r, add any other bindings you want here too
bind -x '"\C-r": __atuin_history'
