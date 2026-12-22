#!/bin/bash

if ! command -v "zoxide" >/dev/null; then
    return
fi

# keep the default z command
eval "$(zoxide init bash)"

# replace the cd command
alias cd=z
