<#
    .SYNOPSIS
        This script delivers NuGet package to Azure Artifacts feed.
    .PARAMETER parameters
        https://github.com/microsoft/AL-Go/blob/main/Scenarios/settings.md#custom-delivery
#>

param (
    [Parameter(Mandatory = $true)]
    [Hashtable]$parameters
)

# read secrets
$secrets = $env:Secrets | ConvertFrom-Json
$azureDevopsArtifactsCredential = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String($secrets.AzureDevopsNugetContext )) | ConvertFrom-Json

# define archive directory path
$archiveDir = "D:\archive"
if (Test-Path -Path $archiveDir -PathType Container) {
    Remove-Item -Path $archiveDir -Recurse -Force
}
New-Item -Type Directory $archiveDir

# read secrets
$secrets = $env:Secrets | ConvertFrom-Json
$azureDevopsArtifactsCredential = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String($secrets.AzureDevopsNugetContext )) | ConvertFrom-Json

New-BcNuGetPackage `
    -appfile "$($parameters.appsFolder).zip" ` # we need to add the file type 
    -packageId "AL-GO-{id}" `
    -dependencyIdTemplate "AL-GO-{id}" `
    -destinationFolder $archiveDir

# Push the NuGet package to the NuGet feed
$package = Get-ChildItem "$archiveDir\*.nupkg" 
Push-BcNuGetPackage -nuGetServerUrl $azureDevopsArtifactsCredential.serverUrl -nuGetToken $azureDevopsArtifactsCredential.token -bcNuGetPackage "$package"
