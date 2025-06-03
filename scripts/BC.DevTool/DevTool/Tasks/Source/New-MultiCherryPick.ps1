
<#
.SYNOPSIS
    Cherry-picks multiple commits to multiple target branches and creates pull requests automatically.

.DESCRIPTION
    The New-MultiCherryPick function is an interactive tool that guides the user through the process of cherry-picking one or more commits to one or more target branches in a GitHub repository. 
    It ensures the repository is clean, fetches the latest changes, allows the user to select commits and target branches, creates new branches for cherry-picking, applies the selected commits, pushes the branches, and creates pull requests for each cherry-pick operation.
    The function is designed to automate and simplify the process of applying the same changes to multiple release branches, which is common in multi-branch development workflows.

.PARAMETER userName
    (Optional) The GitHub username to filter commits by. If not provided, the function will attempt to determine the current user via the GitHub CLI.

.PARAMETER repoPath
    (Optional) The path to the local GitHub repository. If not provided, the function will prompt the user or use the current directory.

.EXAMPLE
    New-MultiCherryPick

    Starts the interactive cherry-pick tool, prompting for all required information.

.EXAMPLE
    New-MultiCherryPick -userName "octocat" -repoPath "C:\Repos\MyRepo"

    Runs the cherry-pick tool for the specified user and repository path.

.NOTES
    - Requires the GitHub CLI (`gh`) and Git to be installed and available in the system PATH.
    - The repository must be clean (no uncommitted changes) before running.
    - The function will create and delete branches as needed for the cherry-pick process.
    - Pull requests are created automatically for each cherry-pick branch.
    - For more help, visit: https://github.com/BE-terna-OneBC/BC.DevTool/wiki/Workflows

#>
function New-MultiCherryPick {
    param (
        [Parameter(Mandatory = $false)] 
        [string]$userName,
        [Parameter(Mandatory = $false)]
        [string]$repoPath = $null
    )
    . "$PSScriptRoot\..\..\Helpers\Source\XX-TelemetryHelpers.ps1"

    Write-Host "Welcome to the Multi Cherry-Pick Tool!" -ForegroundColor Yellow
    Write-Host "This tool will guide you through the process of cherry-picking multiple commits to multiple branches." -ForegroundColor Yellow
    Write-Host "Please make sure you have no uncommitted changes before proceeding." -ForegroundColor Yellow
    Write-Host "for more help visit: https://github.com/BE-terna-OneBC/BC.DevTool/wiki/Workflows" -ForegroundColor Magenta
    Write-Host ""
    
    if (-not $userName) {
        $userName = gh api user --jq ".login"
    }

    # 1. Select the git repo
    if (-not $repoPath) {
        $repoPath = Get-GitRepoPath
    }
    
    Assert-DirIsGitHubRepo -repoPath $repoPath
    Assert-CleanGitRepo

    # Update branches from remote
    $null = git fetch --all
        
    # 2. Use default branch to search commits from 
    $defaultBranch = Get-DefaultGitBranch -repoPath $repoPath

    if (-not($defaultBranch)) {
        throw "Coud not find a default branch for your repo '$repoPath'. Please make sure your repo lies on GitHub."
        exit
    }

    # 3. Select commits for cherry-picking
    [GitCommitInfo[]]$selectedCommits = Select-CommitsForMultiCherryPick -repoPath $repoPath -userName $userName -defaultBranch $defaultBranch

    # 4. Select list of target branches
    [GitBranchInfo[]]$remoteBranches = Select-TargetBranchesForMultiCherryPick -repoPath $repoPath

    # 5. Create a new branch for every target branch 
    [GitBranchInfo[]]$cherryPickBranches = New-BranchesForMultiCherryPick -repoPath $repoPath -userName $userName -selectedCommits $selectedCommits -remoteBranches $remoteBranches

    # 6. Commit the cherry-pick-commits to the branches
    $cherryPickBranches | ForEach-Object {
        Add-CherryPickToBranchesForMultiCherryPick -repoPath $repoPath -selectedCommits $selectedCommits -cherryPickBranch $_
    }

    # 7. publish branch to remote
    # 8. create PR for every branch on every target-branch
    for ($i = 0; $i -lt $cherryPickBranches.Count; $i++) {
        $cherryPickBranch = $cherryPickBranches[$i]
        $remoteBranch = $remoteBranches[$i]
    
        try {
            git push origin $cherryPickBranch.BranchName
        } catch {
            Write-Host "Could not push branch $($cherryPickBranch.BranchName) to remote." -ForegroundColor Red
            exit 1
        }
    
        New-PullReuqestOnGitHub -repoPath $repoPath -selectedCommits $selectedCommits -cherryPickBranch $cherryPickBranch -remoteBranch $remoteBranch
    }

    Pop-Location

    Send-Trace `
        -functionName $MyInvocation.MyCommand.Name `
        -status "Task"
}

