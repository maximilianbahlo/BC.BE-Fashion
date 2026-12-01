<#
.SYNOPSIS
    Downloads private BE-terna app dependencies for AL-Go workspace compilation.
.DESCRIPTION
    Resolves external dependencies for the current project, including non-Microsoft
    transitive dependencies, into the compiler symbols and dependency artifact folders.
#>
Param(
    [Hashtable] $parameters,
    [Parameter(Mandatory)] [string] $compilerFolder,
    [Parameter(Mandatory)] [string] $projectFolder
)
$ErrorActionPreference = 'Stop'

function Get-WorkspaceDependencyPlan {
    param([string] $workspaceFolder, [string] $projectFolder)

    $workspaceApps = @{}
    Get-ChildItem -Path $workspaceFolder -Filter 'app.json' -Recurse | ForEach-Object {
        $manifest = Get-Content -Path $_.FullName -Raw | ConvertFrom-Json
        $workspaceApps[$manifest.id.ToLowerInvariant()] = $manifest
    }

    $settings = Get-Content -Path (Join-Path $projectFolder '.AL-Go\settings.json') -Raw | ConvertFrom-Json
    $folders = @(
        foreach ($name in @('appFolders', 'testFolders', 'bcptTestFolders')) {
            $property = $settings.PSObject.Properties[$name]
            if ($null -ne $property) { @($property.Value) | Where-Object { $_ } }
        }
    )
    $manifests = $folders |
        ForEach-Object { Get-Item -Path (Join-Path $projectFolder $_) } |
        ForEach-Object { Get-Item -LiteralPath (Join-Path $_.FullName 'app.json') } |
        Sort-Object -Property FullName -Unique

    $pending = [System.Collections.Generic.Queue[object]]::new()
    $visited = [System.Collections.Generic.HashSet[string]]::new()
    $projectAppIds = [System.Collections.Generic.HashSet[string]]::new()
    $external = [System.Collections.Generic.List[object]]::new()
    foreach ($file in $manifests) {
        $manifest = Get-Content -Path $file.FullName -Raw | ConvertFrom-Json
        $pending.Enqueue($manifest)
        $null = $visited.Add($manifest.id.ToLowerInvariant())
        $null = $projectAppIds.Add($manifest.id.ToLowerInvariant())
    }

    while ($pending.Count -gt 0) {
        $manifest = $pending.Dequeue()
        $dependencies = $manifest.PSObject.Properties['dependencies']
        if ($null -eq $dependencies) { continue }
        foreach ($dependency in $dependencies.Value) {
            $id = $dependency.id.ToLowerInvariant()
            if ($workspaceApps.ContainsKey($id)) {
                if ($visited.Add($id)) { $pending.Enqueue($workspaceApps[$id]) }
            }
            elseif ($dependency.publisher -eq 'BE-terna') {
                $external.Add($dependency)
            }
        }
    }

    return [pscustomobject]@{ ProjectAppIds = $projectAppIds; ExternalDependencies = $external }
}

