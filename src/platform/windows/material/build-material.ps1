param([Parameter(Mandatory=$true)][string]$OutputDirectory)
# Windows 7 port: build the compatibility LumeGlass.dll stub instead of the
# WinRT/DirectComposition material engine. The original build script is kept
# beside this file as build-material.full.ps1.
$ErrorActionPreference='Stop'
$vswhere=Join-Path ${env:ProgramFiles(x86)} 'Microsoft Visual Studio/Installer/vswhere.exe'
$installation=& $vswhere -latest -products '*' -requires Microsoft.VisualStudio.Component.VC.Tools.x86.x64 -property installationPath
if(!$installation){throw 'MSVC x64 Build Tools are required for the Windows 7 material module.'}
$version=(Get-Content (Join-Path $installation 'VC/Auxiliary/Build/Microsoft.VCToolsVersion.default.txt')).Trim()
$msvc=Join-Path $installation "VC/Tools/MSVC/$version"
$sdk=Join-Path ${env:ProgramFiles(x86)} 'Windows Kits/10'
$sdkVersion=(Get-ChildItem (Join-Path $sdk Include) -Directory | Where-Object {Test-Path (Join-Path $_.FullName 'um/Windows.h')} | Sort-Object {[version]$_.Name} -Descending | Select-Object -First 1).Name
if(!$sdkVersion){throw 'Windows SDK is required.'}
$output=[IO.Path]::GetFullPath($OutputDirectory)
New-Item -ItemType Directory -Force $output | Out-Null
$savedInclude=$env:INCLUDE;$savedLib=$env:LIB;$savedPath=$env:PATH
try {
  $env:INCLUDE="$msvc/include;$sdk/Include/$sdkVersion/ucrt;$sdk/Include/$sdkVersion/shared;$sdk/Include/$sdkVersion/um;$sdk/Include/$sdkVersion/winrt;$sdk/Include/$sdkVersion/cppwinrt"
  $env:LIB="$msvc/lib/x64;$sdk/Lib/$sdkVersion/ucrt/x64;$sdk/Lib/$sdkVersion/um/x64"
  $env:PATH="$msvc/bin/Hostx64/x64;$savedPath"
  & "$msvc/bin/Hostx64/x64/cl.exe" /nologo /LD /MT /O2 /std:c++17 /EHsc /W3 /DUNICODE /D_UNICODE /DNOMINMAX /DWIN32_LEAN_AND_MEAN "/I$PSScriptRoot" "/Fo$output/lume_glass_win7_stub.obj" "/Fe$output/LumeGlass.dll" "$PSScriptRoot/lume_glass_win7_stub.cpp" /link user32.lib
  if($LASTEXITCODE){throw "Windows 7 material stub build failed ($LASTEXITCODE)."}
  Copy-Item -LiteralPath "$PSScriptRoot/LumeGlass.NOTICE" -Destination "$output/LumeGlass.NOTICE"
} finally {$env:INCLUDE=$savedInclude;$env:LIB=$savedLib;$env:PATH=$savedPath}