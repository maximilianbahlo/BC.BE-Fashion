<#
  .SYNOPSIS
    This script builds the current project using the BC.DevToolkit from an Azure Devops pipeline.
  .PARAMETER SourcesDirectory
    'Build.SourcesDirectory' build variable (DevOps Services).
  .PARAMETER SourceBranchName    
    'Build.SourceBranchName' build variable (DevOps Services).
  .PARAMETER BaseFolder
    'Agent.BuildDirectory' build variable (DevOps Services).
  .LINK
    https://dev.azure.com/BE-terna-Development/BC.DevToolkit/_wiki/wikis/BC.DevToolkit.wiki/341/Pipelines
  .EXAMPLE
    .\CallInstallNavContainer.ps1 -SourcesDirectory $(Build.SourcesDirectory) -SourceBranchName $(Build.SourceBranchName) -BaseFolder $(Agent.BuildDirectory)
#>

param (
    [Parameter(Mandatory=$true)]
    [ValidateNotNullOrEmpty()]
    [string] $SourcesDirectory,

    [Parameter(Mandatory=$true)]
    [ValidateNotNullOrEmpty()]
    [string] $SourceBranchName,

    [Parameter(Mandatory=$true)]
    [ValidateNotNullOrEmpty()]
    [string] $BaseFolder
)

$ToolkitPath = Join-Path -Path $BaseFolder -ChildPath "devtoolkit"

# Invoke install script
$NAVInstallScript = "InstallNavContainer.ps1"
$NAVInstallScriptPath = Join-path -Path "$ToolkitPath\Dynamics.Developer.Toolkit\src\" $NAVInstallScript
. $NAVInstallScriptPath -BaseFolder "$BaseFolder\" `
                        -ArtifactVersion $env:ARTIFACTVERSION `
                        -ArtifactCountry $env:ARTIFACTCOUNTRY `
                        -ArtifactType $env:ARTIFACTTYPE `
                        -ArtifactStorageAccount $env:ARTIFACTSTORAGEACCOUNT `
                        -AuthMethode "gMSA" `
                        -DevDomain "BE-terna" `
                        -DevGroup "sec.lpz.navdevfashion" `
                        -ProjectName $env:PROJECTNAME `
                        -GitRepository $SourcesDirectory `
                        -RepoBranch $SourceBranchName `
                        -WebClientPort $env:WEBCLIENTPORT `
                        -SecureWebClientPort $env:SECUREWEBCLIENTPORT `
                        -FileSharePort $env:FILESHAREPORT `
                        -ManagementServicesPort $env:MANAGEMENTSERVICESPORT `
                        -ClientServicesPort $env:CLIENTSERVICESPORT `
                        -SoapServicesPort $env:SOAPSERVICESPORT `
                        -ODataServicesPort $env:ODATASERVICESPORT `
                        -DeveloperServicesPort $env:DEVELOPERSERVICESPORT `
                        -DatabasePort $env:DATABASEPORT `
                        -SqlImage $env:SQLIMAGE `
                        -artifactBasePath "c:\bcartifacts.cache" `
                        -IsPipeline