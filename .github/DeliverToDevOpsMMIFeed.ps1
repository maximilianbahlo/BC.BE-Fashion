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

$secrets = $Env:Secrets | ConvertFrom-Json
$context = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String($secrets.DevOpsMMIFeedContext)) | ConvertFrom-Json

# For each current app file
Get-Item -Path (Join-Path "$($parameters.appsFolder)" "*.app") | ForEach-Object {
    $appPath = $_.FullName
    $appJson = Get-AppJsonFromAppFile -appFile "$appPath"
    $packageName = "$($appJson.publisher).$($appJson.name).$($appJson.id)" -replace '\s', ''
    $version = new-object System.Version $appJson.version
    $packageVersion = "$($version.Major).$($version.Minor).$($version.Build)"
    Write-Host "Found app '$($appJson.name)' package '$($packageName)' version '$($appJson.version)'"

    $tempFolder = Join-Path ([System.IO.Path]::GetTempPath()) ([Guid]::NewGuid().ToString())
    New-Item -Path $tempFolder -ItemType Directory -Force | Out-Null
    $tempNugetFolder = Join-Path $tempFolder "nuget"
    New-Item -Path $tempNugetFolder -ItemType Directory -Force | Out-Null
    $tempAppsFolder = Join-Path $tempNugetFolder "Apps"
    New-Item -Path $tempAppsFolder -ItemType Directory -Force | Out-Null

    $nuspecContent = @"
<?xml version="1.0" encoding="utf-8"?>
<package>
  <metadata>
    <id>$packageName</id>
    <version>$packageVersion</version>
    <authors>$($appJson.publisher)</authors>
    <description>$($appJson.name)</description>
  </metadata>
</package>
"@

    $nuspecPath = Join-Path -Path $tempFolder -ChildPath "package.nuspec"
    $nuspecContent | Out-File -FilePath "$nuspecPath" -Encoding UTF8

    Copy-Item -Path "$appPath" -Destination $tempAppsFolder -Force
    $scriptPath = Join-Path -Path $parameters.project -ChildPath "Scripts"
    if (Test-Path $scriptPath) {
        Copy-Item -Path (Join-Path -Path "$scriptPath" -ChildPath "*") -Destination $tempNugetFolder -Force
    }

    dotnet new console --output "$tempFolder"
    $projectFile = Get-Item -Path (Join-Path "$tempFolder" "*.csproj") | Select-Object -First 1
    dotnet pack "$projectFile" -p:NuspecFile="$nuspecPath" -p:NuspecBasePath="$tempNugetFolder" --output "$tempFolder"
    
    $package = Get-Item -Path (Join-Path "$tempFolder" "*.nupkg") | Select-Object -First 1
    Push-BcNuGetPackage -nuGetServerUrl $context.serverUrl -nuGetToken $context.token -bcNuGetPackage "$package"
}
