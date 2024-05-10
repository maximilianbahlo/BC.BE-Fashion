param(    
    [switch]$CheckRequirements = $false
)

Write-Host "Login to Azure and GitHub" -ForegroundColor Magenta

# Login to Azure PowerShell
#$context = Get-AzContext  
#if (!$context) {  
#    Connect-AzAccount
#}

# Login to Azure CLI can be removed after switch to github
az login --allow-no-subscriptions

# Login to GitHub
if (-not (gh auth status 2> $null)) {
    Write-Host "ATTENTION: During the login process, please make sure to give the organization BE-terna-OneBC authorization, otherwise the repositories cannot be cloned (MFA)." -ForegroundColor Cyan
    gh auth login --hostname github.com --git-protocol https
}