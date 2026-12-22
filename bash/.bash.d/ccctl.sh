#!/bin/bash

if ! command -v "ccctl" >/dev/null; then
    return
fi

source <(ccctl completion bash --quiet)
