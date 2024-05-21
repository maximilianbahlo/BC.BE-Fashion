<#
    .SYNOPSIS 
        This script syncs the XLIFF-files using XLIFF Sync (https://github.com/rvanbekkum/ps-xliff-sync).
    .PARAMETER SourceFile
        Specifies the source XLIFF file.
    .PARAMETER TargetFile
        Specifies the target XLIFF file.
    .EXAMPLE
        .\Sync-Translation.ps1
        .\Sync-Translation.ps1 -SourceFile "D:\Apps\bc17-de-fn\data\dynamics\Source\BE-Fashion.app.source\Translations\BE-Fashion.g.xlf" -TargetFile "D:\Apps\bc17-de-fn\data\dynamics\Source\BE-Fashion.app.source\Translations\BE-Fashion.de-DE.xlf"
    .NOTES
        This script is intended only for use in local Docker container development environments.
        BE-terna strongly discourages usage in production environments.
#>
param (
    [Parameter(Mandatory = $true)]    
    [string] $ContainerName = "FN-$(Get-Date -Format 'yy-MM-dd-HH-mm')",

    # The source XLIFF file
    [Parameter(Mandatory = $false)]
    [string] $SourceFile = "",

    # The target XLIFF file
    [Parameter(Mandatory = $false)]
    [string] $TargetFile = ""
)

Write-Host "# ===================================================================================== #"
Write-Host "# Sync-Translation.ps1"
Write-Host "# ===================================================================================== #"
Write-Host "# Source file:          $SourceFile"
Write-Host "# Target file:          $TargetFile"
Write-Host "# ===================================================================================== #"
Write-Host ""

Import-Module BcContainerHelper -DisableNameChecking

$basePath = Join-Path -Path "$($bcContainerHelperConfig.hostHelperFolder)" -ChildPath "Extensions\$ContainerName\my\"

$xliffSyncDir = Join-Path -Path "$PSScriptRoot" -ChildPath "lib\ps-xliff-sync\XliffSync\XliffSync.psm1"
Import-Module -Name "$xliffSyncDir"

Add-Type -AssemblyName System.Windows.Forms
if ($SourceFile -eq "") {
    $fileBrowser = New-Object System.Windows.Forms.OpenFileDialog -Property @{ 
        InitialDirectory = Join-Path -Path "$basePath" -ChildPath "\Source"
        Filter           = 'source file (*.xlf)|*.xlf'
        Title            = 'Choose source file'
    }
    if ($fileBrowser.ShowDialog() -eq "OK") {
        $SourceFile = $fileBrowser.FileName
    }
    else {
        throw "No source file selected."
    }
}

if (-not (Test-Path -Path "$SourceFile")) {
    throw "Invalid source file."
}

if ($TargetFile -eq "") {
    $fileBrowser = New-Object System.Windows.Forms.OpenFileDialog -Property @{ 
        InitialDirectory = Join-Path -Path "$basePath" -ChildPath "\Source"
        Filter           = 'target file (*.xlf)|*.xlf'
        Title            = 'Choose target file'
    }
    if ($fileBrowser.ShowDialog() -eq "OK") {
        $TargetFile = $fileBrowser.FileName
    }
    else {
        throw "No target file selected."
    }
}

if (-not (Test-Path -Path "$TargetFile")) {
    throw "Invalid target file."
}

Sync-XliffTranslations -sourcePath "$SourceFile" -targetPath "$TargetFile" -reportProgress

Invoke-Item -Path "$TargetFile"