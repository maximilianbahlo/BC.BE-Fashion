<#
.SYNOPSIS
    Regression-tests the version upgrade scripts in a temporary repository clone.
.DESCRIPTION
    Captures protected dependency versions before editing and verifies that they
    remain unchanged without approval, regardless of the repository release.
    Tests repository repoVersion updates, project overrides, and inheritance.
    Verifies that KeepInternalDependencies leaves internal dependencies unchanged.
    Verifies that WhatIf leaves the temporary repository unchanged.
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
    $utf8WithoutBom = New-Object System.Text.UTF8Encoding($false)
    $globalSettingsPath = Join-Path $temporaryRoot '.github/AL-Go-Settings.json'
    $globalSettingsText = Get-Content -Raw -Encoding UTF8 -LiteralPath $globalSettingsPath
    $globalSettingsText = [regex]::Replace($globalSettingsText, '("repoVersion"\s*:\s*")[^"]*(")', '${1}0.0${2}')
    [IO.File]::WriteAllText($globalSettingsPath, $globalSettingsText, $utf8WithoutBom)
    $testCurrentSettingsPath = Join-Path $temporaryRoot '.github/Test Current.settings.json'
    $testCurrentSettings = Get-Content -Raw -Encoding UTF8 -LiteralPath $testCurrentSettingsPath | ConvertFrom-Json
    $originalTestCurrentArtifact = [string]$testCurrentSettings.artifact
    $projectSettingsPath = Join-Path $temporaryRoot 'build/projects/FashionModule-ItemCorrection/.AL-Go/settings.json'
    $projectSettingsText = Get-Content -Raw -Encoding UTF8 -LiteralPath $projectSettingsPath
    $projectSettings = $projectSettingsText | ConvertFrom-Json
    if ($projectSettings.PSObject.Properties.Name -contains 'repoVersion') {
        $projectSettingsText = [regex]::Replace($projectSettingsText, '("repoVersion"\s*:\s*")[^"]*(")', '${1}0.0${2}')
    } else {
        $projectSettingsText = $projectSettingsText.Insert($projectSettingsText.IndexOf('{') + 1, "`n  `"repoVersion`": `"0.0`",")
    }
    [IO.File]::WriteAllText($projectSettingsPath, $projectSettingsText, $utf8WithoutBom)
    $inheritedSettingsPath = Join-Path $temporaryRoot 'build/projects/FashionSource/.AL-Go/settings.json'
    $inheritedSettingsText = Get-Content -Raw -Encoding UTF8 -LiteralPath $inheritedSettingsPath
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

    $initialPlan = & $plannerPath -RootPath $temporaryRoot -TargetVersion '29.0' | ConvertFrom-Json
    if ($initialPlan.TestCurrentSettings.Artifact -ne $originalTestCurrentArtifact -or
        $initialPlan.TestCurrentSettings.ProposedArtifact -ne '//29.0//latest') {
        throw 'The planner did not report the current and proposed Test Current artifact settings.'
    }

    $protectedDependencies = @($initialPlan.FashionModuleDependenciesRequiringApproval)
    if ($protectedDependencies.Count -eq 0) {
        throw 'No protected Fashion module dependencies found to test.'
    }

    $beforeWhatIf = @(git -C $temporaryRoot diff --no-ext-diff)
    if ($LASTEXITCODE -ne 0) { throw 'Unable to read the diff before WhatIf.' }
    $whatIfRun = & $editorPath @editorParameters -WhatIf | ConvertFrom-Json
    $afterWhatIf = @(git -C $temporaryRoot diff --no-ext-diff)
    if ($LASTEXITCODE -ne 0) { throw 'Unable to read the diff after WhatIf.' }
    if (($beforeWhatIf -join "`n") -cne ($afterWhatIf -join "`n") -or
        @($whatIfRun.ChangedFiles).Count -ne 0 -or -not $whatIfRun.WhatIf) {
        throw 'WhatIf changed the temporary repository or reported actual changes.'
    }

    $firstRun = & $editorPath @editorParameters | ConvertFrom-Json
    $testCurrentSettings = Get-Content -Raw -Encoding UTF8 -LiteralPath $testCurrentSettingsPath | ConvertFrom-Json
    if ($testCurrentSettings.artifact -notmatch '^//29\.0//') {
        throw ".github/Test Current.settings.json: artifact is $($testCurrentSettings.artifact)"
    }

    $plan = & $plannerPath -RootPath $temporaryRoot -TargetVersion '29.0' | ConvertFrom-Json
    $changedProtectedDependencies = @(Compare-Object -ReferenceObject $protectedDependencies `
        -DifferenceObject @($plan.FashionModuleDependenciesRequiringApproval) `
        -Property ManifestPath, DependencyId, Version)
    if ($changedProtectedDependencies.Count -ne 0) {
        throw 'Fashion module dependencies changed without approval.'
    }
    $globalSettings = Get-Content -Raw -Encoding UTF8 -LiteralPath $globalSettingsPath | ConvertFrom-Json
    $projectSettings = Get-Content -Raw -Encoding UTF8 -LiteralPath $projectSettingsPath | ConvertFrom-Json
    if ($globalSettings.repoVersion -ne $editorParameters.TargetVersion -or
        $projectSettings.repoVersion -ne $editorParameters.TargetVersion) {
        throw 'Repository and project repoVersion settings were not updated.'
    }
    if ((Get-Content -Raw -Encoding UTF8 -LiteralPath $inheritedSettingsPath) -cne $inheritedSettingsText) {
        throw 'Inherited project settings were changed unnecessarily.'
    }
    $inheritedSettings = $plan.ALGoSettings | Where-Object Path -eq 'build/projects/FashionSource/.AL-Go/settings.json'
    if ($inheritedSettings.RepoVersion -ne $editorParameters.TargetVersion) {
        throw 'The planner did not resolve the inherited repoVersion.'
    }

    & $editorPath @editorParameters -IncludeFashionDependencies | Out-Null
    $validation = & $validatorPath @validatorParameters | ConvertFrom-Json
    $secondRun = & $editorPath @editorParameters -IncludeFashionDependencies | ConvertFrom-Json
    if (@($secondRun.ChangedFiles).Count -ne 0) { throw 'The editor is not idempotent.' }

    foreach ($settingsPath in @($globalSettingsPath, $projectSettingsPath)) {
        $settingsText = Get-Content -Raw -Encoding UTF8 -LiteralPath $settingsPath
        $invalidSettingsText = [regex]::Replace($settingsText, '("repoVersion"\s*:\s*")[^"]*(")', '${1}0.0${2}')
        [IO.File]::WriteAllText($settingsPath, $invalidSettingsText, $utf8WithoutBom)
        $relativePath = [IO.Path]::GetRelativePath($temporaryRoot, $settingsPath).Replace('\', '/')
        $rejected = $false
        try {
            & $validatorPath @validatorParameters | Out-Null
        } catch {
            if ($_.Exception.Message -notlike "*${relativePath}: repoVersion is 0.0*") { throw }
            $rejected = $true
        }
        if (-not $rejected) { throw "The validator accepted an incorrect repoVersion in '$relativePath'." }
        [IO.File]::WriteAllText($settingsPath, $settingsText, $utf8WithoutBom)
    }

    $testCurrentSettingsText = Get-Content -Raw -Encoding UTF8 -LiteralPath $testCurrentSettingsPath
    $invalidTestCurrentSettingsText = [regex]::Replace($testCurrentSettingsText, '("artifact"\s*:\s*")//29\.0//', '${1}//0.0//')
    [IO.File]::WriteAllText($testCurrentSettingsPath, $invalidTestCurrentSettingsText, $utf8WithoutBom)
    $rejectedTestCurrentArtifact = $false
    try {
        & $validatorPath @validatorParameters | Out-Null
    } catch {
        if ($_.Exception.Message -notlike '*.github/Test Current.settings.json: artifact is*') { throw }
        $rejectedTestCurrentArtifact = $true
    }
    if (-not $rejectedTestCurrentArtifact) {
        throw 'The validator accepted an incorrect artifact in .github/Test Current.settings.json.'
    }
    [IO.File]::WriteAllText($testCurrentSettingsPath, $testCurrentSettingsText, $utf8WithoutBom)

    $keepTarget = '99.1'
    $keepArtifactVersion = '99.1.12345.67890'
    $planBeforeKeep = & $plannerPath -RootPath $temporaryRoot -TargetVersion $keepTarget | ConvertFrom-Json
    if (@($planBeforeKeep.InternalDependencies | Where-Object { $_.Version -ne $_.ProposedVersion }).Count -eq 0) {
        throw 'No internal dependencies differ from the KeepInternalDependencies target.'
    }
    & $editorPath -RootPath $temporaryRoot -TargetVersion $keepTarget -ArtifactVersion $keepArtifactVersion `
        -UpdateLocalEnvironment -KeepInternalDependencies | Out-Null
    $planAfterKeep = & $plannerPath -RootPath $temporaryRoot -TargetVersion $keepTarget | ConvertFrom-Json
    $changedInternalDependencies = @(Compare-Object -ReferenceObject @($planBeforeKeep.InternalDependencies) `
        -DifferenceObject @($planAfterKeep.InternalDependencies) `
        -Property ManifestPath, DependencyId, Version)
    if ($changedInternalDependencies.Count -ne 0) {
        throw 'Internal dependencies changed despite KeepInternalDependencies.'
    }
    & $validatorPath -RootPath $temporaryRoot -TargetVersion $keepTarget -ArtifactVersion $keepArtifactVersion `
        -RequireLocalEnvironment -KeepInternalDependencies | Out-Null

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