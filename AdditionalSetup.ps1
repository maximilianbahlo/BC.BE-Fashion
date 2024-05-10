<#
.SYNOPSIS
    Deploy fashion app stack to a bccontainerhelper container.
.PARAMETER ContainerName
    Name of the existing container, e.g. FN-24-0.
.LINK
    https://dev.azure.com/BE-terna-Development/BC.BE-Fashion/_wiki/wikis/BC.BE-Fashion.wiki/7264/Container
.AUTHOR
    Fashion Product Development Team
#>

param(
    [Parameter(Mandatory = $true)]    
    [string]$ContainerName
)

Import-Module BcContainerHelper -DisableNameChecking

# Authenticate with BE-terna GitHub and Azure DevOps
. (Join-Path -Path "$PSScriptRoot" -ChildPath "Scripts\Authenticate-AzureAndGitHub.ps1") -CheckRequirements

# Create a new directory called "deployment" inside your project directory
$deploymentPath = Join-Path -Path "$($bcContainerHelperConfig.hostHelperFolder)" -ChildPath "Extensions\$ContainerName\my\deployment"
if (Test-Path -Path $deploymentPath) {
    Remove-Item -Path $deploymentPath -Recurse -Force
}
$null = New-Item -Path "$deploymentPath" -ItemType Directory

$reposDirectory = Join-Path -Path "$($bcContainerHelperConfig.hostHelperFolder)" -ChildPath "Extensions\$ContainerName\my\Source"
if ($false -eq (Test-Path -Path $reposDirectory)) {
    $null = New-Item -Path "$reposDirectory" -ItemType Directory
}

# can be removed after move to GitHub
Write-Host "Clone repos from Azure DevOps..." -ForegroundColor Magenta
Push-Location -Path $reposDirectory
git clone "https://BE-terna-Development@dev.azure.com/BE-terna-Development/BC.BE-Fashion-Migration/_git/BC.BE-Fashion-Migration"

Write-Host "Clone repos from GitHub" -ForegroundColor Magenta
$repositories = @(
    "BE-terna-OneBC/BC.BE-Fashion",
    "BE-terna-OneBC/BC.MDM-Cloud",
    "BE-terna-OneBC/BC.BE-AppSource-Licensing",
    "BE-terna-OneBC/BC.Controladdins",
    "BE-terna-OneBC/BC.BE-PrintConnect",
    "BE-terna-OneBC/BC.Shipping-Labels",
    "BE-terna-OneBC/BC.BE-Code"
)

foreach ($repo in $repositories) {
    # Extract repository name from the full URL
    $repoName = $repo -replace ".*/", ""
    if (Test-Path -Path $repoName -PathType Container) {
        Write-Host "Repository '$repoName' already exists. Pulling latest changes..." -ForegroundColor Cyan
        git -C $repoName pull
    }
    else {
        gh repo clone $repo
    }
}
Pop-Location

# Get latest artifacts from ci-cd workflow based on main branch, using github CLI
Push-Location -Path (Join-Path -Path $reposDirectory -ChildPath ".\BC.BE-Fashion") 
$latestMainRuns = gh run list --branch "main" --workflow "CICD.yaml" --status "success" --json "databaseId,displayTitle" | ConvertFrom-Json
$latestPipelineRun = $latestMainRuns | Sort-Object -Property databaseId | Select-Object -Last 1
Write-Host "Downloading artifacts based on pipeline run '$($latestPipelineRun.displayTitle)'..." -ForegroundColor Magenta
gh run download $($latestPipelineRun.databaseId) --dir "$deploymentPath" --pattern "BC.BE-Fashion-main-Apps-*.*.*.*"
gh run download $($latestPipelineRun.databaseId) --dir "$deploymentPath" --pattern "BC.BE-Fashion-main-Dependencies-*.*.*.*"
Pop-Location

# Copy each *.app file to the root level (flatten folder)
$appFiles = Get-ChildItem -Path $deploymentPath -Filter "*.app" -Recurse
foreach ($file in $appFiles) {
    $destinationPath = Join-Path -Path $deploymentPath -ChildPath $file.Name
    Copy-Item -Path $file.FullName -Destination $destinationPath -Force
}

# Sort apps by dependency
if (-not (Get-ChildItem -Path "$deploymentPath" -Filter "*.app")) {
    throw "No .app files found in $deploymentPath"
}
Write-Host "Sorting app dependencies..." -ForegroundColor Magenta
$sortedApps = Sort-AppFilesByDependencies -appFiles @((Get-ChildItem -Path "$deploymentPath" -Filter "*.app").FullName)

$invertedApps = $sortedApps.Clone()
[array]::Reverse($invertedApps)

Write-Host "Unpublishing apps..." -ForegroundColor Magenta
$allInstalledApps = Get-BcContainerAppInfo -containerName "$ContainerName"
$installedAppNames = $allInstalledApps | ForEach-Object { $_.Name }
foreach ($app in $invertedApps) {
    $appInfo = Get-BcContainerAppInfo -containerName "$ContainerName" -appFilePath $app
    if ($installedAppNames -contains $($appInfo.Name)) {
        Write-Host "Unpublish and uninstall '$app'"
        UnPublish-BcContainerApp -containerName "$ContainerName" -appName "$($appInfo.Name)" -uninstall -force
    }
}

Write-Host "Publishing apps..." -ForegroundColor Magenta
foreach ($app in $sortedApps) {
    $appInfo = Get-BcContainerAppInfo -containerName "$ContainerName" -appFilePath $app
    if ($($appInfo.Name) -notmatch "Tests") {
        Write-Host "Publish and install '$app'"
        Publish-BcContainerApp -containerName "$ContainerName" -appFile "$($app)" -skipVerification -sync -scope Tenant -upgrade -install
    }
}

Write-Host "Do you want to open the sources directory in Windows Explorer? (y/n)" -ForegroundColor Magenta
$response = Read-Host

if ($response -eq "y") {
    explorer.exe $reposDirectory
}

Write-Host "Do you want to open the Visual Studio Code workspace files in the directory? (y/n)" -ForegroundColor Magenta
$response = Read-Host

if ($response -eq "y") {
    Get-ChildItem -Path $reposDirectory -Recurse -Filter "*.code-workspace" | ForEach-Object {
        code $_.FullName
    }
}

Write-Host "Happy Coding :)" -ForegroundColor Green