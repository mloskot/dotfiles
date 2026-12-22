#!/bin/bash

if ! command -v "flux" >/dev/null; then
    return
fi

source <(flux completion bash)
