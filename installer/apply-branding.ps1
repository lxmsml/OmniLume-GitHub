param(
    [Parameter(Mandatory = $true)][string[]]$Directory,
    [string]$IconPath = (Join-Path $PSScriptRoot 'omnilume.ico'),
    [string]$AssetsDir = (Join-Path $PSScriptRoot 'assets'),
    [string]$RceditPath = (Join-Path $PSScriptRoot 'rcedit-x64.exe'),
    [string]$Version = '1.2'
)

$ErrorActionPreference = 'Stop'

$iconPath = [IO.Path]::GetFullPath($IconPath)
$assetsDir = [IO.Path]::GetFullPath($AssetsDir)
$rceditPath = [IO.Path]::GetFullPath($RceditPath)
if (-not (Test-Path -LiteralPath $iconPath -PathType Leaf)) { throw "Icon not found: $iconPath" }
if (-not (Test-Path -LiteralPath $rceditPath -PathType Leaf)) { throw "rcedit not found: $rceditPath" }

$targets = @(
    @{ Name = 'LumeShell.exe'; Description = 'OmniLume Desktop' },
    @{ Name = 'LumeLauncher.exe'; Description = 'OmniLume Launcher' },
    @{ Name = 'LumeIconHost.exe'; Description = 'OmniLume Icon Host' },
    @{ Name = 'LumeMusicHost.exe'; Description = 'OmniLume Music Host' },
    @{ Name = 'LumeMinimizeHost32.exe'; Description = 'OmniLume Minimize Helper (32-bit)' },
    @{ Name = 'LumeMinimizeHost64.exe'; Description = 'OmniLume Minimize Helper (64-bit)' }
)

$fileVersion = "$Version.0"
foreach ($dir in $Directory) {
    $root = [IO.Path]::GetFullPath($dir)
    if (-not (Test-Path -LiteralPath $root -PathType Container)) { throw "Directory not found: $root" }
    Write-Output "== Branding $root =="
    Copy-Item -LiteralPath $iconPath -Destination (Join-Path $root 'omnilume.ico') -Force

    if (Test-Path -LiteralPath $assetsDir -PathType Container) {
        $destAssets = Join-Path $root 'Assets'
        if (Test-Path -LiteralPath $destAssets -PathType Container) {
            Get-ChildItem -LiteralPath $assetsDir -Filter '*.png' -File | ForEach-Object {
                Copy-Item -LiteralPath $_.FullName -Destination (Join-Path $destAssets $_.Name) -Force
            }
        }
    }

    foreach ($target in $targets) {
        $exe = Join-Path $root $target.Name
        if (-not (Test-Path -LiteralPath $exe -PathType Leaf)) { continue }
        & $rceditPath $exe `
            --set-icon $iconPath `
            --set-file-version $fileVersion `
            --set-product-version $Version `
            --set-version-string 'CompanyName' 'OmniLume' `
            --set-version-string 'ProductName' 'OmniLume' `
            --set-version-string 'FileDescription' $target.Description `
            --set-version-string 'LegalCopyright' 'Based on Lume Desktop (AGPL-3.0); OmniLume modifications.' | Out-Null
        if ($LASTEXITCODE -ne 0) { throw "rcedit failed for $exe (exit $LASTEXITCODE)" }
        $v = (Get-Item -LiteralPath $exe).VersionInfo
        Write-Output ("{0}: icon+branding ok | Product={1} | FileVersion={2}" -f $target.Name, $v.ProductName, $v.FileVersion)
    }
}