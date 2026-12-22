#!/bin/bash

if ! command -v "kubebuilder" >/dev/null; then
    return
fi

source <(kubebuilder completion bash)
