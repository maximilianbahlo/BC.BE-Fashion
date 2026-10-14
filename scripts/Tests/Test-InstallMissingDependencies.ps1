[CmdletBinding()]
param()

$ErrorActionPreference = 'Stop'
$repositoryRoot = Split-Path (Split-Path $PSScriptRoot -Parent) -Parent
$helper = Get-Module -ListAvailable BcContainerHelper | Sort-Object Version -Descending | Select-Object -First 1
if (-not $helper) {
    throw 'Install BcContainerHelper before running this check.'
}

$testRoot = Join-Path ([System.IO.Path]::GetTempPath()) ("DependencySelection-" + [guid]::NewGuid())
$originalSecrets = $env:Secrets
$originalFixture = Get-Variable -Name DependencySelectionFixture -Scope Global -ErrorAction SilentlyContinue
$originalFixtureValue = $originalFixture.Value
$originalConfig = Get-Variable -Name bcContainerHelperConfig -Scope Global -ErrorAction SilentlyContinue
$originalConfigValue = $originalConfig.Value
$module = $null
try {
    New-Item -Path $testRoot -ItemType Directory | Out-Null
    $credential = @{ serverUrl = 'https://example.invalid/index.json'; token = 'test-token' } | ConvertTo-Json
    $env:Secrets = @{
        gitHubPackagesContext = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($credential))
    } | ConvertTo-Json
    $global:bcContainerHelperConfig = @{ TrustedNuGetFeeds = @(); MSSymbolsNuGetFeedUrl = '' }

    $module = New-Module -ArgumentList $helper.ModuleBase, $testRoot -ScriptBlock {
        param($helperRoot, $testRoot)

        . (Join-Path $helperRoot 'NuGet\NuGetFeedClass.ps1')
        . (Join-Path $helperRoot 'NuGet\Download-BcNuGetPackageToFolder.ps1')
        $global:DependencySelectionFixture = @{
            testRoot = $testRoot
            shippingId = '8b77d0e0-3090-4f5b-82e6-38f958f9074e'
            coreId = 'afb613c7-222e-44ca-a9a3-964dcfafa796'
        }
        $fixture = $global:DependencySelectionFixture
        $fixture.packages = @(
            @{ id = "BE-terna.ShippingLabels.$($fixture.shippingId)"; name = 'Shipping Labels'; authors = 'BE-terna'; version = '28.0.696.0'; dependencies = @(@{ id = $fixture.coreId; version = '[28.0.0.0,)' }) }
            @{ id = "BE-terna.Core.$($fixture.coreId)"; name = 'Core'; authors = 'BE-terna'; version = '29.0.0.115'; dependencies = @(@{ id = 'Microsoft.Platform'; version = '[29.0.0.0,)' }) }
            @{ id = "BE-terna.Core.$($fixture.coreId)"; name = 'Core'; authors = 'BE-terna'; version = '28.0.106.0'; dependencies = @(@{ id = 'Microsoft.Platform'; version = '[28.0.0.0,)' }) }
            @{ id = "BE-terna.Core.$($fixture.coreId)"; name = 'Core'; authors = 'BE-terna'; version = '27.0.85.0'; dependencies = @(@{ id = 'Microsoft.Platform'; version = '[27.0.0.0,)' }) }
        )
        $fixture.installedApps = @(
            [pscustomobject]@{ id = '8874ed3a-0643-4247-9ced-7a7002f7135d'; Name = 'System'; Publisher = 'Microsoft'; Version = '28.4.0.0' }
            [pscustomobject]@{ id = 'c1335042-3002-4257-bf8a-75c898ccb1b8'; Name = 'Application'; Publisher = 'Microsoft'; Version = '28.4.0.0' }
        )
        $fixture.feed = [pscustomobject]@{ Url = 'https://example.invalid/index.json' }
        $fixture.feed | Add-Member ScriptMethod DownloadPackageSpec {
            param($packageId, $packageVersion)
            $global:DependencySelectionFixture.packages | Where-Object { $_.id -eq $packageId -and $_.version -eq $packageVersion } | Select-Object -First 1
        }
        $fixture.feed | Add-Member ScriptMethod DownloadPackage {
            param($packageId, $packageVersion)
            $package = $this.DownloadPackageSpec($packageId, $packageVersion)
            $folder = Join-Path $global:DependencySelectionFixture.testRoot ([guid]::NewGuid().ToString())
            New-Item -Path $folder -ItemType Directory | Out-Null
            $manifest = @{ Publisher = $package.authors; Name = $package.name; Version = $package.version; Country = 'w1'; SymbolsOnly = $package.id -like '*.symbols.*' }
            $manifest | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $folder 'fixture.app')
            if ($package.name -eq 'Core') {
                $countryFolder = Join-Path $folder 'de'
                New-Item -Path $countryFolder -ItemType Directory | Out-Null
                $manifest.Country = 'de'
                $manifest | ConvertTo-Json | Set-Content -LiteralPath (Join-Path $countryFolder 'fixture.app')
            }
            $folder
        }

        # Replace only feed access and binary manifest extraction, not dependency resolution.
        function Find-BcNuGetPackage {
            param($nuGetServerUrl, $nuGetToken, $packageName, $version, $select, $allowPrerelease)
            $fixture = $global:DependencySelectionFixture
            $candidates = @($fixture.packages | Where-Object {
                $_.id -like "*$packageName" -and [NuGetFeed]::IsVersionIncludedInRange($_.version, $version) -and
                (-not $_.feedUrl -or $global:bcContainerHelperConfig.TrustedNuGetFeeds.Url -contains $_.feedUrl)
            } | Sort-Object { [version]$_.version } -Descending)
            if ($select -eq 'Latest') {
                if ($candidates.Count) {
                    return $fixture.feed, $candidates[0].id, $candidates[0].version
                }
                return $null, $null, $null
            }
            if ($select -ne 'AllDescending') {
                throw "Unexpected selection mode: $select"
            }
            foreach ($candidate in $candidates) {
                [pscustomobject]@{ feed = $fixture.feed; packageId = $candidate.id; packageVersion = $candidate.version }
            }
        }

        function Get-AppJsonFromAppFile {
            param($appFile)
            Get-Content -LiteralPath $appFile -Raw | ConvertFrom-Json
        }

        function Publish-BcNuGetPackageToContainer {
            param($containerName, $tenant, [switch]$skipVerification, $nuGetServerUrl, $nuGetToken,
                $packageName, $version, $select = 'Latest', $CopyInstalledAppsToFolder)
            $fixture = $global:DependencySelectionFixture
            $fixture.publishParameters = @{} + $PSBoundParameters
            if ($fixture.failPublish) {
                throw 'Synthetic publish failure.'
            }
            $apps = @(Download-BcNuGetPackageToFolder -folder (Join-Path $fixture.testRoot 'container') `
                -nuGetServerUrl $nuGetServerUrl -nuGetToken $nuGetToken -packageName $packageName `
                -version $version -select $select -installedApps $fixture.installedApps `
                -installedPlatform '28.4.0.0' -installedCountry 'de' `
                -copyInstalledAppsToFolder $CopyInstalledAppsToFolder)
            if ($apps.Count -eq 0) {
                throw 'No apps to publish'
            }
            $apps
        }

        function Assert-Equal {
            param($actual, $expected, $message)
            if ($actual -ne $expected) {
                throw "$message Expected '$expected', got '$actual'."
            }
        }

        Export-ModuleMember -Function *
    }

    & $module {
        param($repositoryRoot)
        $fixture = $global:DependencySelectionFixture
        $projectsRoot = Join-Path $repositoryRoot 'build\projects'
        foreach ($project in @(Get-ChildItem -LiteralPath $projectsRoot -Directory | Select-Object -ExpandProperty Name)) {
            $scriptPath = Join-Path $projectsRoot "$project\.AL-Go\InstallMissingDependencies.ps1"
            $folder = Join-Path $fixture.testRoot "$project-symbols"
            $artifactFolder = Join-Path $fixture.testRoot "$project-artifacts"
            $parameters = @{
                missingDependencies = @("$($fixture.shippingId):BE-terna_Shipping Labels_28.0.0.0.app")
                appSymbolsFolder = $folder
                CopyInstalledAppsToFolder = $artifactFolder
                installedApps = $fixture.installedApps
                installedCountry = 'de'
            }
            & $scriptPath -parameters $parameters | Out-Null
            foreach ($destination in @($folder, $artifactFolder)) {
                $files = @(Get-ChildItem -LiteralPath $destination -Filter '*.app' | Select-Object -ExpandProperty Name)
                Assert-Equal ($files -contains 'BE-terna_Core_28.0.106.0.app') $true "$project must resolve transitive Core to BC 28."
                Assert-Equal ($files -contains 'BE-terna_Core_29.0.0.115.app') $false "$project must not copy BC 29 Core."
                Assert-Equal ($files -contains 'BE-terna_Shipping Labels_28.0.696.0.app') $true "$project must retain the parent package."
                Assert-Equal $files.Count 2 "$project must copy exactly the compatible dependency closure."
                $coreManifest = Get-AppJsonFromAppFile -appFile (Join-Path $destination 'BE-terna_Core_28.0.106.0.app')
                Assert-Equal $coreManifest.Country 'de' "$project must forward the country to transitive downloads."
            }

            $core29 = $fixture.packages | Where-Object { $_.version -eq '29.0.0.115' }
            $core29.dependencies = @(@{ id = 'Microsoft.Application'; version = '[29.0.0.0,)' })
            $parameters.appSymbolsFolder = Join-Path $fixture.testRoot "$project-application"
            $parameters.Remove('CopyInstalledAppsToFolder')
            & $scriptPath -parameters $parameters | Out-Null
            $files = @(Get-ChildItem -LiteralPath $parameters.appSymbolsFolder -Filter '*.app' | Select-Object -ExpandProperty Name)
            Assert-Equal ($files -contains 'BE-terna_Core_28.0.106.0.app') $true "$project must check the installed application version."
            Assert-Equal ($files -contains 'BE-terna_Core_29.0.0.115.app') $false "$project must reject a BC 29 application requirement."
            $core29.dependencies = @(@{ id = 'Microsoft.Platform'; version = '[29.0.0.0,)' })

            $parameters.missingDependencies = @("$($fixture.coreId):BE-terna_Core_28.0.107.0.app")
            $parameters.appSymbolsFolder = Join-Path $fixture.testRoot "$project-minimum"
            $parameters.Remove('CopyInstalledAppsToFolder')
            $minimumError = $null
            try {
                & $scriptPath -parameters $parameters | Out-Null
            }
            catch {
                $minimumError = $_.Exception.Message
            }
            Assert-Equal ($minimumError -like 'No compatible NuGet package found for dependency *') $true "$project must report an unsatisfied minimum version."
            Assert-Equal (Test-Path $parameters.appSymbolsFolder) $false "$project must not download Core below the required minimum."

            $parameters.missingDependencies = @("$($fixture.shippingId):BE-terna_Shipping Labels_28.0.0.0.app")
            $parameters.containerName = 'test-container'
            $parameters.tenant = 'test-tenant'
            $parameters.CopyInstalledAppsToFolder = Join-Path $fixture.testRoot "$project-container"
            & $scriptPath -parameters $parameters | Out-Null
            Assert-Equal $fixture.publishParameters.containerName 'test-container' "$project must preserve the container."
            Assert-Equal $fixture.publishParameters.tenant 'test-tenant' "$project must preserve the tenant."
            Assert-Equal $fixture.publishParameters.skipVerification.IsPresent $true "$project must preserve skipVerification."
            $files = @(Get-ChildItem -LiteralPath $parameters.CopyInstalledAppsToFolder -Filter '*.app' | Select-Object -ExpandProperty Name)
            Assert-Equal ($files -contains 'BE-terna_Core_28.0.106.0.app') $true "$project container path must select compatible Core."
            Assert-Equal ($files -contains 'BE-terna_Core_29.0.0.115.app') $false "$project container path must not select BC 29 Core."

            $symbolFeedUrl = 'https://example.invalid/_packaging/AppSourceSymbols/nuget/v3/index.json'
            $msSymbolFeedUrl = 'https://example.invalid/_packaging/MSSymbols/nuget/v3/index.json'
            $feeds = @(
                [pscustomobject]@{ Url = $symbolFeedUrl; Patterns = @('*') }
                [pscustomobject]@{ Url = $msSymbolFeedUrl; Patterns = @('*') }
                [pscustomobject]@{ Url = 'https://example.invalid/_packaging/MSApps/nuget/v3/index.json'; Patterns = @('*') }
            )
            $global:bcContainerHelperConfig = @{ TrustedNuGetFeeds = $feeds; MSSymbolsNuGetFeedUrl = $msSymbolFeedUrl }
            $fullPackages = $fixture.packages
            $licenseId = '46a88887-fa1f-45fc-9593-fc4effc00002'
            $core28 = $fullPackages | Where-Object { $_.version -eq '28.0.106.0' }
            $coreDependencies = $core28.dependencies
            $core28.dependencies = @($coreDependencies) + @(@{ id = $licenseId; version = '[27.0.0.0,)' })
            $installationPackages = @($fullPackages) + @(
                @{ id = "BE-terna.LicenseManagement.$licenseId"; name = 'License Management'; authors = 'BE-terna'; version = '27.0.250.0'; dependencies = @() }
            )
            $shippingPackage = $fullPackages | Where-Object { $_.name -eq 'Shipping Labels' }
            $shippingPackage.feedUrl = $feeds[2].Url
            $symbolPackages = @($installationPackages | Where-Object { $_.version -in @('28.0.696.0', '28.0.106.0', '27.0.250.0') } | ForEach-Object {
                $symbolPackage = @{} + $_
                $symbolPackage.id = $_.id -replace '\.([^.]+)$', '.symbols.$1'
                $symbolPackage.feedUrl = $symbolFeedUrl
                $symbolPackage
            })
            $fixture.packages = @($symbolPackages) + $installationPackages
            $parameters.CopyInstalledAppsToFolder = Join-Path $fixture.testRoot "$project-full-packages"
            & $scriptPath -parameters $parameters | Out-Null
            foreach ($name in @('BE-terna_Core_28.0.106.0.app', 'BE-terna_Shipping Labels_28.0.696.0.app', 'BE-terna_License Management_27.0.250.0.app')) {
                $manifest = Get-AppJsonFromAppFile (Join-Path $parameters.CopyInstalledAppsToFolder $name)
                Assert-Equal $manifest.SymbolsOnly $false "$project container must use full direct and transitive packages."
            }
            Assert-Equal ([object]::ReferenceEquals($global:bcContainerHelperConfig.TrustedNuGetFeeds, $feeds)) $true "$project must restore the trusted feeds after publishing."

            $parameters.Remove('containerName')
            $parameters.appSymbolsFolder = Join-Path $fixture.testRoot "$project-symbol-packages"
            $parameters.Remove('CopyInstalledAppsToFolder')
            & $scriptPath -parameters $parameters | Out-Null
            $manifest = Get-AppJsonFromAppFile (Join-Path $parameters.appSymbolsFolder 'BE-terna_Core_28.0.106.0.app')
            Assert-Equal $manifest.SymbolsOnly $true "$project compiler-folder path must still allow symbols."

            $parameters.containerName = 'test-container'
            $fixture.failPublish = $true
            $publishError = $null
            try {
                & $scriptPath -parameters $parameters | Out-Null
            }
            catch {
                $publishError = $_.Exception.Message
            }
            finally {
                $fixture.failPublish = $false
            }
            Assert-Equal $publishError 'Synthetic publish failure.' "$project must propagate publishing failures."
            Assert-Equal ([object]::ReferenceEquals($global:bcContainerHelperConfig.TrustedNuGetFeeds, $feeds)) $true "$project must restore feeds after a publishing failure."

            $licenseSymbols = @(
                @{ id = "BE-terna.LicenseManagement.symbols.$licenseId"; name = 'License Management'; authors = 'BE-terna'; version = '27.0.250.0'; dependencies = @(); feedUrl = $symbolFeedUrl }
                @{ id = "Microsoft.LicenseManagement.symbols.$licenseId"; name = 'License Management'; authors = 'Microsoft'; version = '27.0.250.0'; dependencies = @(); feedUrl = $msSymbolFeedUrl }
            )
            $fixture.packages = $licenseSymbols
            $parameters.missingDependencies = @("${licenseId}:BE-terna_License Management_27.0.0.0.app")
            $publishError = $null
            try {
                & $scriptPath -parameters $parameters | Out-Null
            }
            catch {
                $publishError = $_.Exception.Message
            }
            Assert-Equal $publishError 'No apps to publish' "$project must fail rather than install a symbol-only dependency."
            Assert-Equal ([object]::ReferenceEquals($global:bcContainerHelperConfig.TrustedNuGetFeeds, $feeds)) $true "$project must restore feeds after no installable package is found."
            $shippingPackage.Remove('feedUrl')
            $core28.dependencies = $coreDependencies
            $fixture.packages = $fullPackages
            Write-Host "PASS: $project compatibility, minimum, country, artifacts, full-package installation, compiler symbols, and feed restoration."
        }
    } $repositoryRoot
}
finally {
    $env:Secrets = $originalSecrets
    if ($originalConfig) {
        $global:bcContainerHelperConfig = $originalConfigValue
    }
    else {
        Remove-Variable -Name bcContainerHelperConfig -Scope Global -ErrorAction SilentlyContinue
    }
    if ($originalFixture) {
        $global:DependencySelectionFixture = $originalFixtureValue
    }
    else {
        Remove-Variable -Name DependencySelectionFixture -Scope Global -ErrorAction SilentlyContinue
    }
    if ($module) {
        Remove-Module $module
    }
    Remove-Item -LiteralPath $testRoot -Recurse -Force
}
