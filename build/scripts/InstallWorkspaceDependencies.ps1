<#
.SYNOPSIS
    Downloads private BE-terna app dependencies for AL-Go workspace compilation.
.DESCRIPTION
    AL-Go workspace compilation does not invoke InstallMissingDependencies.ps1
    before calling Build-AppsInWorkspace. This script discovers direct BE-terna
    dependencies that are not part of the repository and copies them to the compiler
    symbols folder and the project's standard AL-Go dependency artifact.
#>
Param(
    [Hashtable] $parameters,
    [Parameter(Mandatory)] [string] $compilerFolder,
    [Parameter(Mandatory)] [string] $projectFolder
)
$ErrorActionPreference = 'Stop'

$workspaceApps = Get-ChildItem -Path $env:GITHUB_WORKSPACE -Filter 'app.json' -Recurse |
    ForEach-Object { Get-Content -Path $_.FullName -Raw | ConvertFrom-Json }
$workspaceAppsById = @{}
foreach ($workspaceApp in $workspaceApps) {
    $workspaceAppsById[$workspaceApp.id.ToLowerInvariant()] = $workspaceApp
}

$settings = Get-Content -Path (Join-Path $projectFolder '.AL-Go\settings.json') -Raw | ConvertFrom-Json
$configuredFolders = @(
    foreach ($propertyName in @('appFolders', 'testFolders', 'bcptTestFolders')) {
        $property = $settings.PSObject.Properties[$propertyName]
        if ($null -ne $property) {
            @($property.Value) | Where-Object { $_ }
        }
    }
)
$projectManifests = $configuredFolders |
    ForEach-Object { Get-Item -Path (Join-Path $projectFolder $_) } |
    ForEach-Object { Get-Item -LiteralPath (Join-Path $_.FullName 'app.json') } |
    Sort-Object -Property FullName -Unique

$manifestQueue = [System.Collections.Generic.Queue[object]]::new()
$visitedWorkspaceAppIds = [System.Collections.Generic.HashSet[string]]::new()
$externalDependencies = [System.Collections.Generic.List[object]]::new()

foreach ($projectManifest in $projectManifests) {
    $manifest = Get-Content -Path $projectManifest.FullName -Raw | ConvertFrom-Json
    $manifestQueue.Enqueue($manifest)
    $null = $visitedWorkspaceAppIds.Add($manifest.id.ToLowerInvariant())
}

while ($manifestQueue.Count -gt 0) {
    $manifest = $manifestQueue.Dequeue()
    # app.json may omit 'dependencies'; direct access throws under AL-Go's StrictMode.
    $dependenciesProperty = $manifest.PSObject.Properties['dependencies']
    if ($null -eq $dependenciesProperty) { continue }
    foreach ($dependency in $dependenciesProperty.Value) {
        $dependencyId = $dependency.id.ToLowerInvariant()
        if ($workspaceAppsById.ContainsKey($dependencyId)) {
            if ($visitedWorkspaceAppIds.Add($dependencyId)) {
                $manifestQueue.Enqueue($workspaceAppsById[$dependencyId])
            }
        }
        elseif ($dependency.publisher -eq 'BE-terna') {
            $externalDependencies.Add($dependency)
        }
    }
}

# Apps provided through appDependencyProbingPaths are already downloaded to .dependencies.
# Resolving them again from NuGet can select a different, incompatible dependency set.
$providedApps = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
$dependenciesFolder = Join-Path $env:GITHUB_WORKSPACE '.dependencies'
if (Test-Path -LiteralPath $dependenciesFolder) {
    Get-ChildItem -LiteralPath $dependenciesFolder -Filter '*.app' -Recurse | ForEach-Object {
        $null = $providedApps.Add(($_.BaseName -replace '_[^_]+$', ''))
    }
}

$dependencies = $externalDependencies |
    Where-Object { -not $providedApps.Contains("$($_.publisher)_$($_.name)") }

if (-not $dependencies) { return }

