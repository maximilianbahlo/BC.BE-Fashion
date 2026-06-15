<#
.SYNOPSIS
    Creates or updates the pull request for an AL-Go artifact pin change.
#>
[CmdletBinding()]
param(
    [Parameter()]
    [string]$SettingsPath = '.github/AL-Go-Settings.json',

    [Parameter()]
    [string]$UpdateBranch = 'automation/update-al-go-artifact',

    [Parameter()]
    [string]$TargetBranch = $env:TARGET_BRANCH,

    [Parameter()]
    [string]$OldArtifact = $env:OLD_ARTIFACT,

    [Parameter()]
    [string]$NewArtifact = $env:NEW_ARTIFACT,

    [Parameter()]
    [string]$ResolvedUrl = $env:RESOLVED_URL,

    [Parameter()]
    [string]$GitUserName = 'github-actions[bot]',

    [Parameter()]
    [string]$GitUserEmail = 'github-actions[bot]@users.noreply.github.com'
)

$ErrorActionPreference = 'Stop'
if ($PSVersionTable.PSVersion.Major -ge 7) {
    $PSNativeCommandUseErrorActionPreference = $true
}

if ([string]::IsNullOrWhiteSpace($TargetBranch)) {
    throw 'TargetBranch is required.'
}
if ([string]::IsNullOrWhiteSpace($OldArtifact)) {
    throw 'OldArtifact is required.'
}
if ([string]::IsNullOrWhiteSpace($NewArtifact)) {
    throw 'NewArtifact is required.'
}
if ([string]::IsNullOrWhiteSpace($ResolvedUrl)) {
    throw 'ResolvedUrl is required.'
}

git config user.name $GitUserName
git config user.email $GitUserEmail

git checkout -B $UpdateBranch
git add -- $SettingsPath
git commit -m 'chore: update AL-Go BC artifact'
git push --force-with-lease origin "HEAD:$UpdateBranch"

$title = 'chore: update AL-Go BC artifact'
$body = @"
Updates the shared AL-Go artifact pin.

- Old artifact: ``$OldArtifact``
- New artifact: ``$NewArtifact``
- Resolved URL: $ResolvedUrl

This workflow resolves the latest German sandbox artifact for the current project repoVersion baseline. Pull Request Build and CI/CD inherit this shared AL-Go setting.
"@

$existingPr = gh pr list --head $UpdateBranch --base $TargetBranch --state open --json number --jq '.[0].number // empty'

if ($existingPr) {
    gh pr edit $existingPr --title $title --body $body
    Write-Host "Updated existing artifact PR #$existingPr."
} else {
    $prUrl = gh pr create --head $UpdateBranch --base $TargetBranch --title $title --body $body
    Write-Host "Created artifact PR: $prUrl"
}