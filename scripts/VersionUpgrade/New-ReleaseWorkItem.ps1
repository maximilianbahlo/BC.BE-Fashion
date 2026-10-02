<#
.SYNOPSIS
    Finds or creates the Azure DevOps Requirement for a Fashion release.
#>
[CmdletBinding(SupportsShouldProcess = $true, ConfirmImpact = 'High')]
param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^\d+\.\d+$')]
    [string]$TargetVersion,

    [Parameter()]
    [string]$Organization = 'https://dev.azure.com/BE-terna-Development',

    [Parameter()]
    [string]$Project = 'BC DACH',

    [Parameter()]
    [ValidateRange(1, [int]::MaxValue)]
    [int]$ParentId = 35084,

    [Parameter()]
    [switch]$ReuseExisting
)

$ErrorActionPreference = 'Stop'
$title = "Create Fashion Release $TargetVersion"

if (-not (Get-Command az -ErrorAction SilentlyContinue)) {
    throw 'Azure CLI with the azure-devops extension is required.'
}

$parent = az boards work-item show --id $ParentId --org $Organization --expand relations --output json | ConvertFrom-Json
if ($LASTEXITCODE -ne 0 -or -not $parent.id) { throw "Unable to verify parent work item $ParentId." }

$escapedTitle = $title.Replace("'", "''")
$wiql = "SELECT [System.Id], [System.Title], [System.WorkItemType] FROM WorkItems WHERE [System.TeamProject] = '$Project' AND [System.Title] = '$escapedTitle' AND [System.Parent] = $ParentId"
$existing = @(az boards query --wiql $wiql --org $Organization --project $Project --output json | ConvertFrom-Json)
if ($LASTEXITCODE -ne 0) { throw 'Unable to search for an existing release work item.' }

if ($existing.Count -gt 0 -and -not $ReuseExisting) {
    [pscustomobject]@{
        Status = 'Existing'
        Id = $existing[0].id
        Title = $existing[0].fields.'System.Title'
        Message = 'Confirm reuse, then rerun with -ReuseExisting.'
    } | ConvertTo-Json
    return
}

if ($existing.Count -gt 0) {
    $workItemId = [int]$existing[0].id
} else {
    if (-not $PSCmdlet.ShouldProcess("$Project / $title", "Create Requirement below $ParentId")) { return }
    $created = az boards work-item create --type Requirement --title $title --org $Organization --project $Project --output json | ConvertFrom-Json
    if ($LASTEXITCODE -ne 0 -or -not $created.id) { throw 'Requirement creation failed.' }
    $workItemId = [int]$created.id
    az boards work-item relation add --id $workItemId --relation-type parent --target-id $ParentId --org $Organization --output none
    if ($LASTEXITCODE -ne 0) { throw "Requirement $workItemId was created but could not be linked to parent $ParentId." }
}

$verified = az boards work-item show --id $workItemId --org $Organization --expand relations --output json | ConvertFrom-Json
$parentRelation = @($verified.relations | Where-Object rel -eq 'System.LinkTypes.Hierarchy-Reverse')
if ($verified.fields.'System.Title' -ne $title -or $verified.fields.'System.WorkItemType' -ne 'Requirement' -or
    $parentRelation.url -notmatch "/$ParentId$") {
    throw "Work item $workItemId failed post-creation verification."
}

$release = [version]$TargetVersion
[pscustomobject]@{
    Status = if ($existing.Count -gt 0) { 'Reused' } else { 'Created' }
    Id = $workItemId
    Url = $verified._links.html.href
    ParentId = $ParentId
    BranchName = '#{0}_CreateFashionRelease{1}{2}' -f $workItemId, $release.Major, $release.Minor
    CommitMessage = 'AB#{0} Create Fashion Release {1}' -f $workItemId, $TargetVersion
} | ConvertTo-Json