class GitCommitInfo {
    [int]$Index
    [string]$Hash
    [string]$Subject
    [string]$RelativeDate

    GitCommitInfo([int]$index, [string]$hash, [string]$subject, [string]$relativeDate) {
        $this.Index = $index
        $this.Hash = $hash
        $this.Subject = $subject
        $this.RelativeDate = $relativeDate
    }
}

class GitBranchInfo {
    [int]$Index
    [string]$BranchName

    GitBranchInfo([int]$index, [string]$branchName) {
        $this.Index = $index
        $this.BranchName = $branchName
    }
}

function Get-GitRepoPath {
    if (-not (Find-GithubFolder)) {
        $repoPath = Read-Host "Specify the path to the GitHub repository"
    } else {
        $repoPath = Get-Location
    }
    return $repoPath
}

function Find-GithubFolder {
    param (
        [string]$StartPath = (Get-Location).Path
    )
    $currentPath = $StartPath

    while ($currentPath -ne [System.IO.Path]::GetPathRoot($currentPath)) {
        if (Test-Path -Path (Join-Path -Path $currentPath -ChildPath ".github")) {
            Write-Output "Found '.github' folder at: $currentPath"
            return $true
        }
        # Move to the parent directory
        $currentPath = (Get-Item $currentPath).Parent.FullName
    }
    return $false
}

function Assert-DirIsGitHubRepo {
    param(
        [string]$repoPath
    )
    try {
        Push-Location $repoPath -ErrorAction Stop
    } catch {
        throw "Could not find the repository '$repoPath'. Please make sure your repo exist."
    }

    if (-not (Get-GitRepoPath)) {
        throw "The directory '$repoPath' is not a GitHub repository. Please make sure you are in the root directory of a GitHub repository."
    }
}

function Assert-CleanGitRepo {
    if (git status --porcelain) {
        git status
        throw "Your repository is not clean. Please make sure you have no uncommitted changes before proceeding."
        exit 1
    } 
}

function Get-DefaultGitBranch {
    # with git: $defaultBranch = (git remote show origin | Select-String 'HEAD branch' | ForEach-Object { $_.ToString().Split(":")[1].Trim() })
    param(
        [string]$repoPath
    )
    Assert-DirIsGitHubRepo -repoPath $repoPath

    $defaultBranch = gh repo view --json "defaultBranchRef" | Sort-Object -Property defaultBranchRef | Select-Object -First 1 | ConvertFrom-Json
    $defaultBranch = $defaultBranch.defaultBranchRef.name
    return $defaultBranch
}

function Read-UserInput {
    $indices = $null

    while ($null -eq $indices) {
        $inputVars = Read-Host -Prompt 'Enter the indices of the commits (e.g. "1,3,5,6")'
        
        # Validate that the input only contains numbers and commas
        if ($inputVars -match '^[\d,]+$') {
            $indices = $inputVars.Split(',') | ForEach-Object { $_.Trim() } | Where-Object { $_ -match '^\d+$' }
            
            if ($indices.Count -eq 0) {
                Write-Host "Invalid input. Please enter valid indices separated by commas." -ForegroundColor Red
                $indices = $null
            }
        } else {
            Write-Host "Invalid input. Please enter only numbers and commas." -ForegroundColor Red
        }
    }
    return $indices
}

