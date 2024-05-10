<#
    .SYNOPSIS
        This script delivers source code to NuGet feed.
    .PARAMETER parameters
        https://github.com/microsoft/AL-Go/blob/main/Scenarios/settings.md#custom-delivery
#>

param (
    [Parameter(Mandatory = $true)]
    [Hashtable]$parameters
)

$secrets = $env:Secrets | ConvertFrom-Json
$githubPackagesCredential = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String($secrets.NugetSourceCodeContext )) | ConvertFrom-Json

# Clean previous archive
$archiveDir = "D:\archive"
if (Test-Path -Path $archiveDir -PathType Container) {
    Remove-Item -Path $archiveDir -Recurse -Force
}

# New archive directory
New-Item -Type Directory $archiveDir

$fileNameRegex = "([^\\]+)$"
if ($parameters.appsFolder -match $fileNameRegex) {
    $filename = $matches[1]
}
$zipFileName = "$filename-src.zip"

# Zip the source code
$zipFilePath = Join-Path -Path $archiveDir -ChildPath $zipFileName
Compress-Archive -Path $env:GITHUB_WORKSPACE -DestinationPath $zipFilePath
Write-Host "Source code zip created: $zipFilePath"

# Get app version
$versionRegex = "\b(\d+\.\d+\.\d+\.\d+)\b"
if ($parameters.appsFolder -match $versionRegex) {
    $version = $matches[1]
}

# Create NuGet package
$nugetSpecFile = "$env:GITHUB_WORKSPACE\package-src.nuspec"
nuget pack $nugetSpecFile -OutputDirectory $archiveDir -Version $version

# Push the NuGet package to the NuGet feed
$package = Get-ChildItem "$archiveDir\*.nupkg" 
Push-BcNuGetPackage -nuGetServerUrl $gitHubPackagesCredential.serverUrl -nuGetToken $gitHubPackagesCredential.token -bcNuGetPackage "$package"