function Install-WorkspaceExternalDependencies {
    param(
        [object[]] $dependencies,
        [System.Collections.Generic.HashSet[string]] $projectAppIds,
        [System.Collections.Generic.HashSet[string]] $providedApps,
        [string] $compilerFolder,
        [string] $projectFolder
    )

    $secrets = $env:Secrets | ConvertFrom-Json
    if (-not $secrets.gitHubPackagesContext) {
        throw 'Secret GitHubPackagesContext is required to resolve private BE-terna dependencies.'
    }
    $context = [System.Text.Encoding]::UTF8.GetString(
        [System.Convert]::FromBase64String($secrets.gitHubPackagesContext)
    ) | ConvertFrom-Json

    $destinations = @(
        (Join-Path $compilerFolder 'symbols'),
        (Join-Path $projectFolder '.buildartifacts/Dependencies')
    )
    $pending = [System.Collections.Generic.Queue[object]]::new()
    foreach ($dependency in $dependencies) { $pending.Enqueue($dependency) }
    $installed = @{}

    while ($pending.Count -gt 0) {
        $dependency = $pending.Dequeue()
        $id = $dependency.id.ToLowerInvariant()
        if ($projectAppIds.Contains($id) -or $providedApps.Contains("$($dependency.publisher)_$($dependency.name)")) {
            continue
        }

        $minimum = [System.Version]$dependency.version
        $maximum = [System.Version]"$($minimum.Major + 1).0.0.0"
        if ($installed.ContainsKey($id) -and $installed[$id].Version -ge $minimum) { continue }

        Write-Host "Downloading $($dependency.name) $($dependency.version) from GitHub Packages."
        $packageFolder = Join-Path ([System.IO.Path]::GetTempPath()) "al-go-dependency-$([guid]::NewGuid())"
        New-Item -ItemType Directory -Path $packageFolder | Out-Null
        try {
            $null = @(Copy-BcNuGetPackageToFolder `
                -appSymbolsFolder $packageFolder `
                -nuGetServerUrl $context.serverUrl `
                -nuGetToken $context.token `
                -packageName $dependency.id `
                -version "[$($dependency.version),$maximum)" `
                -downloadDependencies none)

            $apps = @(Get-ChildItem -LiteralPath $packageFolder -Filter '*.app' -File | ForEach-Object {
                [pscustomobject]@{ File = $_; Manifest = Get-AppJsonFromAppFile -appFile $_.FullName }
            })
            $requested = @($apps | Where-Object { $_.Manifest.id -eq $dependency.id })
            if ($requested.Count -ne 1) {
                throw "Package for $($dependency.name) did not contain exactly one matching app."
            }
            $version = [System.Version]$requested[0].Manifest.version
            if ($version -lt $minimum -or $version -ge $maximum) {
                throw "Package for $($dependency.name) has incompatible version $version."
            }

            foreach ($folder in $destinations) {
                New-Item -ItemType Directory -Force -Path $folder | Out-Null
            }
            if ($installed.ContainsKey($id)) {
                foreach ($file in $installed[$id].Files) { Remove-Item -LiteralPath $file }
            }
            $copiedFiles = @()
            foreach ($app in $apps) {
                foreach ($folder in $destinations) {
                    $destination = Join-Path $folder $app.File.Name
                    Copy-Item -LiteralPath $app.File.FullName -Destination $destination -Force
                    if ($app.Manifest.id -eq $dependency.id) { $copiedFiles += $destination }
                }
                $children = $app.Manifest.PSObject.Properties['dependencies']
                if ($null -ne $children) {
                    foreach ($child in $children.Value) {
                        if ($child.publisher -ne 'Microsoft') { $pending.Enqueue($child) }
                    }
                }
            }
            $installed[$id] = @{ Version = $version; Files = $copiedFiles }
        }
        finally {
            Remove-Item -LiteralPath $packageFolder -Recurse -Force
        }
    }
}

$plan = Get-WorkspaceDependencyPlan -workspaceFolder $env:GITHUB_WORKSPACE -projectFolder $projectFolder

# Probing-path apps are already available; do not resolve a different package set.
$providedApps = [System.Collections.Generic.HashSet[string]]::new([System.StringComparer]::OrdinalIgnoreCase)
$dependenciesFolder = Join-Path $env:GITHUB_WORKSPACE '.dependencies'
if (Test-Path -LiteralPath $dependenciesFolder) {
    Get-ChildItem -LiteralPath $dependenciesFolder -Filter '*.app' -Recurse | ForEach-Object {
        $null = $providedApps.Add(($_.BaseName -replace '_[^_]+$', ''))
    }
}
$dependencies = @($plan.ExternalDependencies |
    Where-Object { -not $providedApps.Contains("$($_.publisher)_$($_.name)") })
if ($dependencies.Count -gt 0) {
    Install-WorkspaceExternalDependencies -dependencies $dependencies -projectAppIds $plan.ProjectAppIds `
        -providedApps $providedApps -compilerFolder $compilerFolder -projectFolder $projectFolder
}
