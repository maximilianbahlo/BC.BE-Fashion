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

function Get-PackagePayloadHashes([string]$packagePath, [string]$packageName) {
    $hashes = [System.Collections.Generic.Dictionary[string, string]]::new([StringComparer]::Ordinal)
    $archive = [System.IO.Compression.ZipFile]::OpenRead($packagePath)
    try {
        foreach ($entry in $archive.Entries) {
            # Compare the delivered files, not NuGet-generated metadata or ZIP timestamps.
            if (!$entry.Name -or $entry.FullName -in @('[Content_Types].xml', '_rels/.rels', '.signature.p7s', "$packageName.nuspec") -or
                $entry.FullName -match '^package/services/metadata/core-properties/[0-9a-f]{32}\.psmdcp$') {
                continue
            }
            $stream = $entry.Open()
            try {
                $hashes.Add($entry.FullName, (Get-FileHash -InputStream $stream -Algorithm SHA256 -ErrorAction Stop).Hash)
            }
            finally {
                $stream.Dispose()
            }
        }
    }
    finally {
        $archive.Dispose()
    }
    return ,$hashes
}

function Confirm-PublishedPackage([uri]$feedUrl, [string]$token, [string]$packageName, [string]$packageVersion, [string]$packagePath) {
    if (!$feedUrl.IsAbsoluteUri -or $feedUrl.Scheme -ne 'https') {
        throw 'MMI package verification requires an HTTPS NuGet feed URL.'
    }
    $credential = [pscredential]::new('user', (ConvertTo-SecureString $token -AsPlainText -Force))
    $index = Invoke-RestMethod -Uri $feedUrl -Authentication Basic -Credential $credential -ErrorAction Stop
    [uri]$flatContainer = $index.resources | Where-Object { $_.'@type' -eq 'PackageBaseAddress/3.0.0' } |
        Select-Object -First 1 -ExpandProperty '@id'
    if (!$flatContainer -or !$flatContainer.IsAbsoluteUri -or $flatContainer.Scheme -ne 'https' -or
        $flatContainer.Authority -ne $feedUrl.Authority) {
        throw 'The MMI NuGet service index did not advertise a package download endpoint on the configured HTTPS feed host.'
    }

    $id = $packageName.ToLowerInvariant()
    $downloadUrl = "$($flatContainer.AbsoluteUri.TrimEnd('/'))/$id/$packageVersion/$id.$packageVersion.nupkg"
    $downloadPath = Join-Path (Split-Path -Parent $packagePath) 'published.nupkg'
    try {
        Invoke-RestMethod -Uri $downloadUrl -Authentication Basic -Credential $credential -OutFile $downloadPath -ErrorAction Stop
        $local = Get-PackagePayloadHashes -packagePath $packagePath -packageName $packageName
        $published = Get-PackagePayloadHashes -packagePath $downloadPath -packageName $packageName
        if ($local.Count -eq 0 -or $local.Count -ne $published.Count) {
            return $false
        }
        foreach ($path in $local.Keys) {
            if (!$published.ContainsKey($path) -or $local[$path] -ne $published[$path]) {
                return $false
            }
        }
        return $true
    }
    finally {
        if (Test-Path -LiteralPath $downloadPath) {
            Remove-Item -LiteralPath $downloadPath -Force
        }
    }
}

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
    try {
        Push-BcNuGetPackage -nuGetServerUrl $context.serverUrl -nuGetToken $context.token -bcNuGetPackage "$package"
    }
    catch {
        $exception = $_.Exception
        while ($exception -and $exception -isnot [Microsoft.PowerShell.Commands.HttpResponseException]) {
            $exception = $exception.InnerException
        }
        # BcContainerHelper can flatten the HTTP response into an exception message.
        $duplicateMessage = [regex]::Escape("Response status code does not indicate success: 409 (Conflict - The feed already contains '$packageName $packageVersion'.")
        $isConflict = if ($exception) {
            $exception.Response.StatusCode -eq [System.Net.HttpStatusCode]::Conflict
        }
        else {
            $_.Exception.Message -match "^$duplicateMessage"
        }
        if (!$isConflict) {
            throw
        }
        if (!(Confirm-PublishedPackage -feedUrl $context.serverUrl -token $context.token -packageName $packageName `
                    -packageVersion $packageVersion -packagePath $package.FullName)) {
            throw "MMI package '$packageName $packageVersion' already exists with different contents. Publish the changed app or scripts under a new package version."
        }
        Write-Host "MMI package '$packageName $packageVersion' is already published with identical contents; skipping duplicate upload."
    }
}
