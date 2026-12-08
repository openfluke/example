. "$PSScriptRoot\env-nativecpu.ps1"
$env:WELVET_INSTALL_PROFILE = 'windows-amd64/opencl'
$env:GOFLAGS = if ($env:GOFLAGS) { $env:GOFLAGS } else { '-tags=welvet_opencl' }
$dir = Get-WelvetNativeBackendDir 'opencl' $env:WELVET_GO_ROOT
$lib = Join-Path $dir 'libwelvet_opencl.dll'
$env:WELVET_OPENCL_LIBRARY = $lib
Add-WelvetPath $dir
if (-not (Test-Path $lib)) { Write-Warning "missing $lib - needs OpenCL.dll + welvet.opencl windows_amd64 artifact" }
Show-WelvetInstallEnv
