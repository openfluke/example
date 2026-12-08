#!/usr/bin/env bash
# Usage:
#   source ./scripts/activate.sh list
#   source ./scripts/activate.sh pure-go
#   source ./scripts/activate.sh cuda
set -euo pipefail

_install="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
_scripts="$_install/scripts"

_platform() {
  local goos goarch
  goos="$(go env GOOS 2>/dev/null || true)"
  goarch="$(go env GOARCH 2>/dev/null || true)"
  if [[ -z "$goos" || -z "$goarch" ]]; then
    echo "unknown"
    return
  fi
  echo "${goos}-${goarch}"
}

_list() {
  echo "Detected platform: $(_platform)"
  echo ""
  echo "Available env scripts under scripts/<platform>/:"
  find "$_scripts" -name 'env-*.sh' -o -name 'env-*.ps1' 2>/dev/null | sort | while read -r f; do
    echo "  ${f#$_scripts/}"
  done
  echo ""
  echo "Windows: use activate.ps1 in PowerShell."
}

_backend="${1:-}"
if [[ "${BASH_SOURCE[0]}" == "${0}" ]]; then
  echo "Source this script: source ./scripts/activate.sh <backend>" >&2
  exit 2
fi

case "$_backend" in
  list|help|-h|--help) _list; return 0 2>/dev/null || exit 0 ;;
  '') echo "usage: source ./scripts/activate.sh <backend|list>" >&2; return 2 2>/dev/null || exit 2 ;;
esac

_plat="$(_platform)"
_sh="$_scripts/$_plat/env-${_backend}.sh"
if [[ ! -f "$_sh" ]]; then
  echo "No script for backend=$_backend on platform=$_plat" >&2
  echo "Expected: $_sh" >&2
  _list
  return 1 2>/dev/null || exit 1
fi
# shellcheck source=/dev/null
source "$_sh"