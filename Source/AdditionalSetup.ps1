<#
    .SYNOPSIS
        This script performs additionel steps that are required to build the BE-Fashion app.
    .PARAMETER SourcePath
        Specifies the source path of the DevToolkit-App.
    .EXAMPLE
        .\AdditionalSetup.ps1 -SourcePath "D:\Apps\bc18-cu1-de\data\dynamics\Source\
#>

Param (
    [parameter(Mandatory = $true)]
    [string] $SourcePath
)

# Install azure extension
# az extension add --name azure-devops

# Get latest BE-terna Controladdins
# https://dev.azure.com/BE-terna-Development/BC.Controladdins
az artifacts universal download --organization "https://dev.azure.com/BE-terna-Development/" --feed "BC.Controladdins" --name "bc.controladdin-main" --version "*" --path $SourcePath
