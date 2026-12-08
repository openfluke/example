# Welvet installation examples and env scripts

Runnable complements to [Welvet `installation.md`](../../welvet/installation.md): **one env script per OS × backend** so book examples and your apps get the right `CGO`, loader paths, and build tags — without copying fifty pages of docs into every chapter README.

| Path | Purpose |
|------|---------|
| [`scripts/`](scripts/) | `common.sh` / `common.ps1`, `activate.*`, and **per-platform READMEs** under `scripts/<goos>-<goarch>/` |
| [`probe/`](probe/) | After env is active: `go run` prints `accel.Probe()` JSON on this host |
| [`platforms/`](platforms/) | Android / iOS packaging (no desktop Go cgo) |

## Estimated setup time (first machine)

Rough **wall-clock** for a developer who has never built Welvet on that box. Your times vary with download speed, corporate proxies, and whether GPU drivers are already installed. **Sourcing an env script takes seconds** once prerequisites exist; the hours are almost always **vendor or toolchain**, not Welvet APIs.

| Tier | What you install | Typical first-time time |
|------|------------------|-------------------------|
| **A — Welvet only** | Go + `go get` / sibling `welvet` module, `env-pure-go` | **5–15 min** |
| **B — Native CPU** | Tier A + C compiler + bundled `libwelvet` on loader path | **Linux/macOS 15–45 min** · **Windows 45–120 min** (llvm-mingw + DLL PATH) |
| **C — One GPU/NPU backend** | Tier B on that OS + **one vendor stack** (CUDA, ROCm, Metal, QAIRT, …) | **+30 min – 8 h** depending on vendor (CUDA/QAIRT slowest; Metal/Vulkan often faster if SDK/GPU already there) |

Per-OS and per-backend breakdowns: **read the README in your platform folder** (links below).

| Platform folder | README |
|-----------------|--------|
| [linux-amd64](scripts/linux-amd64/README.md) | Desktop Linux x86_64 — all major GPU backends |
| [linux-arm64](scripts/linux-arm64/README.md) | Linux aarch64 — CPU + WebGPU |
| [darwin-arm64](scripts/darwin-arm64/README.md) | Apple Silicon — CPU, Metal, MLX |
| [darwin-amd64](scripts/darwin-amd64/README.md) | Intel Mac — pure Go / WebGPU only |
| [windows-amd64](scripts/windows-amd64/README.md) | Windows x64 — CPU, CUDA, OpenCL |
| [windows-arm64](scripts/windows-arm64/README.md) | Snapdragon / WoA — CPU, OpenCL, QNN |
| [Android](platforms/android.md) | jniLibs packaging |
| [iOS](platforms/ios.md) | Xcode static libs |

## Why env scripts (not one global `export` file)?

- **Backends are optional.** A CUDA env sets `-tags welvet_cuda` and `WELVET_CUDA_LIBRARY`; mixing that into your shell profile would break pure-Go chapter runs.
- **Loaders differ by OS.** Linux uses `LD_LIBRARY_PATH`; Windows uses `PATH` beside `libwelvet*.dll`; macOS often relies on rpath but Metal still wants `WELVET_METAL_LIBRARY` for explicit mounts.
- **Vendor stacks conflict in effort, not in Git.** You install NVIDIA *or* AMD *or* Qualcomm QAIRT when you need that chapter — the scripts encode only what Welvet needs after *you* installed the vendor.
- **Examples stay honest.** Book chapters assume you **choose** a backend; these scripts are the supported way to mirror that choice in your terminal before `go run`.

## Quick use (Linux / macOS)

```bash
cd install
source ./scripts/activate.sh list          # needs: do not execute, must source
source ./scripts/activate.sh pure-go
source ./scripts/activate.sh nativecpu
source ./scripts/activate.sh cuda          # see scripts/linux-amd64/README.md first
cd probe && go run .
```

**Important:** use `source` (or `.`), not `./scripts/activate.sh`, so variables stay in your shell.

## Quick use (Windows PowerShell)

```powershell
cd install
. .\scripts\activate.ps1 list
. .\scripts\activate.ps1 nativecpu
cd probe; go run .
```

Set **`WELVET_GO_ROOT`** if the engine checkout is not `../../welvet` (sibling of this `example` repo). On Windows CPU/OpenCL paths, set **`LLVM_MINGW_BIN`** if llvm-mingw is not `C:\llvm-mingw\bin`.

## Matrix (scripts shipped)

| Platform | pure-go | nativecpu | cuda | rocm | vulkan | opencl | metal | mlx | qnn | webgpu |
|----------|---------|-----------|------|------|--------|--------|-------|-----|-----|--------|
| **linux/amd64** | sh | sh | sh | sh | sh | sh | — | — | — | sh |
| **linux/arm64** | sh | sh | — | — | — | — | — | — | — | sh |
| **darwin/arm64** | sh | sh | — | — | — | — | sh | sh | — | sh |
| **darwin/amd64** | sh | — | — | — | — | — | — | — | — | sh |
| **windows/amd64** | ps1 | ps1 | ps1 | — | — | ps1 | — | — | — | ps1 |
| **windows/arm64** | ps1 | ps1 | — | — | — | ps1 | — | — | ps1 | ps1 |
| **android** | doc | doc | doc | doc | doc | doc | — | — | doc | doc |
| **ios** | doc | doc | — | — | — | — | doc | doc | — | — |

**—** = not supported for Go cgo on that pair. **doc** = mobile packaging guides only.

After env is active, run book chapters from [`../welvet/`](../welvet/) in the **same** session (`source ../welvet/env.sh` still isolates Go build cache; install env selects the backend).

## Vendor reminder

Scripts configure **Welvet + cgo + paths to bundled `native/*`**. They do **not** install NVIDIA CUDA, AMD ROCm, Vulkan/OpenCL ICDs, Qualcomm QAIRT, or Homebrew `mlx` — see [Welvet installation.md](../../welvet/installation.md) § “What actually takes effort?”.