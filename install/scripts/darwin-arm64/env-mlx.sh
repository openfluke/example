#!/usr/bin/env bash
# shellcheck disable=SC1091
source "$(dirname "$0")/../common.sh"
export WELVET_INSTALL_PROFILE="darwin-arm64/mlx"
export WELVET_GO_ROOT="$(welvet_go_root)"
welvet_bootstrap_cache
welvet_assert_go
export CGO_ENABLED=1
unset GOFLAGS
_d="$(welvet_native_dir mlx "$WELVET_GO_ROOT")"
_lib="$_d/libwelvet_mlx.dylib"
[[ -f "$_lib" ]] || echo "WARN: missing $_lib" >&2
echo "NOTE: runtime needs Homebrew mlx / libmlx (vendor)." >&2
welvet_echo_env