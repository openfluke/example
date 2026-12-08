#!/usr/bin/env bash
# shellcheck disable=SC1091
source "$(dirname "$0")/../common.sh"
export WELVET_INSTALL_PROFILE="linux-amd64/nativecpu"
export WELVET_GO_ROOT="$(welvet_go_root)"
welvet_bootstrap_cache
welvet_assert_go
export CGO_ENABLED=1
unset GOFLAGS
_d="$(welvet_native_cpp_dir "$WELVET_GO_ROOT")"
[[ -n "$_d" && -f "$_d/libwelvet.so" ]] || echo "WARN: missing $_d/libwelvet.so" >&2
export LD_LIBRARY_PATH="${_d}${LD_LIBRARY_PATH:+:$LD_LIBRARY_PATH}"
welvet_echo_env