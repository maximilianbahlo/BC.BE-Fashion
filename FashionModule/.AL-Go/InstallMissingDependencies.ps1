param (
    [Hashtable]$parameters
)

$secrets = $env:Secrets | ConvertFrom-Json
$githubPackagesCredential = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String($secrets.gitHubPackagesContext  )) | ConvertFrom-Json

$parameters.missingDependencies | ForEach-Object {
    Write-Host "Installing missing dependency: $($_)"
    $appid = $_.Split(':')[0]
    $appName = $_.Split(':')[1]
    $version = $appName.SubString($appName.LastIndexOf('_') + 1)
    $version = [System.Version]$version.SubString(0, $version.Length - 4)
    $nextMajorVersion = "$($version.Major+1).0.0.0"
    # $nextMinorVersion = "$($version.Major).$($version.Minor+1).0.0"

    $publishParams = @{
        "nuGetServerUrl" = $gitHubPackagesCredential.serverUrl
        "nuGetToken"     = $gitHubPackagesCredential.token
        "packageName"    = $appId
        "version"        = "[0.0.0.0,$nextMajorVersion)" # or $nextMinorVersion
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