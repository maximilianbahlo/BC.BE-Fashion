param(
    [string]$HostHelperFolder = "D:\Docker\bcartifacts.cache\",
    [string]$ContainerHelperFolder = "C:\ProgramData\BcContainerHelper",
    [string]$BcartifactsCacheFolder = "D:\Docker\bcartifacts.cache\"
)

Write-Host "Update BCContainerhelper settings" -ForegroundColor Magenta

# Import the BcContainerHelper PowerShell module
Import-Module BcContainerHelper -DisableNameChecking

# Change the BcContainerHelper host helper folder
# This directory contains all your project folders in a subfolder called "Extensions"
$bcContainerHelperConfig.hostHelperFolder = $HostHelperFolder

# This directory contains the BcContainerHelper folder
$bcContainerHelperConfig.containerHelperFolder = $ContainerHelperFolder

# This directory contains the BC artifacts cache files
$bcContainerHelperConfig.bcartifactsCacheFolder = $BcartifactsCacheFolder

# Save settings. See: https://freddysblog.com/2020/10/10/bccontainerhelper-configuration/
$bcContainerHelperConfig | ConvertTo-Json | Set-Content "C:\ProgramData\BcContainerHelper\BcContainerHelper.config.json"

# List the BcContainerHelper config variables
# $bcContainerHelperConfig