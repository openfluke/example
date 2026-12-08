#!/usr/bin/env bash
# shellcheck disable=SC1091
source "$(dirname "$0")/../common.sh"
export WELVET_INSTALL_PROFILE="linux-amd64/cuda"
export WELVET_GO_ROOT="$(welvet_go_root)"
welvet_bootstrap_cache
welvet_assert_go
export CGO_ENABLED=1
export GOFLAGS="${GOFLAGS:--tags=welvet_cuda}"
_d="$(welvet_native_dir cuda "$WELVET_GO_ROOT")"
_lib="$_d/libwelvet_cuda.so"
export WELVET_CUDA_LIBRARY="$_lib"
export LD_LIBRARY_PATH="${_d}${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
[[ -f "$_lib" ]] || echo "WARN: missing $_lib — needs NVIDIA driver/CUDA (vendor)" >&2
welvet_echo_env