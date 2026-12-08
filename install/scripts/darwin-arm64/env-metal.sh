#!/usr/bin/env bash
# shellcheck disable=SC1091
source "$(dirname "$0")/../common.sh"
export WELVET_INSTALL_PROFILE="darwin-arm64/metal"
export WELVET_GO_ROOT="$(welvet_go_root)"
welvet_bootstrap_cache
welvet_assert_go
export CGO_ENABLED=1
export GOFLAGS="${GOFLAGS:--tags=welvet_metal}"
_d="$(welvet_native_dir metal "$WELVET_GO_ROOT")"
_lib="$_d/libwelvet_metal.dylib"
export WELVET_METAL_LIBRARY="$_lib"
[[ -f "$_lib" ]] || echo "WARN: missing $_lib — rebuild welvet.metal scripts/macos_install_go.sh" >&2
welvet_echo_env