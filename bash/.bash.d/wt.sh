#!/bin/bash

if ! command -v "wt" >/dev/null; then
    return
fi

eval "$(command wt config shell init bash)"
