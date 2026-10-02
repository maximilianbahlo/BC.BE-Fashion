<#
.SYNOPSIS
    Regression-tests the version upgrade scripts in a temporary repository clone.
#>
[CmdletBinding()]
param(
    [Parameter()]
    [string]$RootPath = '.'
)

$ErrorActionPreference = 'Stop'
$root = (Resolve-Path -LiteralPath $RootPath).Path
$temporaryRoot = Join-Path ([IO.Path]::GetTempPath()) ('bc-version-upgrade-' + [guid]::NewGuid())

try {
    git clone --quiet --no-hardlinks $root $temporaryRoot
    if ($LASTEXITCODE -ne 0) { throw 'Unable to create the temporary test repository.' }

    Copy-Item -LiteralPath (Join-Path $root 'scripts/VersionUpgrade') -Destination (Join-Path $temporaryRoot 'scripts') -Recurse -Force
    $scriptRoot = Join-Path $temporaryRoot 'scripts/VersionUpgrade'
    $editorPath = Join-Path $scriptRoot 'Set-VersionUpgradeFiles.ps1'
    $plannerPath = Join-Path $scriptRoot 'Get-VersionUpgradePlan.ps1'
    $validatorPath = Join-Path $scriptRoot 'Test-VersionUpgradeState.ps1'
    $editorParameters = @{
        RootPath = $temporaryRoot
        TargetVersion = '29.0'
        ApplicationVersion = '29.0.0.0'
        PlatformVersion = '29.0.0.0'
        RuntimeVersion = '18.0'
        ArtifactVersion = '29.0.12345.67890'
        UpdateLocalEnvironment = $true
    }
    $validatorParameters = @{
        RootPath = $temporaryRoot
        TargetVersion = '29.0'
        ApplicationVersion = '29.0.0.0'
        PlatformVersion = '29.0.0.0'
        RuntimeVersion = '18.0'
        ArtifactVersion = '29.0.12345.67890'
        RequireFashionDependencies = $true
        RequireLocalEnvironment = $true
    }

    $firstRun = & $editorPath @editorParameters | ConvertFrom-Json
    $plan = & $plannerPath -RootPath $temporaryRoot -TargetVersion '29.0' | ConvertFrom-Json
    $changedProtectedDependencies = @($plan.FashionModuleDependenciesRequiringApproval | Where-Object Version -ne '28.5.0.0')
    if ($changedProtectedDependencies.Count -ne 0) {
        throw 'Fashion module dependencies changed without approval.'
    }

    & $editorPath @editorParameters -IncludeFashionDependencies | Out-Null
    $validation = & $validatorPath @validatorParameters | ConvertFrom-Json
    $secondRun = & $editorPath @editorParameters -IncludeFashionDependencies | ConvertFrom-Json
    if (@($secondRun.ChangedFiles).Count -ne 0) { throw 'The editor is not idempotent.' }

    [pscustomobject]@{
        InitialChangedFileCount = @($firstRun.ChangedFiles).Count
        ProtectedDependencyCount = @($plan.FashionModuleDependenciesRequiringApproval).Count
        Validation = $validation.Result
        Idempotent = $true
    } | ConvertTo-Json
} finally {
    if (Test-Path -LiteralPath $temporaryRoot) {
        Remove-Item -LiteralPath $temporaryRoot -Recurse -Force
    }
}