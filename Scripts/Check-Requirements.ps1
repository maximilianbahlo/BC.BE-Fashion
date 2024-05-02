Write-Host "Check requirements" -ForegroundColor Magenta

if (-not (Get-Module -ListAvailable -Name "BCContainerHelper")) {
    Write-Host "BCContainerHelper module not found. Installing..."
    Install-Module -Name "BCContainerHelper" -Scope CurrentUser -AllowPrerelease -Force
}

# Check for necessary PowerShell module
if (-not (Get-Module -ListAvailable -Name 'Az')) {
    Write-Host "Installing PowerShell module: Az"
    Install-Module -Name 'Az' -Force -AllowClobber
}

# Check for GitHub CLI
if (-not (Get-Command gh -ErrorAction SilentlyContinue)) {
    Write-Host "Installing GitHub CLI"
    choco install gh -y
}

# can be removed after move to github
# az extension add --name azure-devops