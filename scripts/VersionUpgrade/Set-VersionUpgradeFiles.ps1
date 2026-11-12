<#
.SYNOPSIS
    Applies approved BC.BE-Fashion version changes while preserving file layout.
.DESCRIPTION
    Updates the repository repoVersion and explicit project overrides while
    leaving project settings that inherit the repository version unchanged.
#>
[CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium')]
param(
    [Parameter()]
    [string]$RootPath = '.',

    [Parameter(Mandatory = $true)]
    [ValidatePattern('^\d+\.\d+$')]
    [string]$TargetVersion,

    [Parameter()]
    [ValidatePattern('^\d+\.\d+\.\d+\.\d+$')]
    [string]$ApplicationVersion,

    [Parameter()]
    [ValidatePattern('^\d+\.\d+\.\d+\.\d+$')]
    [string]$PlatformVersion,

    [Parameter()]
    [ValidatePattern('^\d+\.\d+$')]
    [string]$RuntimeVersion,

    [Parameter()]
    [ValidatePattern('^\d+\.\d+\.\d+\.\d+$')]
    [string]$ArtifactVersion,

    [Parameter()]
    [switch]$IncludeFashionDependencies,

    [Parameter()]
    [switch]$KeepInternalDependencies,

    [Parameter()]
    [switch]$UpdateLocalEnvironment
)

$ErrorActionPreference = 'Stop'
if ($KeepInternalDependencies -and $IncludeFashionDependencies) {
    throw 'KeepInternalDependencies cannot be combined with IncludeFashionDependencies.'
}
$root = (Resolve-Path -LiteralPath $RootPath).Path
$target = [version]$TargetVersion
$utf8WithoutBom = New-Object System.Text.UTF8Encoding($false)
$changedFiles = New-Object System.Collections.Generic.List[string]

function Set-FileText {
    [CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'Medium')]
    param(
        [Parameter(Mandatory = $true)][string]$Path,
        [Parameter(Mandatory = $true)][string]$OldText,
        [Parameter(Mandatory = $true)][string]$NewText
    )

    if ($OldText -ceq $NewText) { return }
    $relativePath = [IO.Path]::GetRelativePath($root, $Path).Replace('\', '/')
    if ($PSCmdlet.ShouldProcess($relativePath, 'Update version settings')) {
        [IO.File]::WriteAllText($Path, $NewText, $utf8WithoutBom)
        $changedFiles.Add($relativePath)
    }
}

function Set-JsonStringProperty {
    param(
        [Parameter(Mandatory = $true)][string]$Text,
        [Parameter(Mandatory = $true)][string]$Name,
        [Parameter(Mandatory = $true)][string]$Value,
        [Parameter()][switch]$Required
    )

    $pattern = [regex]::new('(?m)^(\s*"' + [regex]::Escape($Name) + '"\s*:\s*")[^"]*(")')
    $propertyMatches = $pattern.Matches($Text)
    if ($Required -and $propertyMatches.Count -eq 0) {
        throw "Expected a '$Name' property."
    }
    if ($propertyMatches.Count -eq 0) { return $Text }
    return $pattern.Replace($Text, '${1}' + $Value + '${2}', 1)
}

$manifestFiles = Get-ChildItem -LiteralPath $root -Recurse -File -Filter app.json |
    Where-Object { $_.FullName -notmatch '[\\/](\.git|\.alpackages|node_modules|build)[\\/]' } |
    Sort-Object FullName
$manifests = @{}
foreach ($file in $manifestFiles) {
    $manifest = Get-Content -Raw -Encoding UTF8 -LiteralPath $file.FullName | ConvertFrom-Json -ErrorAction Stop
    $manifests[[string]$manifest.id.ToLowerInvariant()] = [pscustomobject]@{ File = $file; Value = $manifest }
}

$mainAppId = '9ca43dd6-c7c1-4045-b85f-a09da1c2ca4a'
if (-not $manifests.ContainsKey($mainAppId)) {
    throw 'The main BE-terna Fashion manifest was not found.'
}

foreach ($entry in $manifests.Values) {
    $file = $entry.File
    $manifest = $entry.Value
    $oldText = Get-Content -Raw -Encoding UTF8 -LiteralPath $file.FullName
    $currentVersion = [version]$manifest.version
    $newVersion = '{0}.{1}.{2}.{3}' -f $target.Major, $target.Minor, $currentVersion.Build, $currentVersion.Revision
    $newText = Set-JsonStringProperty -Text $oldText -Name 'version' -Value $newVersion -Required

    foreach ($dependency in @($manifest.dependencies)) {
        $dependencyId = [string]$dependency.id.ToLowerInvariant()
        if ($KeepInternalDependencies -or -not $manifests.ContainsKey($dependencyId)) { continue }
        $relativePath = [IO.Path]::GetRelativePath($root, $file.FullName).Replace('\', '/')
        $isProtectedFashionDependency = $relativePath.StartsWith('FashionModule/', [StringComparison]::OrdinalIgnoreCase) -and
            $dependencyId -eq $mainAppId
        if ($isProtectedFashionDependency -and -not $IncludeFashionDependencies) { continue }

        $dependencyVersion = [version]$manifests[$dependencyId].Value.version
        $newDependencyVersion = '{0}.{1}.{2}.{3}' -f $target.Major, $target.Minor, $dependencyVersion.Build, $dependencyVersion.Revision
        $dependencyPattern = [regex]::new('(?s)(\{[^{}]*"id"\s*:\s*"' + [regex]::Escape([string]$dependency.id) + '"[^{}]*"version"\s*:\s*")[^"]*(")')
        if ($dependencyPattern.Matches($newText).Count -ne 1) {
            throw "Expected one dependency '$($dependency.id)' in '$relativePath'."
        }
        $newText = $dependencyPattern.Replace($newText, '${1}' + $newDependencyVersion + '${2}', 1)
    }

    if ($ApplicationVersion) { $newText = Set-JsonStringProperty -Text $newText -Name 'application' -Value $ApplicationVersion -Required }
    if ($PlatformVersion) { $newText = Set-JsonStringProperty -Text $newText -Name 'platform' -Value $PlatformVersion -Required }
    if ($RuntimeVersion) { $newText = Set-JsonStringProperty -Text $newText -Name 'runtime' -Value $RuntimeVersion -Required }
    Set-FileText -Path $file.FullName -OldText $oldText -NewText $newText
}

$globalSettingsPath = Join-Path $root '.github/AL-Go-Settings.json'
$oldText = Get-Content -Raw -Encoding UTF8 -LiteralPath $globalSettingsPath
$newText = Set-JsonStringProperty -Text $oldText -Name 'repoVersion' -Value $TargetVersion -Required
Set-FileText -Path $globalSettingsPath -OldText $oldText -NewText $newText

$settingsFiles = Get-ChildItem -LiteralPath $root -Recurse -Force -File -Filter settings.json |
    Where-Object { $_.FullName -match '[\\/]\.AL-Go[\\/]settings\.json$' }
foreach ($file in $settingsFiles) {
    $oldText = Get-Content -Raw -Encoding UTF8 -LiteralPath $file.FullName
    $newText = Set-JsonStringProperty -Text $oldText -Name 'repoVersion' -Value $TargetVersion
    Set-FileText -Path $file.FullName -OldText $oldText -NewText $newText
}

$testCurrentSettingsPath = Join-Path $root '.github/Test Current.settings.json'
$oldText = Get-Content -Raw -Encoding UTF8 -LiteralPath $testCurrentSettingsPath
$testArtifactPattern = [regex]'("artifact"\s*:\s*")//\d+\.\d+(//[^"]*")'
if ($testArtifactPattern.Matches($oldText).Count -ne 1) {
    throw 'Expected one //Major.Minor// artifact in .github/Test Current.settings.json.'
}
$newText = $testArtifactPattern.Replace($oldText, '${1}//' + $TargetVersion + '${2}', 1)
Set-FileText -Path $testCurrentSettingsPath -OldText $oldText -NewText $newText

$nugetPath = Join-Path $root '.nuget/nugetSpec.src.nuspec'
if (Test-Path -LiteralPath $nugetPath) {
    $oldText = Get-Content -Raw -Encoding UTF8 -LiteralPath $nugetPath
    $nugetVersionPattern = [regex]'(<version>)\d+\.\d+\.\d+(</version>)'
    $newText = $nugetVersionPattern.Replace($oldText, '${1}' + $TargetVersion + '.0${2}', 1)
    Set-FileText -Path $nugetPath -OldText $oldText -NewText $newText
}

if ($ArtifactVersion) {
    $settingsPath = Join-Path $root '.github/AL-Go-Settings.json'
    $oldText = Get-Content -Raw -Encoding UTF8 -LiteralPath $settingsPath
    $artifactPattern = [regex]'(bcartifacts/Sandbox/)\d+\.\d+\.\d+\.\d+(/de(?:/[^"?]*)?(?:\?[^" ]*)?)'
    if ($artifactPattern.Matches($oldText).Count -ne 1) { throw 'Expected one Sandbox/de artifact setting.' }
    $newText = $artifactPattern.Replace($oldText, '${1}' + $ArtifactVersion + '${2}', 1)
    Set-FileText -Path $settingsPath -OldText $oldText -NewText $newText
}

if ($UpdateLocalEnvironment) {
    $containerName = 'Cronus{0}-{1}' -f $target.Major, $target.Minor
    $workspacePath = Join-Path $root 'workspace.be-fashion.code-workspace'
    $oldText = Get-Content -Raw -Encoding UTF8 -LiteralPath $workspacePath
    $newText = [regex]::Replace($oldText, 'Cronus\d+-\d+', $containerName)
    Set-FileText -Path $workspacePath -OldText $oldText -NewText $newText

    $cronusConfigPath = Join-Path $root 'scripts/DevToolConnector/CronusConfig.ps1'
    $oldText = Get-Content -Raw -Encoding UTF8 -LiteralPath $cronusConfigPath
    $newText = [regex]::Replace($oldText, 'Cronus\d+-\d+', $containerName)
    $newText = [regex]::Replace($newText, '(?m)^(\s*version\s*=\s*)"\d+\.\d+"', '${1}"' + $TargetVersion + '"')
    Set-FileText -Path $cronusConfigPath -OldText $oldText -NewText $newText
}

[pscustomobject]@{
    TargetVersion = $TargetVersion
    ChangedFiles = $changedFiles.ToArray()
    WhatIf = [bool]$WhatIfPreference
} | ConvertTo-Json -Depth 3