. "$PSScriptRoot\env-nativecpu.ps1"
$env:WELVET_INSTALL_PROFILE = 'windows-arm64/qnn'
$dir = Get-WelvetNativeBackendDir 'qnn' $env:WELVET_GO_ROOT
Add-WelvetPath $dir
if (-not (Test-Path (Join-Path $dir 'libwelvet_qnn.dll'))) { Write-Warning "missing libwelvet_qnn.dll - needs QAIRT (vendor)" }
Write-Host "NOTE: set QAIRT_SDK_ROOT per welvet/native/qnn/README.md"
Show-WelvetInstallEnv