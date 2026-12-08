#!/usr/bin/env bash
# shellcheck disable=SC1091
source "$(dirname "$0")/../common.sh"
export WELVET_INSTALL_PROFILE="darwin-arm64/nativecpu"
export WELVET_GO_ROOT="$(welvet_go_root)"
welvet_bootstrap_cache
welvet_assert_go
export CGO_ENABLED=1
unset GOFLAGS
_d="$(welvet_native_cpp_dir "$WELVET_GO_ROOT")"
[[ -f "$_d/libwelvet.dylib" ]] || echo "WARN: missing $_d/libwelvet.dylib — run xcode-select --install" >&2
welvet_echo_env