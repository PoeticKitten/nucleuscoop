$repositoryPath = Split-Path -Parent $PSScriptRoot
$masterPath = Join-Path $repositoryPath 'Master'
$nugetPath = Join-Path $masterPath '.nuget\NuGet.exe'
$packagesPath = Join-Path $masterPath 'packages'
$masterPathPrefix = $masterPath.TrimEnd('\') + '\'

if (-not (Test-Path $nugetPath)) {
    throw "NuGet executable not found: $nugetPath"
}

$packageConfigs = Get-ChildItem -Path $repositoryPath -Filter 'packages.config' -Recurse
foreach ($packageConfig in $packageConfigs) {
    $packageOutputPath = $packagesPath
    if (-not $packageConfig.FullName.StartsWith($masterPathPrefix, [StringComparison]::OrdinalIgnoreCase)) {
        $packageOutputPath = Join-Path $packageConfig.Directory.Parent.FullName 'packages'
    }

    New-Item -ItemType Directory -Path $packageOutputPath -Force | Out-Null
    & $nugetPath install $packageConfig.FullName -OutputDirectory $packageOutputPath -NonInteractive
    if ($LASTEXITCODE -ne 0) {
        throw "NuGet restore failed for $($packageConfig.FullName) with exit code $LASTEXITCODE"
    }
}