function Select-CommitsForMultiCherryPick {
    param (
        [Parameter(Mandatory = $true)]
        [string]$repoPath, # should always be default branch!
        [Parameter(Mandatory = $true)]
        [string]$userName,
        [string]$defaultBranch = "main",
        [int]$amountOfMonths = 2
    )
    Assert-DirIsGitHubRepo -repoPath $repoPath
    Assert-CleanGitRepo

    $Counter = 0
    $url = "https://api.github.com/users/$userName"
    $response = Invoke-RestMethod -Uri $url -Headers @{ "User-Agent" = "PowerShell" }
    $name = $response.name
    $author = "$name\|$userName"

    $commits = git log --since="$amountOfMonths month ago" --author="$author" --no-merges --pretty=format:"%h;%s;%ar;%an" --remotes=*/$defaultBranch  | ForEach-Object {
        $commitInfo = $_.Split(';')
        $Counter += 1
        [GitCommitInfo]::new($Counter, $commitInfo[0], $commitInfo[1], $commitInfo[2])
    }

    if ($Counter -eq 0) {
        throw "No commits found for user '$userName' or '$name' in the last $amountOfMonths month(s) on branch '$defaultBranch'."
    }

    $commits | Format-Table | Out-String | Write-Host

    $indices = Read-UserInput
    $selectedCommits = $commits | Where-Object { $indices -contains $_.Index }

    $selectedCommits | Format-Table | Out-String | Write-Host

    return $selectedCommits
}

function Select-TargetBranchesForMultiCherryPick {
    # git branch: This is the Git command used to list branches.
    # -r: This option tells Git to list remote-tracking branches. Remote-tracking branches are references to the state of branches in remote repositories.
    # -l: This option is used to enable the display of branch names in a more detailed format. It stands for "list".
    # --sort=-refname: This option sorts the branches by their reference names in descending order. The - before refname indicates descending order. Sorting by refname means sorting by the branch names.
    param(
        [Parameter(Mandatory = $true)]
        [string]$repoPath
    )
    Assert-DirIsGitHubRepo -repoPath $repoPath
    Assert-CleanGitRepo

    $Counter = 0
    $branches = git branch -r -l --sort=-refname "origin/*release/*" | ForEach-Object {
        $Counter += 1 
        $branchName = $_.Trim()
        [GitBranchInfo]::new($Counter, $branchName)
    }
    $branches | Format-Table | Out-String | Write-Host

    $indices = Read-UserInput
    $selectedBranches = $branches | Where-Object { $indices -contains $_.Index }

    $selectedBranches | Format-Table | Out-String | Write-Host

    return $selectedBranches
}

function New-BranchesForMultiCherryPick {
    param(
        [Parameter(Mandatory = $true)]
        [string]$repoPath,
        [Parameter(Mandatory = $true)]
        [string]$userName,
        [Parameter(Mandatory = $true)]
        [GitCommitInfo[]]$selectedCommits,
        [Parameter(Mandatory = $true)]
        [GitBranchInfo[]]$remoteBranches
    )
    Assert-DirIsGitHubRepo -repoPath $repoPath
    Assert-CleanGitRepo

    $Counter = 0
    $cherryPickBranches = @()

    # Update branches from remote
    $null = git fetch --all

    $remoteBranches | ForEach-Object { 
        # Fetch and pull all target branches to get the latest changes
        $remoteBranch = $_.BranchName

        # Get the name of the remote branch without the 'origin/' prefix
        $localBranch = $remoteBranch -replace "origin/", ""

        # Get a list of all local branches and their associated remote branches
        $localBranches = git branch -vv

        # Check if the local branch is in the list and is tracking the correct remote branch
        if ($localBranches -like "*$localBranch *$remoteBranch*") {
            git checkout -q $localBranch
            Write-Host "$localBranch tracks $remoteBranch."
        } else {
            git checkout -q --track $remoteBranch
            Write-Host "$localBranch tracks $remoteBranch."
        }
        $null = git pull origin $localBranch 

        # Create auto cherry-pick-branch + name it "devtool-auto-cherrypick to {target-branch}"
        $cherryPickBranchName = "users/$userName/devtool-auto-cherrypick to $($_.BranchName)"

        # Sanitize branch name
        $cherryPickBranchName = $cherryPickBranchName -replace "[ /\\]", "-"

        # Check if the branch exists locally and delete it
        if (git branch --list $cherryPickBranchName) {
            $null = git branch -D $cherryPickBranchName 
        }

        # Check if the branch exists on the remote and delete it
        if (git ls-remote --exit-code --heads origin $cherryPickBranchName) {
            $null = git push origin --delete $cherryPickBranchName 
        }

        # Create cherry-pick-branch for every target-branch
        # --no-track is used when creating a new branch for cherry-picking commits. This makes sense because the new branch is a temporary branch used for the specific task of cherry-picking commits, and it doesn't need to track the upstream branch.
        try {
            $null = git checkout -q -b $cherryPickBranchName --no-track $localBranch 
            Write-Host "Create: "	-NoNewline -ForegroundColor Green
            Write-Host "$cherryPickBranchName"
            Write-Host "- from " -NoNewline -ForegroundColor Cyan
            Write-Host "$localBranch" 
            Write-Host "- to " -NoNewline -ForegroundColor Cyan
            Write-Host "$remoteBranch" 
            Write-Host ""
        } catch {
            Write-Error "Could not create branch $cherryPickBranchName."
            exit 1
        }

        # Collect all created branches
        $Counter += 1
        $cherryPickBranches += @([GitBranchInfo]::new($Counter, $cherryPickBranchName))
    }
    return $cherryPickBranches
}

