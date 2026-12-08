. "$PSScriptRoot\..\common.ps1"
$env:WELVET_INSTALL_PROFILE = 'windows-arm64/nativecpu'
$env:WELVET_GO_ROOT = Get-WelvetGoRoot
Set-WelvetGoCache
$mingw = if ($env:LLVM_MINGW_BIN) { $env:LLVM_MINGW_BIN } else { 'C:\llvm-mingw\bin' }
$cc = Join-Path $mingw 'aarch64-w64-mingw32-clang.exe'
$cxx = Join-Path $mingw 'aarch64-w64-mingw32-clang++.exe'
if (-not (Test-Path $cc)) { Write-Warning "llvm-mingw not found at $mingw — set LLVM_MINGW_BIN" }
$env:CGO_ENABLED = '1'
$env:CC = $cc
$env:CXX = $cxx
Add-WelvetPath $mingw
$cpp = Get-WelvetNativeCppDir $env:WELVET_GO_ROOT
Add-WelvetPath $cpp
if (-not (Test-Path (Join-Path $cpp 'libwelvet.dll'))) { Write-Warning "missing libwelvet.dll in $cpp" }
Remove-Item Env:GOFLAGS -ErrorAction SilentlyContinue
Show-WelvetInstallEnv