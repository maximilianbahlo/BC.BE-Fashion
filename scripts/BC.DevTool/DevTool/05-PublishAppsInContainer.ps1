# Load dependencies
if ((-not $PARAMS_ARTIFACT) -or (-not $PARAMS_CONTAINER) -or (-not $PARAMS_PATHS)) {
    . $PSScriptRoot\00-SetParameters.ps1
}
Write-Host "------- ------------------------- -------" -ForegroundColor Magenta
Write-Host "------- Publish Apps in Container -------" -ForegroundColor Magenta
Write-Host "------- ------------------------- -------" -ForegroundColor Magenta

$sharedDockerPath = $bcContainerHelperConfig.bcartifactsCacheFolder
$projectArtifactPath = $PARAMS_PATHS.artifacts

if (Get-ChildItem "$projectArtifactPath" -Recurse -Filter "*.nupkg" -ErrorAction SilentlyContinue) {
    Write-Host "Extracting app files from nuget" -ForegroundColor Yellow
    Open-AppFilesFromNuget -artifactPath $projectArtifactPath
}

Write-Host "Create Workdir"
$workdir = Join-Path "$sharedDockerPath" "workdir"
$null = New-Item -Path $workdir -ItemType Directory -Force -ErrorAction SilentlyContinue
$null = Get-ChildItem -Path $workdir -Filter "*.app" | Remove-Item -Force

Write-Host "Copy app files to shared path"
Copy-ArtifactAppFiles -fromPath $projectArtifactPath -toPath $workdir
    
Write-Host "Remove Multiple Artifacts"
Remove-MultipleArtifacts -ArtifactPath $workdir

if (-not $PARAMS_CONTAINER.includeTestToolkit) {
    Write-Host "Remove Test Apps"
    Remove-TestArtifacts -ArtifactPath $workdir
}

Write-Host "Sorting app dependencies"
$sortedApps = Sort-AppFilesByDependencies -appFiles @((Get-ChildItem -Path $workdir -Filter "*.app").FullName)
Write-Host "Found the following apps:" -ForegroundColor DarkCyan
$sortedApps

Write-Host "Publishing, Sync, Install or Update Apps" -ForegroundColor Magenta
[pscredential]$credential = $PARAMS_CONTAINER.credential


foreach ($app in $sortedApps) {
    $null = Publish-BCApp `
        -containerName $PARAMS_CONTAINER.containerName `
        -app $app `
        -authMethode $PARAMS_CONTAINER.auth `
        -credential $credential
}

Send-Trace `
    -functionName $MyInvocation.MyCommand.Name