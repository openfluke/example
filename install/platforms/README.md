# Mobile / embedded packaging

Desktop **env scripts** live under [`../scripts/`](../scripts/). **Android** and **iOS** do not use `source activate.sh` from a Go dev shell on the phone; you copy artifacts into APK/Xcode projects.

| Doc | Typical first-time setup |
|-----|---------------------------|
| [android.md](android.md) | **2–8 h** (NDK, jniLibs, QAIRT for QNN, device-specific GPU drivers) |
| [ios.md](ios.md) | **1–4 h** (Xcode, signing, static libs; MLX build much longer if needed) |

**Why separate from `scripts/`:** Go `GOOS=android` / iOS `nativecpp` cgo is **not wired** for ordinary `go run` on device. Examples **79–81** (QNN) on Android are integration guides, not one-line env exports.