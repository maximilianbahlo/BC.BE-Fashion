Write-Host "------- ------------------------ -------" -ForegroundColor Magenta
Write-Host "------- Starting BE-SpeedRun.ps1 -------" -ForegroundColor Magenta
Write-Host "------- ------------------------ -------" -ForegroundColor Magenta

. $PSScriptRoot\00-SetParameters.ps1
. $PSScriptRoot\01-SetupProject.ps1
. $PSScriptRoot\02-CloneRepos.ps1
. $PSScriptRoot\03-CreateContainer.ps1
. $PSScriptRoot\04-DownloadArtifacts.ps1
. $PSScriptRoot\05-PublishAppsInContainer.ps1