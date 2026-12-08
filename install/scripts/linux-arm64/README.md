# linux / arm64 — installation env scripts

**Who:** Native aarch64 Linux (Ampere, Raspberry Pi 64-bit, ARM cloud VMs).  
**Why this folder:** Go `nativecpp` is wired for `linux/arm64`, but **no desktop GPU backends** are packaged for this triplet in the main module today — only CPU + in-process WebGPU. These scripts avoid pointing you at CUDA/ROCm paths that do not exist for arm64.

## Estimated setup time

| Script | Typical first-time time |
|--------|-------------------------|
| `env-pure-go.sh` | **5–15 min** |
| `env-nativecpu.sh` | **+15–40 min** (`gcc-aarch64-linux-gnu` or native gcc) |
| `env-webgpu.sh` | **+0 min** if nativecpu done |

GPU backends on arm64 Linux: use **Android** artifacts in an APK, or run examples on **linux/amd64** / **darwin/arm64** for Metal.

## Prerequisites

- Go `linux/arm64` (`uname -m` → `aarch64`).  
- `WELVET_GO_ROOT` → sibling `welvet` checkout with `native/cpp/linux_arm64/libwelvet.so`.

## Scripts

| Script | Purpose |
|--------|---------|
| `env-pure-go.sh` | Default Go engine, no cgo |
| `env-nativecpu.sh` | `CGO_ENABLED=1`, `LD_LIBRARY_PATH` for `libwelvet.so` |
| `env-webgpu.sh` | cgo on for WebGPU types |

## Activate

```bash
cd example/install
source ./scripts/activate.sh nativecpu
cd probe && go run .
```