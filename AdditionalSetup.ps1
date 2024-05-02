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
if (Test-Path -Path $reposDirectory) {
    Remove-Item -Path $reposDirectory -Recurse -Force
}
$null = New-Item -Path "$reposDirectory" -ItemType Directory

# can be removed after move to GitHub
Write-Host "Clone repos from Azure DevOps" -ForegroundColor Magenta
Push-Location -Path $reposDirectory
git clone "https://BE-terna-Development@dev.azure.com/BE-terna-Development/BC.BE-Fashion/_git/BC.BE-Fashion"
git clone "https://BE-terna-Development@dev.azure.com/BE-terna-Development/BC.BE-Fashion-Migration/_git/BC.BE-Fashion-Migration"

Write-Host "Clone repos from GitHub" -ForegroundColor Magenta
gh repo clone "BE-terna-OneBC/BC.MDM-Cloud"
gh repo clone "BE-terna-OneBC/BC.BE-AppSource-Licensing"
gh repo clone "BE-terna-OneBC/BC.Controladdins"
gh repo clone "BE-terna-OneBC/BC.BE-PrintConnect"
gh repo clone "BE-terna-OneBC/BC.Shipping-Labels"
gh repo clone "BE-terna-OneBC/BC.BE-Code"
Pop-Location

# can be removed after move to GitHub
Write-Host "Download the BE-terna Fashion app and dependencies from Azure DevOps" -ForegroundColor Magenta
az artifacts universal download --organization "https://dev.azure.com/BE-terna-Development/" --project="BC.BE-Fashion" --scope project --feed "BC.BE-Fashion" --name "bc.be-fashion-main" --version "24.0.*" --path "$deploymentPath"

# Download the BE-terna Fashion app (if it is not already compiled locally on your system)
# gh run download --dir "$deploymentPath" --pattern "BC.BE-Fashion-Test-main-Apps-24.0.*.*"

# Download all dependencies
# gh run download --dir "$deploymentPath" --pattern "BC.BE-Fashion-Test-main-Dependencies-24.0.*.*"

# Sort apps by dependency
Write-Host "Sorting app dependencies" -ForegroundColor Magenta
$sortedApps = Sort-AppFilesByDependencies -appFiles @((Get-ChildItem -Path "$deploymentPath" -Filter "*.app").FullName)

$invertedApps = $sortedApps.Clone()
[array]::Reverse($invertedApps)

Write-Host "Unpublishing apps" -ForegroundColor Magenta
$allInstalledApps = Get-BcContainerAppInfo -containerName "$ContainerName"
$installedAppNames = $allInstalledApps | ForEach-Object { $_.Name }
foreach ($app in $invertedApps) {
    $appInfo = Get-BcContainerAppInfo -containerName "$ContainerName" -appFilePath $app
    if ($installedAppNames -contains $($appInfo.Name)) {
        # Unpublish, and uninstall app file
        Write-Host "Unpublish and uninstall '$app'"
        UnPublish-BcContainerApp -containerName "$ContainerName" -appName "$($appInfo.Name)" -uninstall -force
    }
}

Write-Host "Publishing apps" -ForegroundColor Magenta
foreach ($app in $sortedApps) {
    # Publish, sync, and install app file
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