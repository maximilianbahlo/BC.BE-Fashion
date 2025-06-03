Write-Host "------- ------------------------ -------" -ForegroundColor Magenta
Write-Host "------- Starting BE-Tasks.ps1 -------" -ForegroundColor Magenta
Write-Host "------- ------------------------ -------" -ForegroundColor Magenta

# Load dependencies
if ((-not $PARAMS_ARTIFACT) -or (-not $PARAMS_CONTAINER) -or (-not $PARAMS_PATHS)) {
    . $PSScriptRoot\00-SetParameters.ps1
}

# Load Tasks
Import-Module $PSScriptRoot\Tasks\Tasks.psm1