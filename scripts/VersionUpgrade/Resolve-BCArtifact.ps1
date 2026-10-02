<#
.SYNOPSIS
    Resolves and validates the latest German sandbox artifact for a BC release.
#>
[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^\d+\.\d+$')]
    [string]$TargetVersion
)

$ErrorActionPreference = 'Stop'
Import-Module BcContainerHelper

$artifactUrl = Get-BCArtifactUrl -type Sandbox -country de -version $TargetVersion
if ([string]::IsNullOrWhiteSpace($artifactUrl)) { throw "No Sandbox/de artifact found for $TargetVersion." }

$uri = [uri]$artifactUrl
$segments = $uri.AbsolutePath.Trim('/').Split('/')
if (-not $uri.IsAbsoluteUri -or $uri.Scheme -ne 'https' -or $segments.Count -ne 3 -or
    $segments[0] -ine 'sandbox' -or $segments[2] -ine 'de') {
    throw "Unexpected artifact URL '$artifactUrl'."
}

$artifactVersion = $segments[1]
if ($artifactVersion -notmatch '^\d+\.\d+\.\d+\.\d+$') { throw "Invalid artifact version '$artifactVersion'." }
$resolvedVersion = [version]$artifactVersion
$target = [version]$TargetVersion
if ($resolvedVersion.Major -ne $target.Major -or $resolvedVersion.Minor -ne $target.Minor) {
    throw "Artifact '$artifactVersion' does not match target '$TargetVersion'."
}

[pscustomobject]@{
    TargetVersion = $TargetVersion
    ArtifactVersion = $artifactVersion
    Url = [string]$uri.AbsoluteUri
} | ConvertTo-Json