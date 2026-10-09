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
$module = $null
try {
    New-Item -Path $testRoot -ItemType Directory | Out-Null
    $credential = @{ serverUrl = 'https://example.invalid/index.json'; token = 'test-token' } | ConvertTo-Json
    $env:Secrets = @{
        gitHubPackagesContext = [Convert]::ToBase64String([Text.Encoding]::UTF8.GetBytes($credential))
    } | ConvertTo-Json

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
            $manifest = @{ Publisher = $package.authors; Name = $package.name; Version = $package.version; Country = 'w1' }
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
                $_.id -like "*$packageName" -and [NuGetFeed]::IsVersionIncludedInRange($_.version, $version)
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
            Download-BcNuGetPackageToFolder -folder (Join-Path $fixture.testRoot 'container') `
                -nuGetServerUrl $nuGetServerUrl -nuGetToken $nuGetToken -packageName $packageName `
                -version $version -select $select -installedApps $fixture.installedApps `
                -installedPlatform '28.4.0.0' -installedCountry 'de' `
                -copyInstalledAppsToFolder $CopyInstalledAppsToFolder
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
        foreach ($project in @('FashionSource', 'FashionDemo', 'FashionModule')) {
            $scriptPath = Join-Path $repositoryRoot "$project\.AL-Go\InstallMissingDependencies.ps1"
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
            Write-Host "PASS: $project platform/application compatibility, minimum version, country, artifacts, and container parameters."
        }
    } $repositoryRoot
}
finally {
    $env:Secrets = $originalSecrets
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
