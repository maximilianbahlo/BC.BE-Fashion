<#
  .SYNOPSIS
    This script removes an existing NAV/BC container.
  .PARAMETER BaseFolder
    'Agent.BuildDirectory' build variable (DevOps Services).
  .LINK
    https://dev.azure.com/BE-terna-Development/BC.DevToolkit/_wiki/wikis/BC.DevToolkit.wiki/341/Pipelines
  .EXAMPLE
    .\Remove-ExistingNavContainer.ps1 -BaseFolder $(Agent.BuildDirectory)
#>

param (
    [Parameter(Mandatory=$true)]
    [ValidateNotNullOrEmpty()]
    [string] $BaseFolder
)

$projectPath = Join-Path -Path $BaseFolder -ChildPath $env:PROJECTNAME
Write-Host "Look for existing project in $projectPath..."

if(Test-Path -Path $projectPath){
    Write-Host "Stop containers for project $env:PROJECTNAME..."    
    Push-Location -Path $projectPath
    docker-compose down
    Remove-Item $projectPath -Recurse -Force
    Pop-Location
} else {
    Write-Host "Project $env:PROJECTNAME does not exist."
}
