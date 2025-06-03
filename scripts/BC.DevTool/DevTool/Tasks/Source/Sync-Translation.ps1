<#
.SYNOPSIS
    Synchronizes translations between two XLIFF files using the XliffSync module.

.DESCRIPTION
    The Sync-Translation function assists in synchronizing translation units from a source XLIFF file to a target XLIFF file. 
    It interactively prompts the user to select the source and target files if not provided, validates their existence, and then uses the Sync-XliffTranslations cmdlet to perform the synchronization.
    After completion, it opens the target file in Poedit for further review or editing.

.PARAMETER repoPath
    (Optional) The root path to use as the initial directory for file selection dialogs. Defaults to the current directory.

.PARAMETER sourceFile
    (Optional) The path to the source XLIFF (.xlf) file. If not specified, the user will be prompted to select a file.

.PARAMETER targetFile
    (Optional) The path to the target XLIFF (.xlf) file. If not specified, the user will be prompted to select a file.

.EXAMPLE
    Sync-Translation

    Prompts the user to select both the source and target XLIFF files, then synchronizes translations from source to target.

.EXAMPLE
    Sync-Translation -sourceFile "C:\MyRepo\Translations\en-US.xlf" -targetFile "C:\MyRepo\Translations\de-DE.xlf"

    Synchronizes translations from the specified source file to the specified target file.

.NOTES
    - Requires the XliffSync module to be installed and available.
    - Uses Windows Forms dialogs for file selection (not recommended in VS Code terminal).
    - Opens the target file in Poedit after synchronization.
#>
function Sync-Translation {
    param (
        [Parameter(Mandatory = $false)]    
        [string] $repoPath = (Get-Item .).FullName,

        # The source XLIFF file
        [Parameter(Mandatory = $false)]
        [string] $sourceFile = "",

        # The target XLIFF file
        [Parameter(Mandatory = $false)]
        [string] $targetFile = ""
    )
    Import-Module XliffSync
    . "$PSScriptRoot\..\..\Helpers\Source\XX-TelemetryHelpers.ps1"

    if ($sourceFile) { Write-Host "# Source file: $sourceFile" }
    if ($targetFile) { Write-Host "# Target file: $targetFile" }

    Add-Type -AssemblyName System.Windows.Forms
    if ($sourceFile -eq "") {
        Write-Host "Select the source file in Windows Explorer" -ForegroundColor Green
        $fileBrowser = New-Object System.Windows.Forms.OpenFileDialog -Property @{ 
            InitialDirectory = $repoPath
            Filter           = 'source file (*.xlf)|*.xlf'
            Title            = 'Choose source file'
        }
        if ($fileBrowser.ShowDialog() -eq "OK") {
            $sourceFile = $fileBrowser.FileName
        } else {
            throw "No source file selected."
        }
    }

    if (-not (Test-Path -Path "$sourceFile")) {
        throw "Invalid source file."
    }

    if ($targetFile -eq "") {
        Write-Host "Select the target file in Windows Explorer" -ForegroundColor Green
        $fileBrowser = New-Object System.Windows.Forms.OpenFileDialog -Property @{ 
            InitialDirectory = $repoPath
            Filter           = 'target file (*.xlf)|*.xlf'
            Title            = 'Choose target file'
        }
        if ($fileBrowser.ShowDialog() -eq "OK") {
            $targetFile = $fileBrowser.FileName
        } else {
            throw "No target file selected."
        }
    }

    if (-not (Test-Path -Path "$targetFile")) {
        throw "Invalid target file."
    }

    Write-Host "Sync Translation... (this will take a while)" -ForegroundColor Magenta
    $null = Sync-XliffTranslations -sourcePath "$sourceFile" -targetPath "$targetFile" -reportProgress 

    # Opens the target file in poedit
    Write-Host "Opening target file in Poedit..."
    Invoke-Item -Path "$targetFile"


    Send-Trace `
        -functionName $MyInvocation.MyCommand.Name `
        -status "Task"
}