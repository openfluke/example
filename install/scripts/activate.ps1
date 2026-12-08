param(
    [Parameter(Position = 0)]
    [string]$Backend = 'list'
)

$install = Split-Path -Parent $PSScriptRoot
$scripts = $PSScriptRoot

function Get-PlatformName {
    $goos = (go env GOOS 2>$null)
    $goarch = (go env GOARCH 2>$null)
    if (-not $goos -or -not $goarch) { return 'unknown' }
    return "$goos-$goarch"
}

if ($Backend -in 'list', 'help', '-h', '--help') {
    Write-Host "Detected platform: $(Get-PlatformName)"
    Write-Host ''
    Get-ChildItem -Path $scripts -Recurse -Filter 'env-*' | ForEach-Object {
        Write-Host "  $($_.FullName.Substring($scripts.Length + 1))"
    }
    return
}

$plat = Get-PlatformName
$ps1 = Join-Path $scripts "$plat\env-$Backend.ps1"
if (-not (Test-Path $ps1)) {
    throw "No script for backend=$Backend on platform=$plat (expected $ps1)"
}
. $ps1