function Add-CherryPickToBranchesForMultiCherryPick {
    param(
        [Parameter(Mandatory = $true)]
        [string]$repoPath,
        [Parameter(Mandatory = $true)]
        [GitCommitInfo[]]$selectedCommits,
        [Parameter(Mandatory = $true)]
        [GitBranchInfo]$cherryPickBranch
    )
    Assert-DirIsGitHubRepo -repoPath $repoPath
    Assert-CleanGitRepo

    $selectedCommits | ForEach-Object {

        # Ensure you are on the correct branch before cherry-picking
        git checkout $cherryPickBranch.BranchName

        # Perform the cherry-pick
        git cherry-pick $_.Hash
        if ($LASTEXITCODE -ne 0) {
            Write-Host "Merge conflict!" -ForegroundColor Red
            Write-Host "- Branch: " -nonewline -ForegroundColor Cyan
            Write-Host "$($cherryPickBranch.BranchName)"
            Write-Host "- Commit: " -nonewline -ForegroundColor Cyan
            Write-Host "$($_.Hash)" 
            Write-Host ""
            Write-Host "A VS Code window will open: Please resolve the conflict and press Enter afterwards." -ForegroundColor Yellow
            Start-Process powershell -Verb RunAs -ArgumentList "-NoProfile -ExecutionPolicy Bypass -Command `"code $repoPath`""

            # Resolve conflicts recursively
            Resolve-Conflicts
        } else {
            Write-Host ""
            Write-Host "Cherry-pick successfull! :)" -ForegroundColor Green
            Write-Host "- Branch: " -nonewline -ForegroundColor Cyan
            Write-Host "$($cherryPickBranch.BranchName)"
            Write-Host "- Commit: " -nonewline -ForegroundColor Cyan
            Write-Host "$($_.Hash)" 
        }

        $commitMessage = "[devtool-auto-cherry-pick] $($_.Subject)"
        git commit --amend -m $commitMessage
    }
}

function Resolve-Conflicts {
    pause

    # Check if there are unresolved conflicts
    if (git status --porcelain) {
        Write-Host "There are still unresolved conflicts. Please resolve them and press Enter." -ForegroundColor Red
        Resolve-Conflicts
    } else {
        Write-Host "Conflicts resolved. Continuing..." -ForegroundColor Green
    }
}

function New-PullReuqestOnGitHub {
    param(
        [Parameter(Mandatory = $true)]
        [string]$repoPath,
        [Parameter(Mandatory = $true)]
        [GitCommitInfo[]]$selectedCommits,
        [Parameter(Mandatory = $true)]
        [GitBranchInfo]$cherryPickBranch,
        [Parameter(Mandatory = $true)]
        [GitBranchInfo]$remoteBranch
    )
    Assert-DirIsGitHubRepo -repoPath $repoPath
    Assert-CleanGitRepo

    $prTitle = "$($cherryPickBranch.branchName)"
    $prBody = "> [!NOTE]`n"
    $prBody += "> This pull request was created automatically`n"
    $prBody += "> The following commit(s) were cherry-picked:`n"
    $prBody += "> | Hash | Commit |`n"
    $prBody += "> | ---- | ------ |`n"
    foreach ($commit in $selectedCommits) {
        $prBody += "> | $($commit.Hash) | $($commit.Subject) |`n"
    }

    gh pr create --base $($remoteBranch.BranchName -replace "^origin/", "") --head $($cherryPickBranch.BranchName) --title $prTitle --body $prBody
}