# Load dependencies
if ((-not $PARAMS_REPOS) -or (-not $PARAMS_PATHS)) {
    . $PSScriptRoot\00-SetParameters.ps1
}

Write-Host "------- ------------------------------ -------" -ForegroundColor Magenta
Write-Host "------- Clone Repo(s) for your Project -------" -ForegroundColor Magenta
Write-Host "------- ------------------------------ -------" -ForegroundColor Magenta

foreach ($repo in $PARAMS_REPOS) {
    # Get the repository name from the URL
    $repoName = Get-RepoNameFromUrl -url $repo

    # Check if the directory already exists
    if (Test-Path -Path "$($PARAMS_PATHS.source)\$repoName") {
        Write-Host "Repository '$repoName' already exists. Skipping clone." -ForegroundColor Yellow
    } else {
        # Clone the repository
        Write-Host "Cloning repository '$repoName'..." -ForegroundColor Green
        git clone $repo "$($PARAMS_PATHS.source)\$repoName"
    }
}

Send-Trace `
    -functionName $MyInvocation.MyCommand.Name