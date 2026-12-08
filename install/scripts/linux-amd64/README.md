# linux / amd64 — installation env scripts

**Who:** Fedora, Ubuntu, Debian, WSL2, and most CI runners on x86_64.  
**Why this folder exists:** Welvet ships prebuilt `.so` files for this triplet; each optional GPU backend needs different `GOFLAGS`, `WELVET_*_LIBRARY`, and `LD_LIBRARY_PATH` entries. Sourcing the right script before `go run` matches what the example book chapters expect without hard-coding your home directory into every README.

## Estimated setup time (first time on a clean machine)

| Script | You install (Welvet + vendor) | Typical time |
|--------|-------------------------------|--------------|
| `env-pure-go.sh` | Go 1.22+ only | **5–15 min** |
| `env-nativecpu.sh` | + `gcc`/`clang`, bundled `libwelvet.so` (module or `WELVET_GO_ROOT`) | **+10–30 min** |
| `env-webgpu.sh` | Same cgo toolchain as nativecpu; WebGPU device at runtime | **+0 min** if B done |
| `env-cuda.sh` | + NVIDIA driver + CUDA toolkit matching GPU | **+1–4 h** (driver reboot, toolkit size) |
| `env-rocm.sh` | + ROCm on supported AMD GPU | **+1–3 h** |
| `env-vulkan.sh` | + Vulkan loader + GPU driver (often already present) | **+15–60 min** |
| `env-opencl.sh` | + OpenCL ICD + GPU driver; watch glibc on older distros | **+15–90 min** |

Re-sourcing any script in a new terminal: **under 1 min**.

## Prerequisites (all backends)

1. **Go** `linux/amd64` from [go.dev/dl](https://go.dev/dl/) or distro packages.  
2. **Welvet module** — this repo assumes `WELVET_GO_ROOT=../../../welvet` (sibling of `example/`).  
3. From `example/install`: `source ../scripts/activate.sh list` must show files under `linux-amd64/`.

## Scripts in this folder

| Script | Sets | Use when |
|--------|------|----------|
| `env-pure-go.sh` | `CGO_ENABLED=0` | Chapters **01–75**, default CPU tiled / SIMD in Go |
| `env-nativecpu.sh` | `CGO_ENABLED=1`, `LD_LIBRARY_PATH` → `native/cpp/linux_amd64` | Chapters **76–78** (NativeCPU) |
| `env-cuda.sh` | `-tags=welvet_cuda`, `WELVET_CUDA_LIBRARY` | Chapters **89–95** |
| `env-rocm.sh` | `-tags=welvet_rocm`, `WELVET_ROCM_LIBRARY` | ROCm-only apps (no dedicated book tour yet) |
| `env-vulkan.sh` | `-tags=welvet_vulkan`, `WELVET_VULKAN_LIBRARY` | Vulkan routing / w2a parity |
| `env-opencl.sh` | `-tags=welvet_opencl`, `WELVET_OPENCL_LIBRARY` | OpenCL GPU placement |
| `env-webgpu.sh` | `CGO_ENABLED=1` (WebGPU cgo in dependency tree) | Hybrid / WebGPU chapters |

Vendor docs: [welvet/installation.md](../../../../welvet/installation.md), `welvet/native/<backend>/README.md`.

## How to activate

```bash
cd example/install
source ./scripts/activate.sh nativecpu   # or cuda, opencl, …
cd probe && go run .                      # JSON from accel.Probe()
cd ../welvet/76-nativecpu && source ../env.sh && go run .
```

## Why not one `profile.d` for everything?

CUDA build tags disable the CPU sibling binding for that binary. OpenCL and CUDA should not both be forced on in the same shell session unless you are deliberately testing heterogeneous builds. Keeping scripts separate prevents “it worked yesterday” pollution from leftover `GOFLAGS`.