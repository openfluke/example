#!/usr/bin/env bash
# shellcheck disable=SC1091
source "$(dirname "$0")/../common.sh"
export WELVET_INSTALL_PROFILE="darwin-amd64/pure-go"
export WELVET_GO_ROOT="$(welvet_go_root)"
welvet_bootstrap_cache
welvet_assert_go
export CGO_ENABLED=0
unset GOFLAGS
echo "NOTE: Intel Mac — nativecpp not wired; use pure Go or WebGPU only." >&2
welvet_echo_env