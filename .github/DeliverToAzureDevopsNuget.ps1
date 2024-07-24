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
# define package name
$githubPackageName = "AL-Go-9ca43dd6-c7c1-4045-b85f-a09da1c2ca4a"

# wait
Start-Sleep -Seconds 180

# read secrets
$secrets = $env:Secrets | ConvertFrom-Json
$azureDevopsArtifactsCredential = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String($secrets.AzureDevopsNugetContext )) | ConvertFrom-Json

# define archive directory path
$archiveDir = "D:\archive"
if (Test-Path -Path $archiveDir -PathType Container) {
    Remove-Item -Path $archiveDir -Recurse -Force
}
New-Item -Type Directory $archiveDir

# get latest package version
$versionRegex = "\b(\d+\.\d+\.\d+)(?:\.\d+)?\b"
if ($parameters.appsFolder -match $versionRegex) {
    $version = $matches[1]
}

# download nuget package with latest version 
$packageUrl = "https://nuget.pkg.github.com/BE-terna-OneBC/download/$($githubPackageName)/$($version)/$($githubPackageName).$($version).nupkg"
$headers = @{
    Authorization = "Bearer $($azureDevopsArtifactsCredential.githubToken)"
}

Write-Host "Download in progress" -NoNewline
$limit = (Get-Date).AddSeconds(60)
do {
    Invoke-RestMethod -Uri $packageUrl -Headers $headers -OutFile "$($archiveDir)\package.nupkg"
    $downloaded = Test-Path "$archiveDir\package.nupkg"
    if ($downloaded) {
        Write-Host "Download succeeded."
        break
    }
    Start-Sleep -Seconds 10
} while(((Get-Date) -le $limit) -and (!$downloaded))

# Push the NuGet package to the NuGet feed
$package = Get-ChildItem "$archiveDir\*.nupkg" 
Push-BcNuGetPackage -nuGetServerUrl $azureDevopsArtifactsCredential.serverUrl -nuGetToken $azureDevopsArtifactsCredential.token -bcNuGetPackage "$package"
