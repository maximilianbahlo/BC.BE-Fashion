<#
.SYNOPSIS
    Updates the password for a specified Windows user inside a Business Central Docker container.

.DESCRIPTION
    The Update-PasswordDockerUser function prompts the user for a new password and updates the password for the specified Windows user account inside the given Business Central Docker container.
    It uses the BCContainerHelper module to execute the password update inside the container.

.PARAMETER containerName
    The name of the Business Central Docker container where the user password will be updated.

.PARAMETER userName
    The name of the Windows user account inside the container whose password will be updated.

.EXAMPLE
    Update-PasswordDockerUser -containerName "bcdev" -userName "Administrator"

    Prompts for a new password and updates the password for the "Administrator" user inside the "bcdev" container.

.NOTES
    - Requires the BCContainerHelper module.
    - The user running this function must have permission to update user accounts inside the container.
#>
function Update-PasswordDockerUser {
    param(
        [Parameter(Mandatory = $true)]
        [string] $containerName,
        [Parameter(Mandatory = $true)]
        [string] $userName
    )
    Import-Module BCContainerHelper -DisableNameChecking
    . "$PSScriptRoot\..\..\Helpers\Source\XX-TelemetryHelpers.ps1"

    $pw = Read-Host -AsSecureString "Enter your Windows Password"

    Invoke-ScriptInBcContainer -containerName $containerName -ArgumentList $userName, $pw -scriptBlock { 
        param(
            $userName, $pw
        )
        Get-LocalUser | Where-Object { $_.Name -like $userName } | Set-LocalUser -Password $pw
    }


    Send-Trace `
        -functionName $MyInvocation.MyCommand.Name `
        -status "Task"
} 