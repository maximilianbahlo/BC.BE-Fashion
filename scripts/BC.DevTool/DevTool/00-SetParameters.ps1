####### DO NOT CHANGE #######
####### Loading Modules #######
Import-Module $PSScriptRoot\Helpers\Helpers.psm1
Import-Module BcContainerHelper
Import-Module AppInsights

Write-Host "------- --------------- -------" -ForegroundColor Magenta
Write-Host "------- Load Parameters -------" -ForegroundColor Magenta
Write-Host "------- --------------- -------" -ForegroundColor Magenta

# ---------------> Load your parameters here. <---------------
# . "$PSScriptRoot\Config\_Template.ps1"

if (-not $PARAMS_Project) {
    $isVSCode = $env:TERM_PROGRAM -eq "vscode"
    if ($isVSCode) {
        $path = Read-Host "Enter the full path to your parameters file (*.ps1)"
    } else {
        Add-Type -AssemblyName System.Windows.Forms
        $dialog = New-Object System.Windows.Forms.OpenFileDialog
        $dialog.InitialDirectory = "$PSScriptRoot"
        $dialog.Filter = "PowerShell Scripts (*.ps1)|*.ps1"
        $dialog.Title = "Select your parameters file"
        if ($dialog.ShowDialog() -eq [System.Windows.Forms.DialogResult]::OK) {
            $path = $dialog.FileName
        } else {
            Write-Host "No file selected. Exiting script." -ForegroundColor Red
            exit
        }
    }
    if (Test-Path $path) {
        . $path
    } else {
        Write-Host "File not found. Exiting script." -ForegroundColor Red
        exit
    }
}
# ---------------> ----------------------------- <---------------

Send-Trace `
    -functionName $MyInvocation.MyCommand.Name