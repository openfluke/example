# iOS — static libraries (Xcode)

**Who:** Xcode / Swift / Obj-C apps on iPhone/iPad (arm64).  
**Why this doc:** iOS ships **static** archives; there is no `LD_LIBRARY_PATH`. Integration is link-time, not `go run` from a Mac terminal onto device.

## Estimated setup time

| Goal | Typical first-time time |
|------|-------------------------|
| Link **CPU** `libwelvet.a` | **1–3 h** (Xcode target, `-force_load`, headers) |
| Add **Metal** GPU backend | **+2–5 h** (second archive, capability checks) |
| **MLX** on device | **+4–8 h** (large metallib; often build via `welvet.mlx` scripts, not in-module) |

Go cgo for `nativecpp` on iOS is **not wired** for typical gomobile flows today.

## Artifacts

| Backend | Location | Notes |
|---------|----------|--------|
| Native CPU | `native/cpp/ios_arm64/libwelvet.a` | `-force_load` |
| Metal | `native/metal/ios_arm64/` | GPU sessions |
| MLX | build via `welvet.mlx/scripts/ios_install_go.sh` | Not shipped in Go module (~size) |

Headers: `native/cpp/include/welvet_c.h` and per-backend `native/*/include/`. Deployment **15.0+** as built.

## Why Intel Mac / Simulator notes

Metal examples in the book target **Apple Silicon macOS** for Go+cgo. iOS Metal here is **Xcode integration** of the same C ABI — different workflow, same “user owns sync” rule.

See [welvet/native/cpp/ios_arm64/README.md](../../../welvet/native/cpp/ios_arm64/README.md).