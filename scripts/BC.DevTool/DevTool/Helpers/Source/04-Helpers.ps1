function Get-ArtifactsFromGitHubFeed {
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$localProjectRepoPath,
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$artifactsPath,
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [System.Version]$version,
        [string]$releaseBranchPrefix = "release/"

    )
    [string]$majorMinorVersion = "$($version.Major)" + "." + "$($version.Minor)"

    try { 
        Push-Location -Path $localProjectRepoPath -ErrorAction Stop
        Write-Host "Repo: $localProjectRepoPath"
        Write-Host "Version: $majorMinorVersion"
    } catch {
        Write-Host "There is no repository for your project. Please add your repos to the path '$localProjectRepoPath' first"
        return
    } 

    # check if release branch exists
    $releaselist = gh release list --json "name,tagName,publishedAt" | ConvertFrom-Json
    $release = $releaselist | Where-Object { $_.tagName -eq ( $majorMinorVersion + ".0") } | Select-Object -First 1

    if (-not $release) {
        # Get default branch
        $branch = gh repo view --json "defaultBranchRef" | Sort-Object -Property defaultBranchRef | Select-Object -First 1 | ConvertFrom-Json
        $branch = $branch.defaultBranchRef.name
    } else {
        Write-Host "Release: $($release.name)"
        $branch = $releaseBranchPrefix + $majorMinorVersion
    }

    Write-Host "Branch: $branch"

    # get latest cisd run for branch 
    $latestRuns = gh run list --branch $branch --workflow "CICD.yaml" --status "success" --json "databaseId,displayTitle,url" | ConvertFrom-Json
    $latestPipelineRun = $latestRuns | Sort-Object -Property databaseId | Select-Object -Last 1

    if ($latestPipelineRun) {
        gh run download $($latestPipelineRun.databaseId) --dir $artifactsPath --pattern "*-Apps-*"
        gh run download $($latestPipelineRun.databaseId) --dir $artifactsPath --pattern "*-Dependencies-*"
        Write-Host "from URL: $($latestPipelineRun.url)"
    } else {
        # if there is no run for the branch, download from release
        gh release download $release.tagName --dir $artifactsPath --pattern "*-Apps-*"
        gh release download $release.tagName --dir $artifactsPath --pattern "*-Dependencies-*"

        $zipFiles = Get-ChildItem -Path $artifactsPath -Filter *.zip
        Write-Host "from Release: $($release.tagName)"

        foreach ($zipFile in $zipFiles) {
            Expand-Archive -Path $zipFile.FullName -DestinationPath $artifactsPath -Force
        }
    }
    Write-Host "Download Artifacts successful to: $artifactsPath" -ForegroundColor Green

    Pop-Location
}

function Get-LocalProjectRepoPath {
    param(
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$sourcePath,
        [Parameter(Mandatory = $true)]
        [ValidateNotNullOrEmpty()]
        [string]$gitURL
    )
    return (Join-Path -Path $sourcePath -ChildPath "$(Get-RepoNameFromUrl -url $gitURL)")
}