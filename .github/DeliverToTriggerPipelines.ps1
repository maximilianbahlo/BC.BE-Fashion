<#
    .SYNOPSIS
        This script delivers source code to Azure DevOps NuGet feed.
    .PARAMETER parameters
        https://github.com/microsoft/AL-Go/blob/main/Scenarios/settings.md#custom-delivery
#>

param (
    [Parameter(Mandatory = $true)]
    [Hashtable]$parameters
)

function Start-AzureDevOpsBuild {
    param(
        [string]$projectName,
        [string]$pipelineId
    )
    $url = "https://dev.azure.com/BE-terna-Development/$projectName/_apis/build/builds?api-version=6.1-preview.7"
    $body = "{ definition: { id: $pipelineId } }"
  
    try {
        $response = Invoke-RestMethod -Uri $url -Method Post -Headers $headers -Body $body
        Write-Output $response
    }
    catch {
        Write-Error "Error occurred: $_"
    }
}

$secrets = $env:Secrets | ConvertFrom-Json
$azureDevopsCredential = [System.Text.Encoding]::UTF8.GetString([System.Convert]::FromBase64String($secrets.TriggerPipelinesContext)) | ConvertFrom-Json

$headers = @{
    Authorization  = "Basic " + [System.Convert]::ToBase64String([System.Text.Encoding]::ASCII.GetBytes(":$($azureDevopsCredential.token)"))
    'Content-Type' = 'application/json'
}

Start-AzureDevOpsBuild -projectName "BC.BE-Fashion-Migration" -pipelineId "431"
Start-AzureDevOpsBuild -projectName "BC.BE-Fashion Demo Dataset" -pipelineId "745"
Start-AzureDevOpsBuild -projectName "BC.BE-POS" -pipelineId "751"
Start-AzureDevOpsBuild -projectName "BC.BE-Commerce" -pipelineId "775"
