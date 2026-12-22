#!/bin/bash

if ! command -v "cargo" >/dev/null; then
    return
fi

if test ! -f "$HOME/.cargo/env"; then
    return
fi

#shellcheck disable=SC1091
source "$HOME/.cargo/env"
