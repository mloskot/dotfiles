#!/bin/bash

if ! command -v "git-fuzzy" >/dev/null; then
    return
fi


if [[ -d "${HOME}/.git-fuzzy" ]]; then
    export PATH="${HOME}/.git-fuzzy/bin:$PATH"
fi
