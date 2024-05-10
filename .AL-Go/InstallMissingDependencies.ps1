param (
    [Hashtable]$parameters
)

$secrets = $env:Secrets | ConvertFrom-Json
$githubPackagesCredential = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String($secrets.gitHubPackagesContext  )) | ConvertFrom-Json

# Download latest DevToolkit package for NuGet dependency resolving
$publishParams = @{
    "nuGetServerUrl" = $gitHubPackagesCredential.serverUrl
    "nuGetToken"     = $gitHubPackagesCredential.token
    "packageName"    = "DevToolkit"
}
$feed, $packageId, $packageVersion = Find-BcNugetPackage @publishParams
$package = $feed.DownloadPackage($packageId, $packageVersion)
. (Join-Path -Path $package -ChildPath "Pipeline\FastBuild\Get-NuGetVersionString.ps1")

# Loop through dependencies
$parameters.missingDependencies | ForEach-Object {
    Write-Host "Installing missing dependency: $($_)"
    $appid = $_.Split(':')[0]
    $appName = $_.Split(':')[1]
    $version = $appName.SubString($appName.LastIndexOf('_') + 1)
    $version = [System.Version]$version.SubString(0, $version.Length - 4)

    $packageName = "AL-Go-$($appId)"
    $nugetVersionRange = Get-BEternaNugetVersionRange -packageName $packageName -dependencyVersion $version

    $publishParams = @{
        "nuGetServerUrl" = $gitHubPackagesCredential.serverUrl
        "nuGetToken"     = $gitHubPackagesCredential.token
        "packageName"    = "$($packageName)"
        "version"        = "$($nugetVersionRange)"
    }
    if ($parameters.ContainsKey('CopyInstalledAppsToFolder')) {
        $publishParams += @{
            "CopyInstalledAppsToFolder" = $parameters.CopyInstalledAppsToFolder
        }
    }
    if ($parameters.ContainsKey('containerName')) {
        Publish-BcNuGetPackageToContainer -containerName $parameters.containerName -tenant $parameters.tenant -skipVerification @publishParams
    }
    else {
        Copy-BcNuGetPackageToFolder -appSymbolsFolder $parameters.appSymbolsFolder @publishParams
    }
}