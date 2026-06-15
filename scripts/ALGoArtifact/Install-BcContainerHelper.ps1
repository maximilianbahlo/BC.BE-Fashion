<#
.SYNOPSIS
    Installs BcContainerHelper for AL-Go artifact updates.
#>
[CmdletBinding()]
param(
    [Parameter()]
    [string]$Repository = 'PSGallery'
)

$ErrorActionPreference = 'Stop'

Set-PSRepository -Name $Repository -InstallationPolicy Trusted
Install-Module BcContainerHelper -Scope CurrentUser -Force -AllowClobber