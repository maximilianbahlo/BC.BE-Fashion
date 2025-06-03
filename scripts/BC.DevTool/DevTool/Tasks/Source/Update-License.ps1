<#
.SYNOPSIS
    Updates the license file in a specified Business Central Docker container.

.DESCRIPTION
    The Update-License function retrieves a new Business Central license file for a given version, saves it to a specified path, and imports it into the specified Docker container.
    It prompts for missing parameters, deletes any existing license files in the target directory, downloads the new license, and applies it to the container, restarting the container if necessary.

.PARAMETER containerName
    The name of the Business Central Docker container to update. If not provided, the user will be prompted.

.PARAMETER licenseSaveToPath
    The directory path where the license file will be saved. If not provided, defaults to the script directory.

.PARAMETER version
    The version of the Business Central license to retrieve.

.EXAMPLE
    Update-License -containerName "bcdev" -licenseSaveToPath "C:\Licenses" -version "26.0"

    Downloads the license for version 26.0, saves it to C:\Licenses, and imports it into the "bcdev" container.

.EXAMPLE
    Update-License

    Prompts the user for the container name, saves the license to the script directory, and uses the default version.

.NOTES
    - Requires the BCContainerHelper module.
    - Existing license files in the target directory will be deleted before downloading a new one.
    - The container will be restarted after the license is imported.
#>
function Update-License {
    param(
        [Parameter(Mandatory = $true)]
        [string] $containerName,
        [Parameter(Mandatory = $true)]
        [string] $licenseSaveToPath,
        [Parameter(Mandatory = $true)]
        [string] $version
    )
    Import-Module BCContainerHelper -DisableNameChecking
    . "$PSScriptRoot\..\..\Helpers\Source\XX-TelemetryHelpers.ps1"

    if (-not $containerName) {
        $containerName = Read-Host "Enter your container name"
    }

    # Del old license file
    if ($null -ne $licenseSaveToPath) {
        Remove-Item -Path "$licenseSaveToPath\*" -Force
    }
    if (-not $licenseSaveToPath) {
        $licenseSaveToPath = $PSScriptRoot
    }

    Get-License `
        -licenseSaveToPath $licenseSaveToPath `
        -version $version

    # Get full filename
    $licenseFile = Get-ChildItem -Path $licenseSaveToPath -Filter "*.bclicense" | Select-Object -First 1

    Import-BcContainerLicense `
        -containerName $containerName `
        -licenseFile $licenseFile.FullName `
        -restart 


    Send-Trace `
        -functionName $MyInvocation.MyCommand.Name `
        -status "Task"
}