$secrets = $env:Secrets | ConvertFrom-Json
if (-not $secrets.gitHubPackagesContext) {
    throw 'Secret GitHubPackagesContext is required to resolve private BE-terna dependencies.'
}
$githubPackagesContext = [System.Text.Encoding]::UTF8.GetString(
    [System.Convert]::FromBase64String($secrets.gitHubPackagesContext)
) | ConvertFrom-Json

$symbolsFolder = Join-Path $compilerFolder 'symbols'
$dependencyArtifactFolder = Join-Path $projectFolder '.buildartifacts/Dependencies'

$pendingDependencies = [System.Collections.Generic.Queue[object]]::new()
foreach ($dependency in $dependencies) { $pendingDependencies.Enqueue($dependency) }
$installedDependencies = @{}

while ($pendingDependencies.Count -gt 0) {
    $dependency = $pendingDependencies.Dequeue()
    $dependencyId = $dependency.id.ToLowerInvariant()
    if ($workspaceAppsById.ContainsKey($dependencyId) -or $providedApps.Contains("$($dependency.publisher)_$($dependency.name)")) {
        continue
    }

    $minimumVersion = [System.Version]$dependency.version
    $maximumVersion = [System.Version]"$($minimumVersion.Major + 1).0.0.0"
    if ($installedDependencies.ContainsKey($dependencyId)) {
        $installed = $installedDependencies[$dependencyId]
        if ($installed.Version -ge $minimumVersion) { continue }
    }

    Write-Host "Downloading $($dependency.name) $($dependency.version) from GitHub Packages."
    $packageFolder = Join-Path ([System.IO.Path]::GetTempPath()) "al-go-dependency-$([guid]::NewGuid())"
    New-Item -ItemType Directory -Path $packageFolder | Out-Null
    try {
        $null = @(Copy-BcNuGetPackageToFolder `
            -appSymbolsFolder $packageFolder `
            -nuGetServerUrl $githubPackagesContext.serverUrl `
            -nuGetToken $githubPackagesContext.token `
            -packageName $dependency.id `
            -version "[$($dependency.version),$maximumVersion)" `
            -downloadDependencies none)

        $apps = @(Get-ChildItem -LiteralPath $packageFolder -Filter '*.app' -File)
        $manifests = @($apps | ForEach-Object {
            [pscustomobject]@{ File = $_; Manifest = Get-AppJsonFromAppFile -appFile $_.FullName }
        })
        $requested = @($manifests | Where-Object { $_.Manifest.id -eq $dependency.id })
        if ($requested.Count -ne 1) {
            throw "Package for $($dependency.name) did not contain exactly one matching app."
        }
        $resolvedVersion = [System.Version]$requested[0].Manifest.version
        if ($resolvedVersion -lt $minimumVersion -or $resolvedVersion -ge $maximumVersion) {
            throw "Package for $($dependency.name) has incompatible version $resolvedVersion."
        }

        foreach ($folder in @($symbolsFolder, $dependencyArtifactFolder)) {
            New-Item -ItemType Directory -Force -Path $folder | Out-Null
        }
        if ($installedDependencies.ContainsKey($dependencyId)) {
            foreach ($file in $installedDependencies[$dependencyId].Files) {
                Remove-Item -LiteralPath $file
            }
        }
        $copiedFiles = @()
        foreach ($item in $manifests) {
            foreach ($folder in @($symbolsFolder, $dependencyArtifactFolder)) {
                $destination = Join-Path $folder $item.File.Name
                Copy-Item -LiteralPath $item.File.FullName -Destination $destination -Force
                if ($item.Manifest.id -eq $dependency.id) { $copiedFiles += $destination }
            }
            $property = $item.Manifest.PSObject.Properties['dependencies']
            if ($null -ne $property) {
                foreach ($child in $property.Value) {
                    if ($child.publisher -ne 'Microsoft') { $pendingDependencies.Enqueue($child) }
                }
            }
        }
        $installedDependencies[$dependencyId] = @{ Version = $resolvedVersion; Files = $copiedFiles }
    }
    finally {
        Remove-Item -LiteralPath $packageFolder -Recurse -Force
    }
}
