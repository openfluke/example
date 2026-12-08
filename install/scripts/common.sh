#!/usr/bin/env bash
# Shared helpers for install/scripts/*/env-*.sh (source, do not execute alone).
_welvet_install_scripts="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
_welvet_install_root="$(cd "$_welvet_install_scripts/.." && pwd)"
_welvet_example_root="$(cd "$_welvet_install_root/.." && pwd)"

welvet_go_root() {
  if [[ -n "${WELVET_GO_ROOT:-}" ]]; then
    echo "$WELVET_GO_ROOT"
    return
  fi
  local d="$_welvet_example_root/../welvet"
  if [[ -f "$d/go.mod" ]]; then
    (cd "$d" && pwd)
    return
  fi
  echo "ERROR: Welvet Go checkout not found at $d — set WELVET_GO_ROOT" >&2
  return 1
}

welvet_bootstrap_cache() {
  export GOCACHE="${GOCACHE:-$_welvet_install_root/.cache/gocache}"
  export GOTMPDIR="${GOTMPDIR:-$_welvet_install_root/.cache/gotmp}"
  export TMPDIR="${TMPDIR:-$_welvet_install_root/.cache/tmp}"
  mkdir -p "$GOCACHE" "$GOTMPDIR" "$TMPDIR"
}

welvet_prepend_path() {
  local dir="$1"
  [[ -d "$dir" ]] || return 0
  case ":${PATH}:" in *":$dir:"*) ;; *) export PATH="$dir:$PATH" ;; esac
}

welvet_native_cpp_dir() {
  local root="$1"
  local goos goarch
  goos="$(go env GOOS 2>/dev/null || echo unknown)"
  goarch="$(go env GOARCH 2>/dev/null || echo unknown)"
  case "${goos}/${goarch}" in
    linux/amd64) echo "$root/native/cpp/linux_amd64" ;;
    linux/arm64) echo "$root/native/cpp/linux_arm64" ;;
    darwin/arm64) echo "$root/native/cpp/darwin_arm64" ;;
    windows/amd64) echo "$root/native/cpp/windows_amd64" ;;
    windows/arm64) echo "$root/native/cpp/windows_arm64" ;;
    *) echo "" ;;
  esac
}

welvet_native_dir() {
  local backend="$1"
  local root="$2"
  local goos goarch
  goos="$(go env GOOS)"
  goarch="$(go env GOARCH)"
  case "$backend" in
    cuda)
      case "${goos}/${goarch}" in
        linux/amd64) echo "$root/native/cuda/linux_x86_64" ;;
        windows/amd64) echo "$root/native/cuda/windows_amd64" ;;
      esac ;;
    rocm)
      [[ "$(go env GOOS)/$(go env GOARCH)" == linux/amd64 ]] && echo "$root/native/rocm/linux_x86_64" ;;
    vulkan)
      [[ "$(go env GOOS)/$(go env GOARCH)" == linux/amd64 ]] && echo "$root/native/vulkan/linux_x86_64" ;;
    opencl)
      case "${goos}/${goarch}" in
        linux/amd64) echo "$root/native/opencl/linux_x86_64" ;;
        windows/amd64) echo "$root/native/opencl/windows_amd64" ;;
        windows/arm64) echo "$root/native/opencl/windows_arm64" ;;
      esac ;;
    metal|mlx)
      [[ "$(go env GOOS)/$(go env GOARCH)" == darwin/arm64 ]] && echo "$root/native/$backend/darwin_arm64" ;;
    qnn)
      case "${goos}/${goarch}" in
        windows/arm64) echo "$root/native/qnn/windows_arm64" ;;
        android/arm64) echo "$root/native/qnn/android_arm64" ;;
      esac ;;
  esac
}

welvet_assert_go() {
  command -v go >/dev/null 2>&1 || { echo "ERROR: go not on PATH" >&2; return 1; }
}

welvet_echo_env() {
  echo "Welvet install env: $WELVET_INSTALL_PROFILE"
  echo "  WELVET_GO_ROOT=$WELVET_GO_ROOT"
  echo "  CGO_ENABLED=${CGO_ENABLED:-}"
  echo "  GOFLAGS=${GOFLAGS:-}"
  [[ -n "${CC:-}" ]] && echo "  CC=$CC"
  [[ -n "${WELVET_CUDA_LIBRARY:-}" ]] && echo "  WELVET_CUDA_LIBRARY=$WELVET_CUDA_LIBRARY"
  [[ -n "${WELVET_ROCM_LIBRARY:-}" ]] && echo "  WELVET_ROCM_LIBRARY=$WELVET_ROCM_LIBRARY"
  [[ -n "${WELVET_VULKAN_LIBRARY:-}" ]] && echo "  WELVET_VULKAN_LIBRARY=$WELVET_VULKAN_LIBRARY"
  [[ -n "${WELVET_OPENCL_LIBRARY:-}" ]] && echo "  WELVET_OPENCL_LIBRARY=$WELVET_OPENCL_LIBRARY"
  [[ -n "${WELVET_METAL_LIBRARY:-}" ]] && echo "  WELVET_METAL_LIBRARY=$WELVET_METAL_LIBRARY"
}