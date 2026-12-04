<#
.SYNOPSIS
    Downloads the ALCops custom code cop analyzer DLLs used via customCodeCops in AL-Go builds.
.DESCRIPTION
    Invoked by PipelineInitialize and PreNewBcCompilerFolder because classic and
    workspace compilation use separate hooks. Matches analyzers to $env:artifact.
#>
Param([Hashtable] $parameters)

$version = '1.4.1'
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

# BC 28.x artifacts >= 28.4.54974 report .NET 10, but the net10.0 ALCops build needs the BC 29+ compiler (CodeAnalysis 18.x).
$tfmArgs = @('--detect-using', $env:artifact, '--detect-from', 'bc-artifact')
if ($env:artifact -match '/(\d+)\.\d+\.\d+\.\d+(/|$)') {
    $tfm = if ([int]$Matches[1] -lt 29) { 'net8.0' } else { 'net10.0' }
    Write-Host "  TFM (from BC major $($Matches[1])): $tfm"
    $tfmArgs = @('--tfm', $tfm)
}

npx --yes @alcops/core download `
    --output $outputPath `
    @tfmArgs `
    --version $version

if ($LASTEXITCODE -ne 0) {
    throw "ALCops download failed with exit code $LASTEXITCODE"
}

Write-Host "ALCops analyzers installed successfully."
