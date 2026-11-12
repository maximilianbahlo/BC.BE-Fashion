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
    foreach ($dependency in $manifest.dependencies) {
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

$dependencies = $externalDependencies |
    Sort-Object -Property id -Unique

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

foreach ($dependency in $dependencies) {
    $minimumVersion = [System.Version]$dependency.version
    $maximumVersion = "$($minimumVersion.Major + 1).0.0.0"

    Write-Host "Downloading $($dependency.name) $($dependency.version) from GitHub Packages."
    Copy-BcNuGetPackageToFolder `
        -appSymbolsFolder $symbolsFolder `
        -nuGetServerUrl $githubPackagesContext.serverUrl `
        -nuGetToken $githubPackagesContext.token `
        -packageName $dependency.id `
        -version "[$($dependency.version),$maximumVersion)" `
        -copyInstalledAppsToFolder $dependencyArtifactFolder
}
