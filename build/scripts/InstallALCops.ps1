<#
.SYNOPSIS
    Downloads the ALCops custom code cop analyzer DLLs used via customCodeCops in AL-Go builds.
.DESCRIPTION
    Invoked by PipelineInitialize and PreNewBcCompilerFolder because classic and
    workspace compilation use separate hooks. Matches analyzers to $env:artifact.
#>
Param([Hashtable] $parameters)

$version = '1.3.1'
$githubActions = $env:GITHUB_ACTIONS
if ([string]::IsNullOrWhiteSpace($githubActions) -or $githubActions.Trim().ToLowerInvariant() -eq 'false') {
    Write-Host "Not running in GitHub Actions. Skipping ALCops analyzer install."
    return
}

$ErrorActionPreference = 'Stop'

$outputPath = Join-Path $env:GITHUB_WORKSPACE '.alcops'

Write-Host "Installing ALCops analyzers..."
Write-Host "  Output path: $outputPath"
Write-Host "  Detect using: $env:artifact"

npx --yes @alcops/core download `
    --output $outputPath `
    --detect-using $env:artifact `
    --detect-from bc-artifact `
    --version $version

if ($LASTEXITCODE -ne 0) {
    throw "ALCops download failed with exit code $LASTEXITCODE"
}

Write-Host "ALCops analyzers installed successfully."
