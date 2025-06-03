# Load dependencies
# ATTENTION: Do not execute this in VS Code
# Because 
if ((-not $PARAMS_ARTIFACT) -or (-not $PARAMS_CONTAINER) -or (-not $PARAMS_EXTERNAL_DB)) {
    . $PSScriptRoot\00-SetParameters.ps1
}
Write-Host "------- ---------------------------- -------" -ForegroundColor Magenta
Write-Host "------- Creating BC Docker Container -------" -ForegroundColor Magenta
Write-Host "------- ---------------------------- -------" -ForegroundColor Magenta

Write-Host "Artifact:" -ForegroundColor DarkCyan
$PARAMS_ARTIFACT

Write-Host ""
Write-Host "Container: " -ForegroundColor DarkCyan
$PARAMS_CONTAINER 

$artifactURL = Get-BcArtifactUrl @PARAMS_ARTIFACT

$licensePath = ($PARAMS_PATHS.license | Get-ChildItem -Filter "*.bclicense" -Recurse | Select-Object -First 1).FullName
if (-not $licensePath) {
    Get-License `
        -licenseSaveToPath $PARAMS_PATHS.license `
        -version $PARAMS_ARTIFACT.version
}

$licensePath = ($PARAMS_PATHS.license | Get-ChildItem -Filter "*.bclicense" -Recurse | Select-Object -First 1).FullName

switch ($PARAMS_EXTERNAL_DB.active) {
    $true {
        Write-Host ""
        Write-Host "External DB: " -ForegroundColor DarkCyan
        $PARAMS_EXTERNAL_DB 

        New-BcContainer `
            @PARAMS_CONTAINER `
            @PARAMS_EXTERNAL_DB `
            -licenseFile $licensePath `
            -artifactUrl $artifactURL
    }
    $false {
        New-BcContainer `
            @PARAMS_CONTAINER `
            -licenseFile $licensePath `
            -artifactUrl $artifactURL
    }
}

Send-Trace `
    -functionName $MyInvocation.MyCommand.Name