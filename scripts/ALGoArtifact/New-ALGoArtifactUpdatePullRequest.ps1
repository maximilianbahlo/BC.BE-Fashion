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

function Get-ManualPullRequestUrl {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory = $true)]
        [string]$Branch
    )

    if (-not [string]::IsNullOrWhiteSpace($env:GITHUB_SERVER_URL) -and -not [string]::IsNullOrWhiteSpace($env:GITHUB_REPOSITORY)) {
        return "$($env:GITHUB_SERVER_URL)/$($env:GITHUB_REPOSITORY)/pull/new/$Branch"
    }

    return "https://github.com/pull/new/$Branch"
}

git config user.name $GitUserName
git config user.email $GitUserEmail

git checkout -B $UpdateBranch
git add -- $SettingsPath
git commit -m 'chore: update AL-Go BC artifact'

$previousNativeCommandPreference = $PSNativeCommandUseErrorActionPreference
$PSNativeCommandUseErrorActionPreference = $false
try {
    $fetchUpdateBranchOutput = git fetch --no-tags --depth=1 origin "+refs/heads/$($UpdateBranch):refs/remotes/origin/$($UpdateBranch)" 2>&1
    $fetchUpdateBranchExitCode = $LASTEXITCODE
} finally {
    $PSNativeCommandUseErrorActionPreference = $previousNativeCommandPreference
}

if ($fetchUpdateBranchExitCode -ne 0) {
    $fetchUpdateBranchOutputText = $fetchUpdateBranchOutput | Out-String
    if ($fetchUpdateBranchOutputText -notmatch "couldn't find remote ref") {
        throw "Failed to fetch existing update branch '$UpdateBranch': $fetchUpdateBranchOutputText"
    }

    Write-Host "No existing update branch '$UpdateBranch' was found on origin. A new branch will be pushed."
}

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
    $previousNativeCommandPreference = $PSNativeCommandUseErrorActionPreference
    $PSNativeCommandUseErrorActionPreference = $false
    try {
        $prCreateOutput = gh pr create --head $UpdateBranch --base $TargetBranch --title $title --body $body 2>&1
        $prCreateExitCode = $LASTEXITCODE
    } finally {
        $PSNativeCommandUseErrorActionPreference = $previousNativeCommandPreference
    }

    if ($prCreateExitCode -ne 0) {
        $prCreateOutputText = $prCreateOutput | Out-String
        if ($prCreateOutputText -match 'GitHub Actions is not permitted to create or approve pull requests') {
            Write-Warning 'The update branch was pushed, but repository settings do not permit GitHub Actions to create pull requests with the current token.'
            Write-Warning "Create the pull request manually or configure the GHTOKENWORKFLOW secret with pull request write access: $(Get-ManualPullRequestUrl -Branch $UpdateBranch)"
            return
        }

        throw "Failed to create artifact PR: $prCreateOutputText"
    }

    $prUrl = $prCreateOutput | Select-Object -Last 1
    Write-Host "Created artifact PR: $prUrl"
}