function Open-AppFilesFromNuget {
    param (
        [string]$artifactPath
    )
    $artifacts = Get-ChildItem "$artifactPath" -Recurse -Filter "*.nupkg" -ErrorAction SilentlyContinue
    
    foreach ($artifact in $artifacts) {
        $nugetFile = $artifact.FullName
        Write-Host "Unzip nuget" $nugetFile -ForegroundColor Yellow
        Rename-Item -Path $nugetFile -NewName "$($nugetFile).zip" -Force -ErrorAction SilentlyContinue
    
        Expand-Archive -Path "$nugetFile.zip" -DestinationPath (Split-Path $nugetFile) -Force
    }
}


function Remove-TestArtifacts {
    param(
        [Parameter(Mandatory = $true)]
        [string] $ArtifactPath
    )

    $testArtifacts = Get-ChildItem -Path $ArtifactPath -Filter "*Test*.app"
    
    foreach ($artifact in $testArtifacts) {
        Write-Host "Removing test artifact: $($artifact.FullName)"
        Remove-Item -Path $artifact.FullName -Force
    }
}

function Copy-ArtifactAppFiles {
    param (
        [Parameter(Mandatory = $true)]
        $fromPath,
        [Parameter(Mandatory = $true)]
        $toPath
    )

    $appFiles = Get-ChildItem -Path $fromPath -Filter "*.app" -Recurse
    foreach ($file in $appFiles) {
        $destinationPath = Join-Path -Path $toPath -ChildPath $file.Name
        Copy-Item `
            -Path $file.FullName `
            -Destination $destinationPath `
            -Force `
            -ErrorAction SilentlyContinue
    }
}

function Remove-MultipleArtifacts {
    param(
        [Parameter(Mandatory = $true)]
        [string] $ArtifactPath
    )
      
    $filesByCommonBaseName = Get-ChildItem -Path $ArtifactPath -Filter "*.app" | Group-Object { $_.BaseName -replace '_\d{2}.(\d|.)+' }
    $regex = [regex] '_\d{2}.(\d|\.){1,}'
      
    foreach ($entry in $filesByCommonBaseName) {
        # Write-Host "Check multiple Artifacts, start with $($entry.Name)"
        if ($entry.Count -gt 1) {
            Write-Host "Multiple Artifacts found for $($entry.Name): $($entry.group)"
            $entryCountBuffer = $entry.Count
            $GroupCount = 0
            $FilesWithVersion = @{}
            foreach ($fileName in $entry.group) {
                
                $Version = ($regex.Match($fileName).Value) -replace '\.'
                $Version = $Version -replace '_'
                $DeleteArtifactPath = Join-Path -Path $ArtifactPath -ChildPath $fileName
      
                $FilesWithVersion.Add([long]$Version, $DeleteArtifactPath)
            }
      
            $SortedFilesWithVersion = $FilesWithVersion.GetEnumerator() | Sort-Object Key
      
            foreach ($SortedFile in $SortedFilesWithVersion) {
                $GroupCount += 1
                if ($GroupCount -lt $entryCountBuffer) {
                    Write-Host "Delete Artifact $($SortedFile.Value)"
                    Remove-Item -Path $SortedFile.Value
                }
            }    
            $FilesWithVersion.Clear()
            $SortedFilesWithVersion.Clear()
        }
    }
} 

function Publish-BCApp {
    param(
        $containerName,
        $app,
        $authMethode,
        [pscredential]$credential
    )
    if ($authMethode -ne "UserPassword") {
        $credential = $null
    }
    $appInfo = Get-BcContainerAppInfo -containerName "$containerName" -appFilePath $app
    $oldAppInfo = Invoke-ScriptInBcContainer `
        -containerName "$containerName" `
        -argumentList $appInfo `
        -ScriptBlock { 
        Param($appInfo)
        Get-NavAppInfo BC -appid $appInfo.AppId
    } 

    Write-Host 'Checking App: ' $appInfo.Name "($($appInfo.AppId))"
    Write-Host 'New Version       ' $appInfo.Version -ForegroundColor Yellow
    Write-Host 'Current Version   ' $oldAppInfo.Version -ForegroundColor Yellow

    switch ($true) {
        ($appInfo.Version -eq $oldAppInfo.Version) {
            Write-Host "App $appInfo.Name  is already installed with the same version. No action needed.($($appInfo.Version))"
            Write-Host "Skip" $appInfo.Name -ForegroundColor Magenta
            return $true
        }
        ($null -eq $oldAppInfo.Version) {
            Write-Host "Publish and install" $appInfo.Name -ForegroundColor Magenta
            Write-Host 'Publish and install new version' $appInfo.Version 'of' $appInfo.Name

            Publish-BcContainerApp `
                -containerName "$containerName" `
                -appFile "$($app)" `
                -skipVerification `
                -sync `
                -scope Tenant `
                -useDevEndpoint `
                -install | Out-Null

            return $true
        }
        ($oldAppInfo.Version -lt $appInfo.Version) {
            Write-Host "Upgrade" $appInfo.Name -ForegroundColor Magenta
            Write-Host 'Publish new version' $appInfo.Version 'of' $appInfo.Name
            Publish-BcContainerApp `
                -containerName "$ContainerName" `
                -appFile "$($app)" `
                -skipVerification `
                -credential $credential `
                -scope Tenant | Out-Null

            Write-Host 'Sync' $appInfo.Version 'of' $appInfo.Name
            Sync-BcContainerApp `
                -containerName "$ContainerName" `
                -appName $appInfo.Name `
                -appVersion $appInfo.Version `
                -Mode ForceSync `
                -Force
            
            Write-Host 'Start app data upgrade' $appInfo.Version 'of' $appInfo.Name
            Start-BcContainerAppDataUpgrade `
                -containerName "$ContainerName" `
                -appName $appInfo.Name `
                -appVersion $appInfo.Version `
                -Force

            Write-Host 'Unpublish old version' $oldAppInfo.Version 'of' $appInfo.Name
            UnPublish-BcContainerApp `
                -containerName "$ContainerName" `
                -name $oldAppInfo.Name `
                -version $oldAppInfo.Version
            return $true
        }
    }
    return $false
}