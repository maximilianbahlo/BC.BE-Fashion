function Get-License {
    param (
        [Parameter(Mandatory = $true)] 
        [ValidateNotNullOrEmpty()]
        [string]$licenseSaveToPath,
        [Parameter(Mandatory = $true)]
        [string]$Version
    )
    Write-Host ""
    Write-Host "Get License (from Azure storage)" -ForegroundColor Magenta
    $MajorVersion = $version.Split('.')[0]
    # Create Azure-Context
    [string]$licenseBlobName = "BE-terna BC $MajorVersion Developer.bclicense"

    $AzureKeyVault = [AzureKeyVault]::new()
    $LicenseContainer = [AzureBlobStorage]::new("bepowershellfilestorage0", "devtoolkit-resource-navlicence", $AzureKeyVault.GetSecret($AzureKeyVault.SecretList[3]))

    $LicenseContainer.LogValues()

    # Download the blob
    try {
        Get-AzStorageBlobContent -Container $LicenseContainer.ContainerName -Blob $licenseBlobName -Context $LicenseContainer.Context -Destination $licenseSaveToPath
    } catch {
        Write-Host "License not found in Azure Blob Storage" -ForegroundColor DarkRed
        Write-Host "Please copy-paste your license file into the opened Windows Explorer at $licenseSaveToPath and then press Enter." -ForegroundColor Green
        explorer $licenseSaveToPath
        Read-Host "Press Enter to continue..."
    }
}