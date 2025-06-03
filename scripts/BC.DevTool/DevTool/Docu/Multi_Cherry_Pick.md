

- Before you can start make sure ...
    - your repo is on GitHub
    - your repo is clean and does not have any uncommited changes!
        - we want a nice clean workflow here so we do not destroy any releases ;)
    - you are on the main-branch (or whatever your default branch is named)
    - and your commit(s) you want to cherry-pick is already on main
        - because this is the way :D

1. Select the `New-MultiCherryPick.ps1` file under `\Task\Source` or write "New-MultiCherryPick" in your Powershell-Terminal
    - if your current path is not a github repo pls select one with `MultiCherryPick -repoPath "YourPath"`
    - if you want to cherry pick a commit from someone else please provide the username with  `MultiCherryPick -userName "theUserName"` (it has to be the exact username from GitHub)
2. you will see that the program will update (sync) the main branch on his own. So do not worry about that.
3. Choose your commit(s) by entering the right indexes.
4. Choose your target branch(es)
 - **Important**: The program filters only on "release/* (So if you need more - let me know)
5. Some things happens here before you have to interact again:
    - First a quick check if the your local branch(es) is/are really connected to the right remote branch(es).
    - The program will then create the cherry-pick branches with the name {YourGitHubUserName}-devtool-auto-cherrypick-to-{target-branch}.
    - At this point, an attempt is made to automatically merge the commit to the branch. If this does not work, do the following
        - You have to resolve the commit conflict. For that a VS Code will open. To continue you have to commit the resolved conflict on your own. (This happens of course for every commit & cherry-pick-branch.)
6. If everything works out and you have real changes between the source and the target branch a PullRequest (PR) will automatically be created.
    - that means: if you have a branch without any changes the PR is not able to be created and you get an error "pull request create failed". Only for this PR, every other PR will be created.
7. Just merge the PR and you are done. 🥳