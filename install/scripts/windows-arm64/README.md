# windows / arm64 (Snapdragon / WoA) — installation env scripts

**Who:** Windows on ARM64 laptops (e.g. Snapdragon X).  
**Why this folder:** Windows ARM64 has **OpenCL** and **QNN (Hexagon)** Go bindings plus `nativecpp`. Desktop OpenCL also ships under [`windows-amd64`](../windows-amd64/README.md). Same llvm-mingw + PATH rules as amd64, but **aarch64** compilers and different artifact dirs (`windows_arm64`).

## Estimated setup time

| Script | Typical first-time time |
|--------|-------------------------|
| `env-pure-go.ps1` | **5–15 min** |
| `env-nativecpu.ps1` | **+45–120 min** (llvm-mingw ucrt **aarch64**, PATH, DLL troubleshooting) |
| `env-opencl.ps1` | **+30–90 min** after nativecpu (Adreno `OpenCL.dll` usually present; ship mingw + OpenCL DLL beside probes) |
| `env-qnn.ps1` | **+2–8 h** (Qualcomm **QAIRT**, HTP skels, Memory Integrity settings — vendor-heavy) |
| `env-webgpu.ps1` | **+0 min** after nativecpu (WebGPU **requires cgo** on WoA) |

Welvet engine install on this platform is [verified in installation.md](../../../../welvet/installation.md) for CPU; GPU OpenCL/QNN depend on your device and QAIRT versions.

## Prerequisites

- Go `windows/arm64`.  
- llvm-mingw **aarch64-w64-mingw32-clang**.  
- For QNN: `QAIRT_SDK_ROOT`, `native/qnn/windows_arm64` on PATH.  
- For OpenCL: `native/opencl/windows_arm64`, optional `WELVET_OPENCL_LIBRARY`.

## Scripts

| Script | Purpose |
|--------|---------|
| `env-pure-go.ps1` | Default Go; **not** enough for WebGPU types on WoA |
| `env-nativecpu.ps1` | cgo + `libwelvet.dll` path |
| `env-opencl.ps1` | `-tags=welvet_opencl`, `libwelvet_opencl.dll` |
| `env-qnn.ps1` | PATH to `libwelvet_qnn.dll` (chapters **79–81**) |
| `env-webgpu.ps1` | cgo enabled |

## Activate

```powershell
cd example\install
. .\scripts\activate.ps1 qnn
cd ..\welvet\79-qnn
go run .
```

(`source ../env.sh` equivalent: run from book dir after install env in same window.)

## Why OpenCL and QNN are separate

`-tags welvet_opencl` changes which CPU sibling links into the binary. QNN uses `nativeqnn` without that tag but still needs QAIRT at runtime. Mixing tags in one profile breaks w2a-style parity runs.