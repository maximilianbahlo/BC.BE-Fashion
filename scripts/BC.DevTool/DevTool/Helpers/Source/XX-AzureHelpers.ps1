class AzureConnection {
    [string]$tenantId
    [string]$subscriptionId
    [string]$Account

    AzureConnection() {
        # Default Be-terna "General" subscription
        $this.tenantId = "ff76d581-3569-4f50-9fe6-81d7f3166345"
        $this.subscriptionId = "5566d8ce-6be9-485c-ac54-10faa0e0db1d"

        $this.CheckLogin($this.tenantId, $this.subscriptionId)
    }

    AzureConnection($tenantId) {
        $this.CheckLogin($tenantId)
    }

    AzureConnection($tenantId, $subscriptionId) {
        $this.CheckLogin($tenantId, $subscriptionId)
    }

    CheckLogin($tenantId) {
        $context = Get-AzContext
    
        if (!$context -or ($context.tenant.Id -ne $tenantId)) {
            Connect-AzAccount -tenant $tenantId
            $context = Get-AzContext
            Write-Host "Connected to Azure." -ForegroundColor Green
        } else {
            Write-Host "Already connected to Azure."
        }

        $this.tenantId = $context.tenant.Id
        $this.subscriptionId = $context.subscription.Id
        $this.Account = $context.Account.Id
    }

    CheckLogin($tenantId, $subscriptionId) {
        $context = Get-AzContext
    
        if (!$context -or ($context.tenant.Id -ne $tenantId)) {
            Connect-AzAccount -tenant $tenantId -subscription $subscriptionId
            Write-Host "Connected to Azure." -ForegroundColor Green
        } else {
            Write-Host "Already connected to Azure."
        }

        $context = Get-AzContext
        $this.tenantId = $context.tenant.Id
        $this.subscriptionId = $context.subscription.Id
        $this.Account = $context.Account.Id
    }

    LogValues() {
        Write-Host "Tenant:         " -NoNewline
        Write-Host "$($this.tenantId) " -ForegroundColor Cyan

        Write-Host "Subscription:   " -NoNewline
        Write-Host "$($this.subscriptionId)" -ForegroundColor Cyan

        Write-Host "Account:        " -NoNewline
        Write-Host "$($this.Account)" -ForegroundColor Cyan
    }
}

class AzureBlobStorage {
    [string]$StorageAccountName
    [string]$ContainerName
    [string]$StorageAccountKey
    $Context

    AzureBlobStorage([string]$storageAccountName, [string]$containerName, [string]$storageAccountKey) {
        $this.StorageAccountName = $storageAccountName
        $this.ContainerName = $containerName
        $this.StorageAccountKey = $storageAccountKey

        $this.Context = New-AzStorageContext -StorageAccountName $storageAccountName -StorageAccountKey $storageAccountKey
    }

    [Boolean] DownloadBlob([string]$outputPath) {
        try {
            $fileName = $this.GetOneBlobInteraction()
            Get-AzStorageBlobContent `
                -Container $this.ContainerName `
                -Blob $fileName `
                -Context $this.Context `
                -Destination "$outputPath"
        } catch {
            Write-Host "Error downloading blob: $_" -ForegroundColor Red
            return $false
        }
        return $true
    }

