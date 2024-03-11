<#
    .SYNOPSIS
        This script performs additionel steps that are required to build the BE-Fashion app. Please install the azure devops extension first: "az extension add --name azure-devops".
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

# modify pathing to data/dynamics/Source/ if necessary
$sourcePath = Join-Path -Path "$PSScriptRoot" -ChildPath "..\"

$containerConfig = (Get-Content -Path (Join-Path -Path "$sourcePath" -ChildPath "..\PSScript\config.json") -Encoding UTF8) | ConvertFrom-Json

$projectPath = Join-Path -Path "$($containerConfig.project.baseFolder)" -ChildPath "$($containerConfig.project.name)"

Write-Host "Checking running docker container..." -ForegroundColor Magenta
$container = $false
docker ps --format '{{.Names}}' --filter 'name=dynamics_' | ForEach-Object {
    if ($_ -eq $($containerConfig.docker.dynamicsContainerName)) {
        [Diagnostics.CodeAnalysis.SuppressMessageAttribute('PSUserDeclaredVarsMoreThanAssignments', '', Scope = 'Function')]
        $container = $true
    }
}

if (-not($container)) {
    throw "Dynamics container '$($containerConfig.docker.dynamicsContainerName)' not running."
}

Write-Host "Removing old files..." -ForegroundColor Magenta

# remove old .app files
Get-ChildItem -Path (Join-Path -Path "$sourcePath" -ChildPath "\*.app") | ForEach-Object {
    Remove-Item -Path "$($_.FullName)"
}

# remove old .json files
Get-ChildItem -Path (Join-Path -Path "$sourcePath" -ChildPath "\*.json") | ForEach-Object {
    Remove-Item -Path "$($_.FullName)"
}

Write-Host "Checking Azure login..." -ForegroundColor Magenta
az login --allow-no-subscriptions

Write-Host "Checking Azure CLI installation..." -ForegroundColor Magenta
# Install azure extension. This is only needed if az version is < 2.12.0, otherwise "dynamic install" will be used.
# https://docs.microsoft.com/de-de/cli/azure/azure-cli-extensions-overview#install-extensions-automatically
az extension add --name azure-devops

# Check for azure cli upgrade
az upgrade

Write-Host "Get latest BE-Fashion apps..." -ForegroundColor Magenta
az artifacts universal download --organization "https://dev.azure.com/BE-terna-Development/" --project="BC.BE-Fashion" --scope project --feed "BC.BE-Fashion" --name "bc.be-fashion-main" --version "23.5.*" --path "$sourcePath"

# modify array with additional apps if necessary 
$apps = @(
    "BE-terna_BE-terna Fashion Tests_*.app",
    "BE-terna_BE-terna Fashion_*.app",
    "BE-terna_BE-License-Management_*.app",
    "BE-terna_BE-terna Controladdins_*.app",
    "BE-terna_BE-terna Shipping Labels Tests_*.app",
    "BE-terna_BE-terna Shipping Labels_*.app",
    "BE-terna_BE-terna Barcode Service Tests_*.app",
    "BE-terna_BE-terna Barcode Service_*.app"
)
          
# Keep only latest app versions
$source = Join-Path -Path "$sourcePath" -ChildPath "*"
foreach ($app in $apps) {
    $parts = Get-ChildItem -Path "$source" -Include "$app" | Select-Object -First 1 | ForEach-Object { $_.BaseName -Split "_" }
    if ($parts) {
        $latestVersion = Get-ChildItem -Path "$source" -Include "$app" | ForEach-Object { new-object System.Version (($_).BaseName -Split "_")[2] } | Sort-Object -Descending | Select-Object -First 1
        $filename = $parts[0] + "_" + $parts[1] + "_" + $latestVersion + ".app"
        $appsToDelete = Get-ChildItem -Path $source -File | Where-Object { $_.Name -like "$($app)" -and $_.Name -ne $filename }
        foreach ($appToDelete in $appsToDelete) {
            Remove-Item $appToDelete.FullName -Force
        }
    }
}

# Publish the current stack
Write-Host "Publish and install current BE-Fashion apps on the database? (y/n):" -ForegroundColor Magenta
$confirmation = Read-Host
if ($confirmation -eq 'y') {
    . (Join-Path -Path "$projectPath" -ChildPath "\links\Publish-AllApps.ps1") -DependencyJSON $DependencyJSON
}