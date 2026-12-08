#!/usr/bin/env bash
# shellcheck disable=SC1091
source "$(dirname "$0")/../common.sh"
export WELVET_INSTALL_PROFILE="darwin-arm64/pure-go"
export WELVET_GO_ROOT="$(welvet_go_root)"
welvet_bootstrap_cache
welvet_assert_go
export CGO_ENABLED=0
unset GOFLAGS
welvet_echo_env