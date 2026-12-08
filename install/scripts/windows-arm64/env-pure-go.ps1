. "$PSScriptRoot\..\common.ps1"
$env:WELVET_INSTALL_PROFILE = 'windows-arm64/pure-go'
$env:WELVET_GO_ROOT = Get-WelvetGoRoot
Set-WelvetGoCache
$env:CGO_ENABLED = '0'
Remove-Item Env:GOFLAGS -ErrorAction SilentlyContinue
Show-WelvetInstallEnv