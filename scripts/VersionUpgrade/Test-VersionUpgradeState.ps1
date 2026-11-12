<#
.SYNOPSIS
    Validates the local state after a BC.BE-Fashion version upgrade.
.DESCRIPTION
    Validates repository and effective project repoVersion settings, including
    project settings that inherit the repository version.
#>
[CmdletBinding()]
param(
    [Parameter()]
    [string]$RootPath = '.',

    [Parameter(Mandatory = $true)]
    [ValidatePattern('^\d+\.\d+$')]
    [string]$TargetVersion,

    [Parameter()]
    [string]$ApplicationVersion,

    [Parameter()]
    [string]$PlatformVersion,

    [Parameter()]
    [string]$RuntimeVersion,

    [Parameter()]
    [string]$ArtifactVersion,

    [Parameter()]
    [switch]$RequireFashionDependencies,

    [Parameter()]
    [switch]$KeepInternalDependencies,

    [Parameter()]
    [switch]$RequireLocalEnvironment
)

$ErrorActionPreference = 'Stop'
if ($KeepInternalDependencies -and $RequireFashionDependencies) {
    throw 'KeepInternalDependencies cannot be combined with RequireFashionDependencies.'
}
$root = (Resolve-Path -LiteralPath $RootPath).Path
$plannerPath = Join-Path $PSScriptRoot 'Get-VersionUpgradePlan.ps1'
$plan = & $plannerPath -RootPath $root -TargetVersion $TargetVersion | ConvertFrom-Json
$errors = New-Object System.Collections.Generic.List[string]

foreach ($manifest in $plan.Manifests) {
    if ($manifest.Version -notmatch ('^' + [regex]::Escape($TargetVersion) + '\.\d+\.\d+$')) {
        $errors.Add("$($manifest.Path): app version is $($manifest.Version)")
    }
    if ($ApplicationVersion -and $manifest.Application -ne $ApplicationVersion) {
        $errors.Add("$($manifest.Path): application is $($manifest.Application)")
    }
    if ($PlatformVersion -and $manifest.Platform -ne $PlatformVersion) {
        $errors.Add("$($manifest.Path): platform is $($manifest.Platform)")
    }
    if ($RuntimeVersion -and $manifest.Runtime -ne $RuntimeVersion) {
        $errors.Add("$($manifest.Path): runtime is $($manifest.Runtime)")
    }
}

foreach ($dependency in $plan.InternalDependencies) {
    if ($KeepInternalDependencies -or ($dependency.IsFashionModuleDependency -and -not $RequireFashionDependencies)) { continue }
    if ($dependency.Version -ne $dependency.ProposedVersion) {
        $errors.Add("$($dependency.ManifestPath): dependency $($dependency.DependencyName) is $($dependency.Version), expected $($dependency.ProposedVersion)")
    }
}

foreach ($settings in $plan.ALGoSettings) {
    if ($settings.RepoVersion -ne $TargetVersion) {
        $errors.Add("$($settings.Path): repoVersion is $($settings.RepoVersion)")
    }
}

[xml]$nuget = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $root '.nuget/nugetSpec.src.nuspec')
if ([string]$nuget.package.metadata.version -ne "$TargetVersion.0") {
    $errors.Add(".nuget/nugetSpec.src.nuspec: version is $($nuget.package.metadata.version)")
}

if ($ArtifactVersion) {
    $globalSettings = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $root '.github/AL-Go-Settings.json') | ConvertFrom-Json
    if ([string]$globalSettings.artifact -notmatch ('^bcartifacts/Sandbox/' + [regex]::Escape($ArtifactVersion) + '/de(?:/|$)')) {
        $errors.Add(".github/AL-Go-Settings.json: artifact is $($globalSettings.artifact)")
    }
}

$testCurrentSettings = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $root '.github/Test Current.settings.json') | ConvertFrom-Json
if ([string]$testCurrentSettings.artifact -notmatch ('^//' + [regex]::Escape($TargetVersion) + '//')) {
    $errors.Add(".github/Test Current.settings.json: artifact is $($testCurrentSettings.artifact)")
}

if ($RequireLocalEnvironment) {
    $target = [version]$TargetVersion
    $containerName = 'Cronus{0}-{1}' -f $target.Major, $target.Minor
    $workspaceText = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $root 'workspace.be-fashion.code-workspace')
    $cronusText = Get-Content -Raw -Encoding UTF8 -LiteralPath (Join-Path $root 'scripts/DevToolConnector/CronusConfig.ps1')
    if ($workspaceText -notmatch [regex]::Escape($containerName)) { $errors.Add("Workspace launch does not reference $containerName") }
    if ($cronusText -notmatch [regex]::Escape($containerName)) { $errors.Add("CronusConfig.ps1 does not reference $containerName") }
    if ($cronusText -notmatch ('(?m)^\s*version\s*=\s*"' + [regex]::Escape($TargetVersion) + '"')) {
        $errors.Add("CronusConfig.ps1 does not use artifact version $TargetVersion")
    }
}

if ($errors.Count -gt 0) {
    throw "Version upgrade validation failed:`n- $($errors -join "`n- ")"
}

[pscustomobject]@{
    TargetVersion = $TargetVersion
    ManifestCount = $plan.Manifests.Count
    InternalDependencyCount = $plan.InternalDependencies.Count
    Result = 'Valid'
} | ConvertTo-Json