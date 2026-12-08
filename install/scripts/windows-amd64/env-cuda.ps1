. "$PSScriptRoot\env-nativecpu.ps1"
$env:WELVET_INSTALL_PROFILE = 'windows-amd64/cuda'
$env:GOFLAGS = if ($env:GOFLAGS) { $env:GOFLAGS } else { '-tags=welvet_cuda' }
$dir = Get-WelvetNativeBackendDir 'cuda' $env:WELVET_GO_ROOT
$lib = Join-Path $dir 'libwelvet_cuda.dll'
$env:WELVET_CUDA_LIBRARY = $lib
Add-WelvetPath $dir
if (-not (Test-Path $lib)) { Write-Warning "missing $lib — install NVIDIA CUDA (vendor)" }
Show-WelvetInstallEnv