<#
  .SYNOPSIS
    This script clones BC.Devtoolkit to a target path in a 'devtoolkit' directory.
  .PARAMETER TargetPath
    'Agent.BuildDirectory' build variable (DevOps Services).
  .LINK
    https://dev.azure.com/BE-terna-Development/BC.DevToolkit/_wiki/wikis/BC.DevToolkit.wiki/341/Pipelines
  .EXAMPLE
    .\CloneDevToolkit.ps1 -TargetPath $(Agent.BuildDirectory)
#>

param (
    [Parameter(Mandatory=$true)]
    [ValidateNotNullOrEmpty()]
    [string] $TargetPath
)

Set-Location $TargetPath

$env:GIT_REDIRECT_STDERR = '2>&1'

if($false -eq (Test-Path -Path devtoolkit)){
    git clone $env:DEVTOOLKITREPO devtoolkit
}

Set-Location devtoolkit
git checkout $env:DEVTOOLKITBRANCH
git pull
