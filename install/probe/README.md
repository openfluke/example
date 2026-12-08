# Install probe

**Time:** under **1 min** after env is active (`go run` only).

After activating an install env:

```bash
cd install
source ./scripts/activate.sh nativecpu   # or cuda, metal, …
cd probe && go run .
```

```powershell
cd install
. .\scripts\activate.ps1 nativecpu
cd probe; go run .
```

Stdout is JSON from `accel.Probe()` plus the active `WELVET_INSTALL_PROFILE`.

**Note:** the probe binary needs **cgo** (`nativecpu` env or any GPU env). With `CGO_ENABLED=0` it prints a short hint and exits.