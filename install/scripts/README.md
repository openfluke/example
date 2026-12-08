# Install scripts

| File | Role |
|------|------|
| [`common.sh`](common.sh) | Shared bash: resolve `WELVET_GO_ROOT`, Go cache dirs, native artifact paths |
| [`common.ps1`](common.ps1) | Windows equivalent (llvm-mingw paths, `PATH`) |
| [`activate.sh`](activate.sh) | **Source** with `source ./scripts/activate.sh <backend>` — picks `$(go env GOOS)-$(go env GOARCH)/env-<backend>.sh` |
| [`activate.ps1`](activate.ps1) | Dot-source: `. .\scripts\activate.ps1 <backend>` |

Platform-specific **why**, prerequisites, setup times, and script tables live in:

- [`linux-amd64/README.md`](linux-amd64/README.md)
- [`linux-arm64/README.md`](linux-arm64/README.md)
- [`darwin-arm64/README.md`](darwin-arm64/README.md)
- [`darwin-amd64/README.md`](darwin-amd64/README.md)
- [`windows-amd64/README.md`](windows-amd64/README.md)
- [`windows-arm64/README.md`](windows-arm64/README.md)