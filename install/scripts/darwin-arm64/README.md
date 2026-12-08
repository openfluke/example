# darwin / arm64 (Apple Silicon) — installation env scripts

**Who:** M1–M4 Macs.  
**Why this folder:** Apple Silicon is the only macOS target with shipped `nativecpp`, **Metal**, and **MLX** dylibs. Intel Mac users should use [`../darwin-amd64/README.md`](../darwin-amd64/README.md).

## Estimated setup time

| Script | Typical first-time time |
|--------|-------------------------|
| `env-pure-go.sh` | **5–15 min** |
| `env-nativecpu.sh` | **+10–25 min** (`xcode-select --install` if needed) |
| `env-metal.sh` | **+15–45 min** (Metal dylib already in module; Xcode CLT is the main wait) |
| `env-mlx.sh` | **+30–90 min** (`brew install mlx`, Metal GPU, large deps) |
| `env-webgpu.sh` | **+0 min** after nativecpu |

Book tour: **`../welvet/run_apple.sh`** (chapters 82–88) after `env-metal` or MLX chapters as appropriate.

## Prerequisites

- Go `darwin/arm64`.  
- Xcode Command Line Tools for any cgo backend.  
- For MLX: Homebrew **mlx** / `libmlx` at runtime (vendor — not bundled in Go module).

## Scripts

| Script | Purpose |
|--------|---------|
| `env-pure-go.sh` | Chapters without native GPU |
| `env-nativecpu.sh` | **76–78** NativeCPU (`libwelvet.dylib` via rpath) |
| `env-metal.sh` | **82–88**, `-tags=welvet_metal`, `WELVET_METAL_LIBRARY` |
| `env-mlx.sh` | MLX forward-only (`BackendMLX`); caps at runtime |
| `env-webgpu.sh` | WebGPU hybrid paths |

## Activate

```bash
cd example/install
source ./scripts/activate.sh metal
cd ../welvet/82-apple-metal && source ../env.sh && go run .
```

## Why Metal and MLX are separate scripts

Metal uses `welvet_metal` with full session ABI; MLX is forward-only and pulls **libmlx**. Build tags and runtime deps differ — combining them in one env would hide missing Homebrew MLX until mount time.