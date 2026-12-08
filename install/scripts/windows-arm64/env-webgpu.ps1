. "$PSScriptRoot\env-nativecpu.ps1"
$env:WELVET_INSTALL_PROFILE = 'windows-arm64/webgpu'
Remove-Item Env:GOFLAGS -ErrorAction SilentlyContinue
Show-WelvetInstallEnv