    [Boolean] UploadBlob([string]$inputPath) {
        # Choose directory to upload to
        $dir = $this.GetOneDirectoryInteraction()

        # Build full file name 
        $blobFileName = ($inputPath -split '\\')[ -1 ]
        $blobFileName = "$dir/$blobFileName"
        Write-Host "Uploading $blobFileName"
        
        # Upload the file
        try {
            Set-AzStorageBlobContent `
                -Container $this.ContainerName `
                -File ($inputPath -replace '"', '') `
                -Blob "$blobFileName" `
                -Context $this.Context `
                -StandardBlobTier Cool
        } catch {
            Write-Host "Error uploading blob: $_" -ForegroundColor Red
            return $false
        }
        return $true
    }

    [string] GetOneBlobInteraction() {
        $blobs = az storage blob list `
            --account-name $this.StorageAccountName `
            --container-name $this.ContainerName `
            --account-key $this.StorageAccountKey `
            --output json | ConvertFrom-Json

        if ($blobs.Count -eq 0) {
            Write-Host "No blobs found in the container." -ForegroundColor Yellow
            return $null
        }
 
        $i = 0
        $blobarray = @()

        foreach ($blob in $blobs) {
            if (-not($blob.name.Contains('/'))) {
                Write-Host ""
                Write-Host "$($blob.name): " -ForegroundColor Green
            } else {
                $blobarray += $blob
                $blobShortName = ($blob.name -split '/')[ -1 ]
    
                Write-Host "$($i + 1). $blobShortName"
    
                $i++
            }
        } 
        
        while ($true) {
            Write-Host ""
            $choice = Read-Host "Enter the number of the blob you want to select"
            if ($choice -ge 1 -and $choice -le $blobs.Count) {
                Write-Host "Selected blob: $($blobarray[$choice - 1].name)" -ForegroundColor Cyan
                $selectedBlob = $blobarray[$choice - 1]
                return $selectedBlob.name
            } else {
                Write-Host "Invalid choice. Please enter a valid number."
            }
        }
        return $null
    }

    [string] GetOneDirectoryInteraction() {

        # Get all Dirs from the current Container
        $blobs = az storage blob list `
            --account-name $this.StorageAccountName `
            --container-name $this.ContainerName `
            --account-key $this.StorageAccountKey `
            --output json | ConvertFrom-Json

        $dirs = @()
        foreach ($blob in $blobs) {
            if (-not($blob.name.Contains('/'))) {
                $dirs += $blob.name
            }
        }

        # User have to select one dir 
        $i = 0
        foreach ($dir in $dirs) {
            Write-Host "$($i + 1). $dir"
            $i++
        }
        
        while ($true) {
            Write-Host ""
            $choice = Read-Host "Enter the number of the dir you want to select"
            if ($choice -ge 1 -and $choice -le $dirs.Count) {
                Write-Host "Selected Dir: $($dirs[$choice - 1])" -ForegroundColor Cyan
                return "$($dirs[$choice - 1])"
            } else {
                Write-Host "Invalid choice. Please enter a valid number."
            }
        }
        return $null
    }

    [array] ListBlobs() {
        return az storage blob list `
            --account-name $this.StorageAccountName `
            --container-name $this.ContainerName `
            --account-key $this.StorageAccountKey `
            --output table
    }

    GetValues() {
        $containerList = @('bcdevblobstorage', 'bepowershellfilestorage0')
        $storageAccountList = @('devtool-configurations', 'devtoolkit-resource-navlicence')

        Write-Host "Storage Account List:   " -NoNewline
        Write-Host "$containerList" -ForegroundColor Cyan
        Write-Host "Container Name:         " -NoNewline
        Write-Host "$storageAccountList" -ForegroundColor Cyan
    }

    LogValues() {
        write-host "Storage Account:    " -NoNewline 
        write-host "$($this.StorageAccountName)" -ForegroundColor Cyan
        write-host "Container Name:     " -NoNewline 
        write-host "$($this.ContainerName)" -ForegroundColor Cyan
    }
}

class AzureKeyVault {
    [AzureConnection]$AzureConnection
    [string]$VaultName = "bc-dev-key-vault-std-euw"
    [array]$SecretList = @("GitHubPackageReadWrite", "bcdevblobstorage-access-key-1", "bcdevblobstorage-access-key-2", "bepowershellfilestorage0-access-key-1")

    AzureKeyVault() {
        $this.AzureConnection = [AzureConnection]::new()
    }

    [string] GetSecret([string]$secretName) {
        return Get-AzKeyVaultSecret -VaultName $this.VaultName -Name $secretName -AsPlainText
    }

    [void] NewSecret([string]$secretName, [string]$secretValue, [hashtable]$tags = @{}, [datetime]$expirationDate) {
        Set-AzKeyVaultSecret `
            -VaultName $this.VaultName `
            -Name $secretName `
            -SecretValue (ConvertTo-SecureString -String $secretValue -AsPlainText -Force) `
            -Tag $tags `
            -Expires $expirationDate
    }

    LogValues() {
        write-host "Vault Name:    " -NoNewline 
        write-host "$($this.VaultName)" -ForegroundColor Cyan
    }
}