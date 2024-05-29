<#
.SYNOPSIS
    Create a fashion development container using bccontainerhelper.
.LINK
    https://dev.azure.com/BE-terna-Development/BC.BE-Fashion/_wiki/wikis/BC.BE-Fashion.wiki/7264/Container
.PARAMETER LicenseFile
    Full path to the license file.
.PARAMETER ContainerName
    Name of the container, e.g. FN-24-0. Should not exceed 15 characters.
.PARAMETER CronusDB
    Use a cronus database instead of a fashion database. This is needed for unit test development.
.EXAMPLE
    .\New-Container.ps1 -LicenseFile "D:\licences\Developer LPZ_4803568_BC24 20240405.bclicense"
    .\New-Container.ps1 -LicenseFile "C:\Users\keck\Downloads\Developer LPZ_4803568_BC24 20240405.bclicense" -CronusDB
    .\New-Container.ps1 -ContainerName "FN-24-0" -LicenseFile "D:\licences\Developer LPZ_4803568_BC24 20240405.bclicense"
.AUTHOR
    Fashion Product Development Team
#>

param (
    [Parameter(Mandatory = $true)]
    [string]$LicenseFile,
    [string]$ContainerName = "FN-$(Get-Date -Format 'yy-MM-dd-HH-mm')",
    [switch]$CronusDB,
    [string]$HostHelperFolder = "D:\Docker\bcartifacts.cache\",
    [string]$ContainerHelperFolder = "C:\ProgramData\BcContainerHelper",
    [string]$BcartifactsCacheFolder = "D:\Docker\bcartifacts.cache\"
)

$ErrorActionPreference = 'Stop'

if (-not (Test-Path -Path $LicenseFile)) {
    throw "License file '$LicenseFile' does not exist."
}

# Check requirements
. (Join-Path -Path "$PSScriptRoot" -ChildPath "Scripts\Check-Requirements.ps1")

# Modify BcContainerHelper directories to D:\ drive
. (Join-Path -Path "$PSScriptRoot" -ChildPath "Scripts\Modify-BcContainerHelperPath.ps1") -HostHelperFolder $HostHelperFolder -ContainerHelperFolder $ContainerHelperFolder -BcartifactsCacheFolder $BcartifactsCacheFolder

Import-Module BcContainerHelper -DisableNameChecking -Force

Write-Host "Create container $($ProjectName)" -ForegroundColor Magenta
$credential = New-Object System.Management.Automation.PSCredential ("admin", $(ConvertTo-SecureString "Nlsystem!1" -AsPlainText -Force))
$newBcContainerParams = @{
    containerName            = $ContainerName
    artifactUrl              = (Get-BcArtifactUrl -type "sandbox" -country "de" -version "24.1")
    licenseFile              = $LicenseFile
    auth                     = "UserPassword"
    credential               = $credential
    accept_eula              = $true
    accept_insiderEula       = $true
    accept_outdated          = $true
    shortcuts                = "Desktop"
    updateHosts              = $true
    useBestContainerOS       = $true
    useSSL                   = $false
    installCertificateOnHost = $false
    multitenant              = $false
    isolation                = if ($useSsl) { "hyperv" } else { "process" }
    myscripts                = @()
}
if ($CronusDB -eq $true) {
    $newBcContainerParams["includeTestToolkit"] = $true
    $newBcContainerParams["includeTestLibrariesOnly"] = $true
} else {
    $additionalParameters = "--env bakfile=`"https://bepowershellfilestorage0.blob.core.windows.net/devtoolkit-data-customer-be-terna/befashion/bc24-1-de-20240527_1458.bak?sp=r&st=2024-05-29T12:06:39Z&se=2025-05-29T20:06:39Z&spr=https&sv=2022-11-02&sr=b&sig=14ceR3YGsVVFL%2ByKO0osfzmgzNp9t3cT6L5P5F7h%2F94%3D`""
    $newBcContainerParams["additionalParameters"] = $additionalParameters
}
New-BcContainer @newBcContainerParams

# Clone repos and deploy apps
. (Join-Path -Path "$PSScriptRoot" -ChildPath "AdditionalSetup.ps1") -ContainerName $ContainerName

$myPath = Join-Path -Path "$($bcContainerHelperConfig.hostHelperFolder)" -ChildPath "Extensions\$ContainerName\my\"
$libraryPath = Join-Path -Path "$myPath" -ChildPath "lib"
if (Test-Path -Path "$libraryPath") {
    Remove-Item -Path "$libraryPath" -Recurse -Force
}
$null = New-Item -Path "$libraryPath" -ItemType Directory
Copy-Item -Path "$(Join-Path -Path "$PSScriptRoot" -ChildPath "Scripts\ps-xliff-sync")" -Destination "$libraryPath" -Recurse
Copy-Item -Path "$(Join-Path -Path "$PSScriptRoot" -ChildPath "Scripts\Sync-Translation.ps1")" -Destination "$myPath"