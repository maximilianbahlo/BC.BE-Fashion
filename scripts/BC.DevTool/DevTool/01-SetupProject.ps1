# load dependencies
if (-not $PARAMS_PATHS) {
    . $PSScriptRoot\00-SetParameters.ps1
}

Write-Host "------- ------------------------ -------" -ForegroundColor Magenta
Write-Host "------- Create Project structure -------" -ForegroundColor Magenta
Write-Host "------- ------------------------ -------" -ForegroundColor Magenta

# Log out Paths
Write-Host "Paths to create:" -ForegroundColor DarkCyan
$PARAMS_PATHS

foreach ($path in $PARAMS_PATHS.Values) {
    $null = New-Item -ItemType Directory -Path $path -ErrorAction SilentlyContinue
}

#region shortcuts
Write-Host "Create shortcuts: " -ForegroundColor DarkCyan

# Enter-BcContainer
$filePath = Join-Path -Path $($PARAMS_PATHS.shortcuts) -ChildPath "Enter-BcAdminShell.ps1"
$content = @"
Import-Module BcContainerHelper -WarningAction SilentlyContinue
Enter-BcContainer -containerName '$($PARAMS_CONTAINER.containername)'
"@
Set-Content -Path $filePath -Value $content
$filePath

# Get-BcContainerEventLog
$filePath = Join-Path -Path $($PARAMS_PATHS.shortcuts) -ChildPath "Get-BcContainerEventLog.ps1"
$content = @"
Import-Module BcContainerHelper -WarningAction SilentlyContinue
Get-BcContainerEventLog -containerName '$($PARAMS_CONTAINER.containername)' 
"@
Set-Content -Path $filePath -Value $content
$filePath

# Start-BcContainer
$filePath = Join-Path -Path $($PARAMS_PATHS.shortcuts) -ChildPath "Start-BcContainer.ps1"
$content = @"
Import-Module BcContainerHelper -WarningAction SilentlyContinue
Start-BcContainer -containerName '$($PARAMS_CONTAINER.containername)'
"@
Set-Content -Path $filePath -Value $content
$filePath

# Restart-BcContainer
$filePath = Join-Path -Path $($PARAMS_PATHS.shortcuts) -ChildPath "Restart-BcContainer.ps1"
$content = @"
Import-Module BcContainerHelper -WarningAction SilentlyContinue
Restart-BcContainer -containerName '$($PARAMS_CONTAINER.containername)'
"@
Set-Content -Path $filePath -Value $content
$filePath

# Stop-BcContainer
$filePath = Join-Path -Path $($PARAMS_PATHS.shortcuts) -ChildPath "Stop-BcContainer.ps1"
$content = @"
Import-Module BcContainerHelper -WarningAction SilentlyContinue
Stop-BcContainer -containerName '$($PARAMS_CONTAINER.containername)'
"@
Set-Content -Path $filePath -Value $content
$filePath

# New-BcContainerBcUser with Super Permission
$filePath = Join-Path -Path $($PARAMS_PATHS.shortcuts) -ChildPath "New-BcContainerBcUser.ps1"
$content = @"
Import-Module BcContainerHelper -WarningAction SilentlyContinue
New-BcContainerBcUser -containerName '$($PARAMS_CONTAINER.containername)' -PermissionSetId "SUPER" -Credential Get-Credential
"@
Set-Content -Path $filePath -Value $content
$filePath

# New-BcContainerWindowsUser with Super Permission
$filePath = Join-Path -Path $($PARAMS_PATHS.shortcuts) -ChildPath "New-BcContainerWindowsUser.ps1"
$content = @"
Import-Module BcContainerHelper -WarningAction SilentlyContinue
New-BcContainerWindowsUser -containerName '$($PARAMS_CONTAINER.containername)'
"@
Set-Content -Path $filePath -Value $content
$filePath
    
# 2. Create Shortcuts
if ($PARAMS_CONTAINER.useSSL) {
    $baseURL = "https://$($PARAMS_CONTAINER.containername)\BC"
} else {
    $baseURL = "http://$($PARAMS_CONTAINER.containername)\BC"
}

$shortcutFilePath = "$($($PARAMS_PATHS.shortcuts))\Web.url"
$shell = New-Object -comObject WScript.Shell
$shortcut = $shell.CreateShortcut($shortcutFilePath)
$shortcut.TargetPath = $baseURL
$Shortcut.Save()
$shortcutFilePath
#endregion


Send-Trace `
    -functionName $MyInvocation.MyCommand.Name