param (
    [Hashtable]$parameters
)

# Microsoft's System app identifies the installed Business Central platform version.
$systemPlatformAppId = '8874ed3a-0643-4247-9ced-7a7002f7135d'

$secrets = $env:Secrets | ConvertFrom-Json
$githubPackagesCredential = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String($secrets.gitHubPackagesContext  )) | ConvertFrom-Json

$parameters.missingDependencies | ForEach-Object {
    Write-Host "Installing missing dependency: $($_)"
    $appid = $_.Split(':')[0]
    $appName = $_.Split(':')[1]
    $version = $appName.SubString($appName.LastIndexOf('_') + 1)
    $version = [System.Version]$version.SubString(0, $version.Length - 4)
    $nextMajorVersion = "$($version.Major+1).0.0.0"

    $publishParams = @{
        "nuGetServerUrl" = $gitHubPackagesCredential.serverUrl
        "nuGetToken"     = $gitHubPackagesCredential.token
        "packageName"    = $appId
        "version"        = "[$version,$nextMajorVersion)"
        "select"         = "LatestMatching"
    }
    if ($parameters.ContainsKey('CopyInstalledAppsToFolder')) {
        $publishParams += @{
            "CopyInstalledAppsToFolder" = $parameters.CopyInstalledAppsToFolder
        }
    }
    if ($parameters.ContainsKey('containerName')) {
        $trustedNuGetFeeds = $bcContainerHelperConfig.TrustedNuGetFeeds
        try {
            # Symbol feeds are for compilation, not installation; this also covers recursive downloads.
            $bcContainerHelperConfig.TrustedNuGetFeeds = @($trustedNuGetFeeds | Where-Object {
                $_.Url -notmatch '/_packaging/(AppSourceSymbols|MSSymbols)/' -and
                $_.Url -ne $bcContainerHelperConfig.MSSymbolsNuGetFeedUrl
            })
            Publish-BcNuGetPackageToContainer -containerName $parameters.containerName -tenant $parameters.tenant -skipVerification @publishParams
        }
        finally {
            $bcContainerHelperConfig.TrustedNuGetFeeds = $trustedNuGetFeeds
        }
    }
    else {
        if ($parameters.ContainsKey('installedApps')) {
            $publishParams.installedApps = $parameters.installedApps
            $platformApp = $parameters.installedApps | Where-Object { $_.Id -eq $systemPlatformAppId } | Select-Object -First 1
            if ($platformApp) {
                $publishParams.installedPlatform = [System.Version]$platformApp.Version
            }
        }
        if ($parameters.ContainsKey('installedCountry')) {
            $publishParams.installedCountry = $parameters.installedCountry
        }
        $downloadedApps = @(Copy-BcNuGetPackageToFolder -appSymbolsFolder $parameters.appSymbolsFolder @publishParams)
        if ($downloadedApps.Count -eq 0) {
            throw "No compatible NuGet package found for dependency $appId in version range $($publishParams.version)."
        }
    }
}