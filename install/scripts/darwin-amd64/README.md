# darwin / amd64 (Intel Mac) — installation env scripts

**Who:** Intel-based Macs.  
**Why this folder:** Go **`nativecpp` is not wired** on Intel Mac (no `native/cpp/darwin_amd64` in the module). You can still run **most of the example book** on pure Go and experiment with WebGPU where cgo + device exist. Metal/MLX/CUDA chapters are **Apple Silicon or other OS tours**.

## Estimated setup time

| Script | Typical first-time time |
|--------|-------------------------|
| `env-pure-go.sh` | **5–15 min** |
| `env-webgpu.sh` | **+15–30 min** (Xcode CLT + cgo; device may still be limited) |

Expect **not** to run chapters **76–78** (NativeCPU), **79–81** (QNN), **82–88** (Metal), or **89–95** (CUDA) on this hardware without remote Linux/Windows/ARM hardware.

## Scripts

| Script | Purpose |
|--------|---------|
| `env-pure-go.sh` | `CGO_ENABLED=0` — primary path on Intel Mac |
| `env-webgpu.sh` | cgo enabled for WebGPU bindings |

## Activate

```bash
cd example/install
source ./scripts/activate.sh pure-go
cd ../welvet/11-dense && source ../env.sh && go run .
```

## Why we document this explicitly

Without a README, readers assume “macOS = Metal examples.” Intel Mac is supported for **learning the Go engine**, not for shipping every native backend in the family matrix.