[CmdletBinding()]
param(
    [ValidateSet('Debug', 'Release')]
    [string] $Configuration = 'Release',

    [ValidatePattern('^\d+\.\d+\.\d+(?:-[0-9A-Za-z.-]+)?$')]
    [string] $Version = '1.0.0'
)

$ErrorActionPreference = 'Stop'
$projectRoot = $PSScriptRoot
$publishDirectory = Join-Path $projectRoot 'artifacts\publish\win-x64'
$installerScript = Join-Path $projectRoot 'setup\MoscoviumPhotos.iss'

Write-Host "Publishing Moscovium Photos $Version ($Configuration, win-x64)..."
& dotnet publish (Join-Path $projectRoot 'MoscoviumPhotos.csproj') `
    --configuration $Configuration `
    --runtime win-x64 `
    --self-contained true `
    --output $publishDirectory `
    -p:Version=$Version `
    -p:PublishSingleFile=true `
    -p:IncludeNativeLibrariesForSelfExtract=true `
    -p:DebugType=None `
    -p:DebugSymbols=false

if ($LASTEXITCODE -ne 0) {
    throw "dotnet publish failed with exit code $LASTEXITCODE."
}

$compilerCommand = Get-Command 'ISCC.exe' -ErrorAction SilentlyContinue
$compilerPath = if ($compilerCommand) { $compilerCommand.Source } else { $null }

if (-not $compilerPath) {
    $compilerCandidates = @(
        (Join-Path $env:LOCALAPPDATA 'Programs\Inno Setup 6\ISCC.exe'),
        (Join-Path ${env:ProgramFiles(x86)} 'Inno Setup 6\ISCC.exe'),
        (Join-Path $env:ProgramFiles 'Inno Setup 6\ISCC.exe')
    )

    $compilerPath = $compilerCandidates | Where-Object { Test-Path $_ } | Select-Object -First 1
}

if (-not $compilerPath) {
    throw 'Inno Setup 6 was not found. Install it from https://jrsoftware.org/isinfo.php and run this script again.'
}

Write-Host 'Compiling the installer...'
& $compilerPath "/DMyAppVersion=$Version" $installerScript

if ($LASTEXITCODE -ne 0) {
    throw "Inno Setup failed with exit code $LASTEXITCODE."
}

Write-Host ("Installer created in {0}" -f (Join-Path $projectRoot 'artifacts\installer'))
