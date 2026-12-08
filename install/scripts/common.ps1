# Shared helpers for install/scripts/windows-*/env-*.ps1 (dot-source).
$script:WelvetInstallScripts = Split-Path -Parent $MyInvocation.MyCommand.Path
$script:WelvetInstallRoot = Split-Path -Parent $WelvetInstallScripts
$script:WelvetExampleRoot = Split-Path -Parent $WelvetInstallRoot

function Get-WelvetGoRoot {
    if ($env:WELVET_GO_ROOT) { return $env:WELVET_GO_ROOT }
    $candidate = (Join-Path $script:WelvetExampleRoot '..\welvet' | Resolve-Path -ErrorAction SilentlyContinue)
    if ($candidate -and (Test-Path (Join-Path $candidate 'go.mod'))) { return $candidate.Path }
    throw "Welvet Go checkout not found - set WELVET_GO_ROOT"
}

function Set-WelvetGoCache {
    $cache = Join-Path $script:WelvetInstallRoot '.cache'
    if (-not $env:GOCACHE) { $env:GOCACHE = Join-Path $cache 'gocache' }
    if (-not $env:GOTMPDIR) { $env:GOTMPDIR = Join-Path $cache 'gotmp' }
    New-Item -ItemType Directory -Force -Path $env:GOCACHE, $env:GOTMPDIR | Out-Null
}

function Add-WelvetPath {
    param([string]$Dir)
    if ($Dir -and (Test-Path $Dir)) {
        if ($env:PATH -notlike "*$Dir*") { $env:PATH = "$Dir;$env:PATH" }
    }
}

function Get-WelvetNativeCppDir {
    param([string]$Root)
    $goos = (go env GOOS).Trim()
    $goarch = (go env GOARCH).Trim()
    switch ("$goos/$goarch") {
        'windows/amd64' { return Join-Path $Root 'native\cpp\windows_amd64' }
        'windows/arm64' { return Join-Path $Root 'native\cpp\windows_arm64' }
        default { return $null }
    }
}

function Get-WelvetNativeBackendDir {
    param([string]$Backend, [string]$Root)
    $goos = (go env GOOS).Trim()
    $goarch = (go env GOARCH).Trim()
    switch ($Backend) {
        'cuda' {
            if ("$goos/$goarch" -eq 'windows/amd64') { return Join-Path $Root 'native\cuda\windows_amd64' }
        }
        'opencl' {
            switch ("$goos/$goarch") {
                'windows/amd64' { return Join-Path $Root 'native\opencl\windows_amd64' }
                'windows/arm64' { return Join-Path $Root 'native\opencl\windows_arm64' }
            }
        }
        'qnn' {
            if ("$goos/$goarch" -eq 'windows/arm64') { return Join-Path $Root 'native\qnn\windows_arm64' }
        }
    }
    return $null
}

function Show-WelvetInstallEnv {
    Write-Host "Welvet install env: $env:WELVET_INSTALL_PROFILE"
    Write-Host "  WELVET_GO_ROOT=$env:WELVET_GO_ROOT"
    Write-Host "  CGO_ENABLED=$env:CGO_ENABLED"
    Write-Host "  GOFLAGS=$env:GOFLAGS"
    if ($env:CC) { Write-Host "  CC=$env:CC" }
    if ($env:WELVET_CUDA_LIBRARY) { Write-Host "  WELVET_CUDA_LIBRARY=$env:WELVET_CUDA_LIBRARY" }
    if ($env:WELVET_OPENCL_LIBRARY) { Write-Host "  WELVET_OPENCL_LIBRARY=$env:WELVET_OPENCL_LIBRARY" }
}
