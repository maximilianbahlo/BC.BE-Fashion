# Load dependencies
if ((-not $PARAMS_ARTIFACT) -or (-not $PARAMS_PROJECT)) {
    . $PSScriptRoot\00-SetParameters.ps1
}

Write-Host "------- ------------------ -------" -ForegroundColor Magenta
Write-Host "------- Download Artifacts -------" -ForegroundColor Magenta
Write-Host "------- ------------------ -------" -ForegroundColor Magenta

switch ($PARAMS_PROJECT.projectPlatform) {
    'AzureDevOps' {
        az login --allow-no-subscriptions --tenant "$($PARAMS_PROJECT.azureTenantId)"
        
        # Clean up the artifact folder if it exists
        if (($PARAMS_PATHS.artifacts) -and (Test-Path -Path $($PARAMS_PATHS.artifacts))) {
            Remove-Item $PARAMS_PATHS.artifacts -Recurse -Force
        }

        foreach ($packageName in $PARAMS_PROJECT.packageName) {
            Write-Host "Downloading package: $packageName"
            az artifacts universal download `
                --organization "$($PARAMS_PROJECT.azureOrganizationURL)/" `
                --scope $PARAMS_PROJECT.scope `
                --project "$($PARAMS_PROJECT.projectID)" `
                --feed "$($PARAMS_PROJECT.feed)" `
                --name "$packageName" `
                --version "$($PARAMS_PROJECT.version)" `
                --path "$($PARAMS_PATHS.artifacts)"
        }
    }
    'GitHub' {
        Get-ArtifactsFromGitHubFeed `
            -localProjectRepoPath (Get-LocalProjectRepoPath `
                -sourcePath $PARAMS_PATHS.source `
                -gitURL $PARAMS_REPOS[0]) `
            -artifactsPath $PARAMS_PATHS.artifacts `
            -version $PARAMS_ARTIFACT.version
    }
    'LocalDir' {
        Write-Host "You are using a local directory for artifacts. Please ensure you download the artifacts manually." -ForegroundColor DarkCyan
        Write-Host "The local directory is: $($PARAMS_PATHS.artifacts)" -ForegroundColor DarkCyan
        explorer $($PARAMS_PATHS.artifacts)
        Write-Host "Press any key to continue or Ctrl+C to exit." -ForegroundColor Yellow
        pause 
    }
}

Send-Trace `
    -functionName $MyInvocation.MyCommand.Name