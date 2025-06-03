function Get-RepoNameFromUrl {
    param (
        [string]$url
    )
    # Remove trailing slash if present
    $url = $url.TrimEnd('/')

    # Extract the repository path
    if ($url -match 'git@') {
        # SSH URL (e.g., git@github.com:user/repo.git)
        $repoPath = $url.Split(':')[1]
    } else {
        # HTTPS URL (e.g., https://github.com/user/repo.git)
        $repoPath = ($url -split '/')[3..($url.Length)] -join '/'
    }

    # Remove .git extension if present
    $repoName = [System.IO.Path]::GetFileNameWithoutExtension($repoPath)

    return $repoName
}