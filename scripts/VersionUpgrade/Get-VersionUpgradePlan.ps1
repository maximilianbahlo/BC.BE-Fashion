<#
.SYNOPSIS
    Builds a machine-readable plan for a BC.BE-Fashion version upgrade.
.DESCRIPTION
    Includes repository AL-Go settings and resolves project repoVersion values
    from the repository when no explicit project override exists.
#>
[CmdletBinding()]
param(
    [Parameter()]
    [string]$RootPath = '.',

    [Parameter(Mandatory = $true)]
    [ValidatePattern('^\d+\.\d+$')]
    [string]$TargetVersion,

    [Parameter()]
    [string]$MainManifestPath = 'FashionSource/BE-Fashion.app.source/app.json'
)

$ErrorActionPreference = 'Stop'

$root = (Resolve-Path -LiteralPath $RootPath).Path
$target = [version]$TargetVersion
$excludedPathPattern = '[\\/](\.git|\.alpackages|node_modules|build)[\\/]'
$manifestFiles = Get-ChildItem -LiteralPath $root -Recurse -File -Filter app.json |
    Where-Object { $_.FullName -notmatch $excludedPathPattern } |
    Sort-Object FullName

if ($manifestFiles.Count -eq 0) {
    throw "No app.json files found below '$root'."
}

$manifests = foreach ($file in $manifestFiles) {
    $manifest = Get-Content -Raw -Encoding UTF8 -LiteralPath $file.FullName | ConvertFrom-Json -ErrorAction Stop
    if ([string]$manifest.id -notmatch '^[0-9a-fA-F-]{36}$') {
        throw "Invalid app ID in '$($file.FullName)'."
    }
    if ([string]$manifest.version -notmatch '^\d+\.\d+\.\d+\.\d+$') {
        throw "Invalid four-part app version in '$($file.FullName)'."
    }

    $currentVersion = [version]$manifest.version
    $proposedVersion = '{0}.{1}.{2}.{3}' -f $target.Major, $target.Minor, $currentVersion.Build, $currentVersion.Revision
    [pscustomobject]@{
        Path = [IO.Path]::GetRelativePath($root, $file.FullName).Replace('\', '/')
        Id = [string]$manifest.id
        Name = [string]$manifest.name
        Version = [string]$manifest.version
        ProposedVersion = $proposedVersion
        Application = [string]$manifest.application
        Platform = [string]$manifest.platform
        Runtime = [string]$manifest.runtime
        Dependencies = @(
            foreach ($dependency in @($manifest.dependencies)) {
                [pscustomobject]@{
                    Id = [string]$dependency.id
                    Name = [string]$dependency.name
                    Version = [string]$dependency.version
                }
            }
        )
    }
}

$duplicateIds = $manifests | Group-Object { $_.Id.ToLowerInvariant() } | Where-Object Count -gt 1
if ($duplicateIds) {
    throw "Duplicate workspace app IDs: $($duplicateIds.Name -join ', ')"
}

$mainManifest = $manifests | Where-Object Path -eq $MainManifestPath.Replace('\', '/')
if (-not $mainManifest) {
    throw "Main manifest '$MainManifestPath' was not found."
}

$manifestById = @{}
foreach ($manifest in $manifests) {
    $manifestById[$manifest.Id.ToLowerInvariant()] = $manifest
}

$internalDependencies = @(
    foreach ($manifest in $manifests) {
        foreach ($dependency in $manifest.Dependencies) {
            $dependencyId = $dependency.Id.ToLowerInvariant()
            if ($manifestById.ContainsKey($dependencyId)) {
                [pscustomobject]@{
                    ManifestPath = $manifest.Path
                    DependencyId = $dependency.Id
                    DependencyName = $dependency.Name
                    Version = $dependency.Version
                    ProposedVersion = $manifestById[$dependencyId].ProposedVersion
                    IsFashionModuleDependency = $manifest.Path.StartsWith('FashionModule/', [StringComparison]::OrdinalIgnoreCase) -and
                        $dependencyId -eq $mainManifest.Id.ToLowerInvariant()
                }
            }
        }
    }
)

$globalSettingsPath = Join-Path $root '.github/AL-Go-Settings.json'
$globalSettings = Get-Content -Raw -Encoding UTF8 -LiteralPath $globalSettingsPath | ConvertFrom-Json -ErrorAction Stop
$testCurrentSettingsPath = Join-Path $root '.github/Test Current.settings.json'
$testCurrentSettings = Get-Content -Raw -Encoding UTF8 -LiteralPath $testCurrentSettingsPath | ConvertFrom-Json -ErrorAction Stop
$testCurrentArtifact = [string]$testCurrentSettings.artifact
if ($testCurrentArtifact -notmatch '^//\d+\.\d+//') {
    throw "Invalid artifact setting in '.github/Test Current.settings.json': '$testCurrentArtifact'."
}
$proposedTestCurrentArtifact = [regex]::Replace($testCurrentArtifact, '^//\d+\.\d+//', '//' + $TargetVersion + '//', 1)
$settingsFiles = @(
    Get-Item -LiteralPath $globalSettingsPath
    Get-ChildItem -LiteralPath $root -Recurse -Force -File -Filter settings.json |
        Where-Object { $_.FullName -match '[\\/]\.AL-Go[\\/]settings\.json$' } |
        Sort-Object FullName
)
$settings = @(
    foreach ($file in $settingsFiles) {
        $value = Get-Content -Raw -Encoding UTF8 -LiteralPath $file.FullName | ConvertFrom-Json -ErrorAction Stop
        $repoVersion = if ($value.PSObject.Properties.Name -contains 'repoVersion') {
            [string]$value.repoVersion
        } else {
            [string]$globalSettings.repoVersion
        }
        [pscustomobject]@{
            Path = [IO.Path]::GetRelativePath($root, $file.FullName).Replace('\', '/')
            RepoVersion = $repoVersion
            Artifact = [string]$value.artifact
            VersioningStrategy = [string]$value.versioningStrategy
        }
    }
)

$gitBranch = git -C $root branch --show-current
if ($LASTEXITCODE -ne 0) { throw 'Unable to read the current Git branch.' }
$gitStatus = @(git -C $root status --short)
if ($LASTEXITCODE -ne 0) { throw 'Unable to read the Git status.' }

[pscustomobject]@{
    Root = $root
    TargetVersion = $TargetVersion
    CurrentMainVersion = $mainManifest.Version
    Branch = [string]$gitBranch
    WorkingTreeChanges = $gitStatus
    Manifests = @($manifests)
    InternalDependencies = $internalDependencies
    FashionModuleDependenciesRequiringApproval = @($internalDependencies | Where-Object IsFashionModuleDependency)
    TestCurrentSettings = [pscustomobject]@{
        Path = '.github/Test Current.settings.json'
        Artifact = $testCurrentArtifact
        ProposedArtifact = $proposedTestCurrentArtifact
    }
    ALGoSettings = $settings
} | ConvertTo-Json -Depth 8