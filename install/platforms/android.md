# Android — native libraries (APK / jniLibs)

**Who:** Android apps (arm64-v8a, x86_64 emulators).  
**Why this doc:** Welvet ships `.so` files per ABI, but the **vendor** (GPU OpenCL, Vulkan, Qualcomm HTP) must exist on the device. This is packaging documentation, not a desktop env script.

## Estimated setup time

| Goal | Typical first-time time |
|------|-------------------------|
| Ship **CPU** `libwelvet.so` only | **1–3 h** (NDK, jniLibs, first JNI load) |
| Add **Vulkan** or **OpenCL** | **+2–6 h** (driver visibility, API 31+ `<uses-native-library>`, per-GPU testing) |
| Add **QNN HTP** | **+4–12 h** (QAIRT, skels, APK size, on-device graph create) |

Subsequent CI builds: **minutes** once Gradle paths are correct.

## Artifacts (from Go module / `WELVET_GO_ROOT`)

| Backend | jniLibs path | Vendor runtime |
|---------|----------------|----------------|
| Native CPU | `native/cpp/android_arm64/libwelvet.so` · `android_x86_64/` | NDK API 28+ |
| QNN | `native/qnn/android_arm64/libwelvet_qnn.so` | QAIRT HTP + skels |
| Vulkan | `native/vulkan/android_arm64/` · `android_x86_64/` | Vulkan-capable GPU |
| OpenCL | `native/opencl/android_arm64-v8a/` · `android_x86/` · `android_x86_64/` | Vendor OpenCL |
| CUDA / ROCm / Metal / MLX | — | Not on Android |

Go **`nativecpp` cgo from `GOOS=android` is not wired** — call via JNI/NDK using `welvet_c.h`.

Example book **79–81** (QNN) are written for **Windows ARM64 Go**; mirror the same SyncToQNN API after packaging `.so` into your app.

## Rebuild siblings (developer machine)

```bash
cd welvet.qnn && ./scripts/android_install_go.sh
cd welvet.vulkan && ./scripts/android_install_go.sh
cd welvet.opencl && bash scripts/build_native.sh all --install-go
```

See [Welvet installation.md](../../../welvet/installation.md) § Android.