# windows / amd64 — installation env scripts

**Who:** Classic Windows PCs and VMs on x86-64.  
**Why this folder:** Windows has no rpath — `libwelvet.dll` and mingw runtimes must be on **`PATH`**. CUDA and OpenCL each use a separate DLL and build tag. PowerShell scripts dot-source into your session (unlike bash `source`).

## Estimated setup time

| Script | Typical first-time time |
|--------|-------------------------|
| `env-pure-go.ps1` | **5–15 min** |
| `env-nativecpu.ps1` | **+45–120 min** (llvm-mingw ucrt x86_64, `CC`/`CXX`, PATH to `native/cpp/windows_amd64` + mingw `bin`) |
| `env-cuda.ps1` | **+1–4 h** (NVIDIA driver + CUDA; often MSVC toolchain for some native builds) |
| `env-opencl.ps1` | **+30–90 min** after nativecpu (system `OpenCL.dll` + `native/opencl/windows_amd64`; ship mingw runtimes beside the DLL) |
| `env-webgpu.ps1` | **+0 min** after nativecpu |

Re-activate in a new PowerShell window: **under 1 min** once llvm-mingw PATH is user-wide.

## Prerequisites

- Go `windows/amd64`.  
- **llvm-mingw** [ucrt-x86_64](https://github.com/mstorsjo/llvm-mingw) — set `LLVM_MINGW_BIN` if not `C:\llvm-mingw\bin`.  
- `WELVET_GO_ROOT` → sibling `welvet`.  
- For OpenCL: `native/opencl/windows_amd64`, optional `WELVET_OPENCL_LIBRARY`; vendor OpenCL ICD/GPU driver.  
- Full walkthrough: [welvet/installation.md](../../../../welvet/installation.md) § Windows AMD64.

## Scripts

| Script | Purpose |
|--------|---------|
| `env-pure-go.ps1` | `CGO_ENABLED=0` |
| `env-nativecpu.ps1` | mingw clang, PATH to `libwelvet.dll` + `libunwind.dll` / `libc++.dll` |
| `env-cuda.ps1` | inherits nativecpu + `-tags=welvet_cuda`, `WELVET_CUDA_LIBRARY` |
| `env-opencl.ps1` | inherits nativecpu + `-tags=welvet_opencl`, `WELVET_OPENCL_LIBRARY` |
| `env-webgpu.ps1` | cgo for WebGPU on Windows |

Book CUDA tour: `../welvet/run_nvidia.sh` (use Git Bash) or run chapters **89–95** manually after `. .\scripts\activate.ps1 cuda`.

OpenCL after activate: `cd probe; go run .` should list `opencl` available when the DLL and ICD are present. Prefer `WELVET_TEST_OPENCL_GPU=1 go test -tags welvet_opencl ./tests/go_v_opencl` from sibling `w2a` for routing parity.

## Activate

```powershell
cd example\install
. .\scripts\activate.ps1 nativecpu
# or: . .\scripts\activate.ps1 opencl
cd probe; go run .
```

## Why PowerShell (.ps1) not .cmd

Env vars must persist in the **current** session. Batch `set` leaks poorly into child `go` processes when mixed with user vs machine PATH; dot-sourcing `env-*.ps1` matches how MSVC/CUDA docs expect you to work in a dev shell.