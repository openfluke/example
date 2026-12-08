#!/usr/bin/env bash
# shellcheck disable=SC1091
source "$(dirname "$0")/../common.sh"
export WELVET_INSTALL_PROFILE="linux-amd64/webgpu"
export WELVET_GO_ROOT="$(welvet_go_root)"
welvet_bootstrap_cache
welvet_assert_go
export CGO_ENABLED=1
unset GOFLAGS
echo "NOTE: WebGPU needs a capable device at runtime; see openfluke/webgpu." >&2
welvet_echo_env