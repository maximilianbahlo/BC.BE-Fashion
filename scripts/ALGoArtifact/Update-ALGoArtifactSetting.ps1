<#
.SYNOPSIS
    Resolves the latest Business Central artifact for the current repoVersion and updates AL-Go settings.
#>
[CmdletBinding()]
param(
    [Parameter()]
    [string]$SettingsPath = '.github/AL-Go-Settings.json',

    [Parameter()]
    [string]$RepoVersionSettingsPath = '',

    [Parameter()]
    [string]$ProjectSettingsRoot = '.',

    [Parameter()]
    [string]$StorageAccount = 'bcartifacts',

    [Parameter()]
    [string]$ArtifactType = 'sandbox',

    [Parameter()]
    [string]$Country = 'de',

    [Parameter()]
    [string]$ArtifactSelect = 'latest',

    [Parameter()]
    [string]$GitHubOutputPath = $env:GITHUB_OUTPUT
)

$ErrorActionPreference = 'Stop'

function Add-GitHubOutput {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Name,

        [Parameter(Mandatory = $true)]
        [string]$Value
    )

    if ([string]::IsNullOrWhiteSpace($GitHubOutputPath)) {
        return
    }

    Add-Content -Encoding UTF8 -Path $GitHubOutputPath -Value "$Name=$Value"
}

function Get-RepoVersionFromSettingsFile {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Path,

        [Parameter()]
        [switch]$Required
    )

    $projectSettings = Get-Content -Raw -LiteralPath $Path | ConvertFrom-Json -ErrorAction Stop
    if ($projectSettings.repoVersion) {
        return [string]$projectSettings.repoVersion
    }

    if ($Required) {
        throw "The repoVersion settings file '$Path' does not contain a repoVersion value."
    }
}

if (-not (Test-Path -LiteralPath $SettingsPath)) {
    throw "The settings file '$SettingsPath' does not exist."
}

$settingsText = Get-Content -Raw -LiteralPath $SettingsPath
$settings = $settingsText | ConvertFrom-Json -ErrorAction Stop

if (-not $settings.PSObject.Properties.Name.Contains('artifact')) {
    throw "The settings file '$SettingsPath' does not contain a top-level artifact property."
}

$oldArtifact = [string]$settings.artifact

if ([string]::IsNullOrWhiteSpace($RepoVersionSettingsPath)) {
    $projectSettingsFiles = Get-ChildItem -Path $ProjectSettingsRoot -Recurse -Force -Filter settings.json |
        Where-Object { $_.FullName -match '[\\/]\.AL-Go[\\/]settings\.json$' }
    $repoVersions = @(
        foreach ($projectSettingsFile in $projectSettingsFiles) {
            Get-RepoVersionFromSettingsFile -Path $projectSettingsFile.FullName
        }
    )
} else {
    if (-not (Test-Path -LiteralPath $RepoVersionSettingsPath)) {
        throw "The repoVersion settings file '$RepoVersionSettingsPath' does not exist."
    }

    $repoVersions = @(
        Get-RepoVersionFromSettingsFile -Path $RepoVersionSettingsPath -Required
    )
}

if ($repoVersions.Count -eq 0) {
    throw "No repoVersion values were found in project .AL-Go/settings.json files below '$ProjectSettingsRoot'."
}

$currentRepoVersion = $repoVersions |
    Sort-Object -Property { [version]$_ } -Descending |
    Select-Object -First 1

if ($currentRepoVersion -notmatch '^\d+\.\d+$') {
    throw "Expected repoVersion to use major.minor format, got '$currentRepoVersion'."
}

Write-Host "Detected current repoVersion baseline: $currentRepoVersion"

Import-Module BcContainerHelper
$resolvedUrl = @(
    Get-BCArtifactUrl `
        -storageAccount $StorageAccount `
        -type $ArtifactType `
        -version $currentRepoVersion `
        -country $Country `
        -select $ArtifactSelect |
        Where-Object { -not [string]::IsNullOrWhiteSpace($_) }
) | Select-Object -First 1

if ([string]::IsNullOrWhiteSpace($resolvedUrl)) {
    throw 'Get-BCArtifactUrl did not return an artifact URL.'
}

$resolvedUri = [uri]$resolvedUrl
$segments = $resolvedUri.AbsolutePath.Trim('/').Split('/')
if ($segments.Count -lt 3) {
    throw "Unexpected artifact URL path: $($resolvedUri.AbsolutePath)"
}

$resolvedArtifactType = $segments[0]
$version = $segments[1]
$resolvedCountry = $segments[2]

if ($resolvedArtifactType -ine $ArtifactType) {
    throw "Expected $ArtifactType artifact type, got '$resolvedArtifactType'."
}

$expectedArtifactVersionRegex = '^' + [regex]::Escape($currentRepoVersion) + '\.\d+\.\d+$'
if ($version -notmatch $expectedArtifactVersionRegex) {
    throw "Expected a $currentRepoVersion artifact version, got '$version'."
}

if ($resolvedCountry -ine $Country) {
    throw "Expected artifact country '$Country', got '$resolvedCountry'."
}

$newArtifact = "$StorageAccount/$ArtifactType/$version/$Country/$($ArtifactSelect.ToLowerInvariant())"

Add-GitHubOutput -Name 'old_artifact' -Value $oldArtifact
Add-GitHubOutput -Name 'new_artifact' -Value $newArtifact
Add-GitHubOutput -Name 'resolved_url' -Value $resolvedUrl

if ($oldArtifact -eq $newArtifact) {
    Write-Host "Artifact setting is already current: $newArtifact"
    Add-GitHubOutput -Name 'changed' -Value 'false'
    return
}

$serializedNewArtifact = ConvertTo-Json -InputObject $newArtifact -Compress
$artifactRegex = [regex]'(?m)^(\s*"artifact"\s*:\s*)"[^"]*"'
$artifactMatches = $artifactRegex.Matches($settingsText)

if ($artifactMatches.Count -ne 1) {
    throw "Expected exactly one artifact property in '$SettingsPath', found $($artifactMatches.Count)."
}

$updatedSettingsText = $artifactRegex.Replace($settingsText, '${1}' + $serializedNewArtifact, 1)
Set-Content -Encoding UTF8 -NoNewline -LiteralPath $SettingsPath -Value $updatedSettingsText

Write-Host 'Updated artifact setting:'
Write-Host "  Old: $oldArtifact"
Write-Host "  New: $newArtifact"
Write-Host "  URL: $resolvedUrl"

git diff -- $SettingsPath
Add-GitHubOutput -Name 'changed' -Value 'true'
