<#
    .SYNOPSIS
        This script performs additionel steps that are required to build the BE-Fashion app. Please install the azure devops extension first: "az extension add --name azure-devops".
    .PARAMETER SourcePath
        Specifies the source path of the DevToolkit-App.
    .EXAMPLE
        .\AdditionalSetup.ps1
#>

Param (
    [string] 
    $DependencyJSON = "BC.BE-Fashion\Source\dependency.json"
)

#Requires -RunAsAdministrator

$SourcePath = Join-Path $PSScriptRoot "..\..\"

# login to azure
Write-Host "login to azure..." -ForegroundColor Magenta
az login --allow-no-subscriptions

# Install azure extension. This is only needed if az version is < 2.12.0, otherwise "dynamic install" will be used.
# https://docs.microsoft.com/de-de/cli/azure/azure-cli-extensions-overview#install-extensions-automatically
az extension add --name azure-devops

# Get latest BE-terna Controladdins app
# https://dev.azure.com/BE-terna-Development/BC.Controladdins
Write-Host "Get latest BE-terna Controladdins..." -ForegroundColor Magenta
$ExistingApp = Get-Item -Path (Join-Path $PSScriptRoot "..\..\..\..\..\data\dynamics\Source\BE-terna_BE-terna Controladdins_*.app")
if($ExistingApp){
    Remove-Item -Path $ExistingApp.FullName
   }
az artifacts universal download --organization "https://dev.azure.com/BE-terna-Development/" --feed "BC.Controladdins" --name "bc.controladdin-main" --version "18.0.*" --path $SourcePath

# Get latest BE-Code app
# https://dev.azure.com/BE-terna-Development/BC.BE-Code/
Write-Host "Get latest BE-Code..." -ForegroundColor Magenta
$ExistingApp = Get-Item -Path (Join-Path $PSScriptRoot "..\..\..\..\..\data\dynamics\Source\BE-terna_BE-Code_*.app")
if($ExistingApp){
    Remove-Item -Path $ExistingApp.FullName
   }
az artifacts universal download --organization "https://dev.azure.com/BE-terna-Development/" --feed "BC.BE-Code" --name "bc.becode-release" --version "*" --path $SourcePath

# Copy dotnetpackages to BE-Fashion
Write-Host "Copy dotnetpackages to BE-Fashion..." -ForegroundColor Magenta
. (Join-Path $PSScriptRoot "..\..\..\..\..\links\GetMicrosoftDotNetPackages.ps1") -TargetDirectory "C:\Source\BC.BE-Fashion\Source\BE-Fashion.app.source"

# Publish the current stack
Write-Host "Publish and install current BE-Fashion apps on the database? This will update all apps as defined in $DependencyJSON (y/n):" -ForegroundColor Magenta
$confirmation = Read-Host
if ($confirmation -eq 'y') {
    . (Join-Path $PSScriptRoot "..\..\..\..\..\links\Publish-AllApps.ps1") -DependencyJSON $DependencyJSON
}