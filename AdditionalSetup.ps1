<#
    .SYNOPSIS
        This script performs additionel steps that are required to build the BE-Fashion app. Please install the azure devops extension first: "az extension add --name azure-devops".
    .PARAMETER SourcePath
        Specifies the source path of the DevToolkit-App.
    .EXAMPLE
        .\AdditionalSetup.ps1
#>

param (
    [string] $DependencyJSON = "BC.BE-Fashion\Source\dependency.json"
)

#Requires -RunAsAdministrator

Write-Host "# ===================================================================================== #"
Write-Host "# AdditionalSetup.ps1"
Write-Host "# ===================================================================================== #"
Write-Host ""

$SourcePath = Join-Path -Path "$PSScriptRoot" -ChildPath "..\"

$containerConfig = (Get-Content -Path (Join-Path -Path "$PSScriptRoot" -ChildPath "..\..\..\..\data\dynamics\PSScript\config.json") -Encoding UTF8) | ConvertFrom-Json

Write-Host "Checking running docker container..." -ForegroundColor Magenta
$container = $false
docker ps --format '{{.Names}}' --filter 'name=dynamics_' | ForEach-Object {
    if ($_ -eq $($containerConfig.docker.dynamicsContainerName)) {
        $container = $true
    }
}

if (-not($container)) {
    throw "Dynamics container '$($containerConfig.docker.dynamicsContainerName)' not running."
}

Write-Host "Removing old files..." -ForegroundColor Magenta

# remove old .app files
Get-ChildItem -Path (Join-Path -Path "$PSScriptRoot" -ChildPath "..\..\..\..\data\dynamics\Source\*.app") | ForEach-Object {
    Remove-Item -Path "$($_.FullName)"
}

# remove old .json files
Get-ChildItem -Path (Join-Path -Path "$PSScriptRoot" -ChildPath "..\..\..\..\data\dynamics\Source\*.json") | ForEach-Object {
    Remove-Item -Path "$($_.FullName)"
}

Write-Host "Checking Azure login..." -ForegroundColor Magenta
$null = az account list-locations 2>&1
if ($LASTEXITCODE -gt 0) {
    az login --allow-no-subscriptions
}

Write-Host "Checking Azure CLI installation..." -ForegroundColor Magenta
# Install azure extension. This is only needed if az version is < 2.12.0, otherwise "dynamic install" will be used.
# https://docs.microsoft.com/de-de/cli/azure/azure-cli-extensions-overview#install-extensions-automatically
az extension add --name azure-devops

# Check for azure cli upgrade
az upgrade

Write-Host "Get latest BE-Fashion stack..." -ForegroundColor Magenta
az artifacts universal download --organization "https://dev.azure.com/BE-terna-Development/" --project="BC.BE-Fashion" --scope project --feed "BC.BE-Fashion" --name "bc.be-fashion-main" --version "23.0.*" --path $SourcePath

# Publish the current stack
Write-Host "Publish and install current BE-Fashion apps on the database? This will update all apps as defined in $DependencyJSON (y/n):" -ForegroundColor Magenta
$confirmation = Read-Host
if ($confirmation -eq 'y') {
    . (Join-Path -Path "$PSScriptRoot" -ChildPath "..\..\..\..\links\Publish-AllApps.ps1") -DependencyJSON $DependencyJSON
}