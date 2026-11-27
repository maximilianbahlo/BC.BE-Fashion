Param([Hashtable] $parameters, [string] $compilerFolder)

$repositoryRoot = git -C $PSScriptRoot rev-parse --show-toplevel
if ($LASTEXITCODE -ne 0) { throw 'Cannot locate the repository root for build helpers.' }
. (Join-Path $repositoryRoot 'build/scripts/InstallWorkspaceDependencies.ps1') -parameters $parameters -compilerFolder $compilerFolder -projectFolder (Split-Path $PSScriptRoot -Parent)
