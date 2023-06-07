<#
    .SYNOPSIS
        This script performs additionel steps that are required to build the BE-Fashion app. Please install the azure devops extension first: "az extension add --name azure-devops".
    .PARAMETER SourcePath
        Specifies the source path of the DevToolkit-App.
    .EXAMPLE
        .\AdditionalSetup.ps1
#>

Param (
    [string] $DependencyJSON = "BC.BE-Fashion\Source\dependency.json"
)

#Requires -RunAsAdministrator

$SourcePath = Join-Path -Path "$PSScriptRoot" -ChildPath "..\"

# https://dev.azure.com/BE-terna-Development/BC.BE%20AppSource%20Licensing
$ExistingApp = Get-Item -Path (Join-Path -Path "$PSScriptRoot" -ChildPath "..\..\..\..\data\dynamics\Source\BE-terna_BE-License-Management_*.app")
if ($ExistingApp) {
    Remove-Item -Path "$($ExistingApp.FullName)"
}

# https://dev.azure.com/BE-terna-Development/BC.Controladdins
$ExistingApp = Get-Item -Path (Join-Path -Path "$PSScriptRoot" -ChildPath "..\..\..\..\data\dynamics\Source\BE-terna_BE-terna Controladdins_*.app")
if ($ExistingApp) {
    Remove-Item -Path "$($ExistingApp.FullName)"
}

# https://dev.azure.com/BE-terna-Development/BC.BE-Code/
$ExistingApp = Get-Item -Path (Join-Path -Path "$PSScriptRoot" -ChildPath "..\..\..\..\data\dynamics\Source\BE-terna_BE-Code_*.app")
if ($ExistingApp) {
    Remove-Item -Path "$($ExistingApp.FullName)"
}

# https://dev.azure.com/BE-terna-Development/BC.Shipping-Labels/
$ExistingApp = Get-Item -Path (Join-Path -Path "$PSScriptRoot" -ChildPath "..\..\..\..\data\dynamics\Source\BE-terna_Shipping Labels_*.app")
if ($ExistingApp) {
    Remove-Item -Path "$($ExistingApp.FullName)"
}

# login to azure
Write-Host "login to azure..." -ForegroundColor Magenta
az login --allow-no-subscriptions

# Install azure extension. This is only needed if az version is < 2.12.0, otherwise "dynamic install" will be used.
# https://docs.microsoft.com/de-de/cli/azure/azure-cli-extensions-overview#install-extensions-automatically
az extension add --name azure-devops

# Check for azure cli upgrade
az upgrade

Write-Host "Get latest BE-Fashion stack..." -ForegroundColor Magenta
az artifacts universal download --organization "https://dev.azure.com/BE-terna-Development/" --project="BC.BE-Fashion" --scope project --feed "BC.BE-Fashion" --name "bc.be-fashion-main" --version "22.1.*" --path $SourcePath

# Publish the current stack
Write-Host "Publish and install current BE-Fashion apps on the database? This will update all apps as defined in $DependencyJSON (y/n):" -ForegroundColor Magenta
$confirmation = Read-Host
if ($confirmation -eq 'y') {
    . (Join-Path -Path "$PSScriptRoot" -ChildPath "..\..\..\..\links\Publish-AllApps.ps1") -DependencyJSON $DependencyJSON
}