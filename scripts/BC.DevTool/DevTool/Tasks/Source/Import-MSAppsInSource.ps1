<#
.SYNOPSIS
    Imports Microsoft Dynamics 365 Business Central application source files from the artifact cache into a specified destination folder.

.DESCRIPTION
    The Import-CloneMicrosoftApps function extracts source code for various Microsoft Business Central apps (Base Application, System Application, Business Foundation, and Test Apps) from the artifact cache folder. 
    It supports selective extraction based on provided switches and organizes the output into structured subfolders by version.

.PARAMETER version
    The version of the Business Central artifacts to extract (e.g., 26.0).

.PARAMETER destinPath
    The root destination path where the MicrosoftApps and MicrosoftTestApps folders will be created and populated.

.PARAMETER includeBCBaseAppInSource
    Switch. If specified, extracts the Base Application source files.

.PARAMETER includeBCSystemAppInSource
    Switch. If specified, extracts the System Application source files.

.PARAMETER includeBCBusinessFoundationAppInSource
    Switch. If specified, extracts the Business Foundation Application source files.

.PARAMETER includeBCTestAppsInSource
    Switch. If specified, extracts all test app source files.

.EXAMPLE
    Import-CloneMicrosoftApps -version 26.0 -destinPath "D:\BCApps" -includeBCBaseAppInSource -includeBCSystemAppInSource

    Extracts the Base Application and System Application source files for version 26.0 into D:\BCApps\MicrosoftApps\26.0.

.EXAMPLE
    Import-CloneMicrosoftApps -version 25.1 -destinPath "C:\BCSource" -includeBCTestAppsInSource

    Extracts all test app source files for version 25.1 into C:\BCSource\MicrosoftTestApps\25.1.

.NOTES
    - Requires BCContainerHelper module and access to the artifact cache folder.
    - The function will create destination directories if they do not exist.
    - If a specified source zip is not found, the function will skip extraction for that app.
    - The artifact cache folder is determined by $bcContainerHelperConfig.bcartifactsCacheFolder.
#>
function Import-CloneMicrosoftApps {
    param(
        [Parameter(Mandatory = $true)]
        [version]$version,
        [string]$destinPath,
        [switch]$includeBCBaseAppInSource,
        [switch]$includeBCSystemAppInSource,
        [switch]$includeBCBusinessFoundationAppInSource,
        [switch]$includeBCTestAppsInSource
    )
    Import-Module BCContainerHelper -DisableNameChecking
    . "$PSScriptRoot\..\..\Helpers\Source\XX-TelemetryHelpers.ps1"

    # Base App
    if ($includeBCBaseAppInSource) { 
        Write-Host "Searching for Base Application in artifacts cache folder: $($bcContainerHelperConfig.bcartifactsCacheFolder)"

        $MicrosoftAppsPath = "$destinPath\MicrosoftApps\$version"
        $null = New-Item -ItemType Directory -Path "$MicrosoftAppsPath" -ErrorAction SilentlyContinue

        $destinationPath = "$MicrosoftAppsPath\Base-Application-$version"
        
        # get right artifact version path
        $versionArtifactPath = Get-ChildItem -Path $bcContainerHelperConfig.bcartifactsCacheFolder -Filter "$version.*.*" -Recurse -Attributes Directory | Select-Object -First 1
        
        # get zip file path
        $baseApplicationPath = Get-ChildItem -Path $versionArtifactPath.FullName -Filter "Base Application.Source.zip" -Recurse | Select-Object -First 1
        
        # Unzip the file to the destination path
        Write-Host "Unzip Base App from: $($baseApplicationPath.FullName)"
        Expand-Archive -Path $baseApplicationPath.FullName -DestinationPath $destinationPath -Force
    }
    # System App
    if ($includeBCSystemAppInSource) { 
        Write-Host "Searching for System Application in artifacts cache folder: $($bcContainerHelperConfig.bcartifactsCacheFolder)"

        $MicrosoftAppsPath = "$destinPath\MicrosoftApps\$version"
        $null = New-Item -ItemType Directory -Path "$MicrosoftAppsPath" -ErrorAction SilentlyContinue

        $destinationPath = "$MicrosoftAppsPath\System-Application-$version"
        
        # get right artifact version path
        $versionArtifactPath = Get-ChildItem -Path $bcContainerHelperConfig.bcartifactsCacheFolder -Filter "$version.*.*" -Recurse -Attributes Directory | Select-Object -First 1
        
        # get zip file path
        $systemApplicationPath = Get-ChildItem -Path $versionArtifactPath.FullName -Filter "System Application.Source.zip" -Recurse | Select-Object -First 1
        
        # Unzip the file to the destination path
        Write-Host "Unzip System App from: $($systemApplicationPath.FullName)"
        Expand-Archive -Path $systemApplicationPath.FullName -DestinationPath $destinationPath -Force
    }
    ## Business Foundation App
    if ($includeBCBusinessFoundationAppInSource) { 
        Write-Host "Searching for Business Foundation Application in artifacts cache folder: $($bcContainerHelperConfig.bcartifactsCacheFolder)"

        $MicrosoftAppsPath = "$destinPath\MicrosoftApps\$version"
        $null = New-Item -ItemType Directory -Path "$MicrosoftAppsPath" -ErrorAction SilentlyContinue
            
        $destinationPath = "$MicrosoftAppsPath\Business-Foundation-$version"
                        
        # get right artifact version path
        $versionArtifactPath = Get-ChildItem -Path $bcContainerHelperConfig.bcartifactsCacheFolder -Filter "$version.*.*" -Recurse -Attributes Directory | Select-Object -First 1
        
        # get zip file path
        $businessFoundationPath = Get-ChildItem -Path $versionArtifactPath.FullName -Filter "Business Foundation.Source.zip" -Recurse | Select-Object -First 1
                    
        # Unzip the file to the destination path
        if ($null -ne $businessFoundationPath) {
            Write-Host "Unzip Business Foundation App from: $($businessFoundationPath.FullName)"
            Expand-Archive -Path $businessFoundationPath.FullName -DestinationPath $destinationPath -Force
        }
    }
    # Test Apps
    if ($includeBCTestAppsInSource) { 
        Write-Host "Searching for Test Applications in artifacts cache folder: $($bcContainerHelperConfig.bcartifactsCacheFolder)"

        $testAppsPath = "$destinPath\MicrosoftTestApps\$version"
        $null = New-Item -ItemType Directory -Path $testAppsPath -ErrorAction SilentlyContinue

        # get right artifact version path
        $versionArtifactPath = Get-ChildItem -Path $bcContainerHelperConfig.bcartifactsCacheFolder -Filter "$version.*.*" -Recurse -Attributes Directory | Select-Object -First 1
        
        # get zip folders
        $testZipFolders = Get-ChildItem -Path $versionArtifactPath.FullName -Filter "*test*.zip" -Recurse
        
        Write-Host "found $($testZipFolders.Count) test apps to unzip ..."

        # Write out the found files
        foreach ($file in $testZipFolders) {
            $destinationPath = "$testAppsPath\$($file.BaseName)"

            Write-Output "unzip: $($file.FullName)"
            Expand-Archive -Path $file.FullName -DestinationPath $destinationPath -Force
        }
    }

    Send-Trace `
        -functionName $MyInvocation.MyCommand.Name `
        -status "Task"
}