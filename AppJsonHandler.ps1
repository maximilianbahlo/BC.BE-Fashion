# Author: BE-Fashion Product Development Team
<#
    .SYNOPSIS
        This script handles app.json modifications during a build pipeline run.
    .PARAMETER ProjectsDirectoryPath
        Specifies the projects directory.
    .PARAMETER ProjectName
        Specifies the project name.
    .PARAMETER RepositoryName
        Specifies the name of the git repo.
    .PARAMETER AppJSONFileName
        Specifies the name of the json file that should be used as app.json.
    .PARAMETER Target
        Specifies the target cloud/onprem.
    .PARAMETER BuildID
        Specifies the build id which will be used in the version no
    .PARAMETER PreprocessorSymbols
        Specifies the preprocessors that will be used in the app.json.
    .PARAMETER ALPackagesDir
        Specifies the symbols directory path.
    .PARAMETER ApplicationInsightsConnectionString
        Specifies the instrumentation key of the Azure Application Insights resource for monitoring operations, for example, like app secrets retrieval by extensions.
    .EXAMPLE
        .\AppJsonHandler.ps1 -ProjectsDirectoryPath "D:\Apps" -ProjectName "bc19-cu1-de-fn" -RepositoryName "BC.BE-Fashion" -BuildID "1337" -ALPackesDir "D:\Apps\bc19-cu1-de-fn\data\dynamics\source\BC.BE-Fashion\BE-Fashion.app.source\.alpackages\"
#>

Param (
    [Parameter(Mandatory=$true)]
    [string]
    $ProjectsDirectoryPath,
    [Parameter(Mandatory=$true)]
    [string]
    $ProjectName,
    [Parameter(Mandatory=$true)]
    [string]
    $RepositoryName,
    [string]
    $AppJSONFileName = "app.json",
    [ValidateSet("OnPrem","Cloud")]
    [string]
    $Target = "Cloud",
    [Parameter(Mandatory=$true)]
    [string]
    $BuildID,
    [string]
    $PreprocessorSymbols,
    [Parameter(Mandatory=$true)]
    [string]
    $ALPackagesDir,
    [string]
    $ApplicationInsightsConnectionString
)

function Test-AppJsonPath {
    param (
        [string]$AppJSONPath 
    )
    Write-Host "Search json file:" $AppJSONPath 
    if(Test-Path $AppJSONPath ){
        Write-Host "Found json file:" $AppJSONPath 
    } else {
        throw "file not found"
    }
}

if($false -eq (Test-Path $ALPackagesDir)){
    throw "ALPackagesDir does not exist."
}

$projectPath = Join-Path -Path $ProjectsDirectoryPath -ChildPath $projectName
$repoPath = Join-Path -Path $projectPath -ChildPath "data\dynamics\Source\$RepositoryName"

Write-Host "# ===================================================================================== #"
Write-Host "# BE-Fashion" -ForegroundColor Magenta
Write-Host "# ===================================================================================== #"

$appPath = Join-Path -Path $repoPath -Childpath "Source/BE-Fashion.app.source"
$appJSONPath = Join-Path -Path $appPath  -Childpath $AppJSONFileName
Test-AppJsonPath -AppJSONPath $appJSONPath

# Replace existing app.json if needed
if($AppJSONFileName -ne "app.json"){
    Write-Host "replace current app.json with" $appJSONPath
    Copy-Item -Path $appJSONPath -Destination (Join-Path -Path $appPath -ChildPath "app.json") -Force
    $appJSONPath = Join-Path -Path $appPath  -Childpath "app.json"
}

# Read app.json
$appJSON = @{}
$appJSON = (Get-Content -Path $appJSONPath) | ConvertFrom-JSON

# Set target
Write-Host "Set target:" $Target
if($null -eq $appJSON.target){
    $appJSON | Add-Member -Type NoteProperty -Name 'target' -Value $Target
} else {
    $appJSON.target = $Target
}

# Set telemetry
if(!($ApplicationInsightsConnectionString -eq "")){
    Write-Host "Set applicationInsightsConnectionString:" $ApplicationInsightsConnectionString
    $appJSON.applicationInsightsConnectionString = $ApplicationInsightsConnectionString
}

# Set versions 
$versionArray = $appJSON.version.Split(".")
$newVersion = "$($versionArray[0]).$($versionArray[1]).$($BuildID).$($versionArray[3])" #Major.Minor.BuildId.0
Write-Host "Set version:" $newVersion
$appJSON.version = $newVersion

# loop through dependencies and update version according to the newest app files provided by the artifact feeds.
Write-Host "Process dependencies"
$depNodes = $appJSON.dependencies
foreach($depNode in $depNodes){
    $filename = "$($depNode.publisher)_$($depNode.name)_*.app"
    $file = Get-Item -Path (Join-Path -Path $ALPackagesDir -ChildPath $filename)
    if($file.Count -gt 1){
        Write-Host "WARNING: multiple files found: $($file.FullName)"
        $($file.FullName)
    }
    $fileversion = ($file.BaseName -Split "_")[2]
    Write-Host "Set version for $($depNode.publisher) $($depNode.name) from $($depNode.version) to $($fileversion)"
    $depNode.version = $fileversion
}

# Set preprocessors
Write-Host "Set preprocessor:" $PreprocessorSymbols
$preprocessorArray = @()
"$($PreprocessorSymbols)".split(",").Trim() | ForEach-Object {    
    $preprocessorArray += $_
}

if($null -eq $appJSON.preprocessorSymbols){
    $appJSON | Add-Member -Type NoteProperty -Name 'preprocessorSymbols' -Value $preprocessorArray
} else {
    $appJSON.preprocessorSymbols = $preprocessorArray
}

$appJSON | Format-List -Property *
$appJSON | ConvertTo-JSON | Set-Content $appJSONPath

Write-Host "# ===================================================================================== #"
Write-Host "# BE-Fashion-Tests" -ForegroundColor Magenta
Write-Host "# ===================================================================================== #"

$appPath = Join-Path -Path $repoPath -Childpath "Source/BE-Fashion-Tests.app.source"
$appJSONPath = Join-Path -Path $appPath  -Childpath "app.json"
Test-AppJsonPath -AppJSONPath $appJSONPath

# Read app.json
$appJSON = @{}
$appJSON = (Get-Content -Path $appJSONPath) | ConvertFrom-JSON

# Set telemetry
if(!($ApplicationInsightsConnectionString -eq "")){
    Write-Host "Set applicationInsightsConnectionString:" $ApplicationInsightsConnectionString
    $appJSON.applicationInsightsConnectionString = $ApplicationInsightsConnectionString
}

# Set versions
Write-Host "Set version:" $newVersion
$appJSON.version = $newVersion
Write-Host "Set version for dependency:" $newVersion
$depNode = $appJSON.dependencies | Where-Object { $_.Name -eq "BE-Fashion" }
$depNode.version = $newVersion

# Set target
Write-Host "Set target:" $Target
if($null -eq $appJSON.target){
    $appJSON | Add-Member -Type NoteProperty -Name 'target' -Value $Target
} else {
    $appJSON.target = $Target
}

# Set preprocessors
Write-Host "Set preprocessor:" $PreprocessorSymbols
if($null -eq $appJSON.preprocessorSymbols){
    $appJSON | Add-Member -Type NoteProperty -Name 'preprocessorSymbols' -Value $preprocessorArray
} else {
    $appJSON.preprocessorSymbols = $preprocessorArray
}

$appJSON | Format-List -Property *
$appJSON | ConvertTo-Json | Set-Content $appJSONPath