function Invoke-AppSourceMergeCheck {
	[CmdletBinding()]
	param()

	# Allowed target branches for PRs.
	$AllowedBaseBranches = @('main', 'release/*')
	# Files that must not be modified in those PRs.
	$ForbiddenFiles = @('app.json', 'AppSourceCop.json')

	# Pull request context from GitHub Actions.
	$baseRef = $env:GITHUB_BASE_REF
	$headRef = $env:GITHUB_HEAD_REF
	$baseSha = $env:BASE_SHA
	$headSha = $env:HEAD_SHA

	if ([string]::IsNullOrWhiteSpace($baseRef) -or
		[string]::IsNullOrWhiteSpace($headRef) -or
		[string]::IsNullOrWhiteSpace($baseSha) -or
		[string]::IsNullOrWhiteSpace($headSha)) {
		throw "Required environment variables are missing: GITHUB_BASE_REF, GITHUB_HEAD_REF, BASE_SHA, HEAD_SHA."
	}

	# Validate base branch against allowed patterns.
	$baseAllowed = $false
	foreach ($pattern in $AllowedBaseBranches) {
		if ($baseRef -like $pattern) {
			$baseAllowed = $true
			break
		}
	}

	if (-not $baseAllowed) {
		Write-Error "Base branch '$baseRef' is not allowed by policy."
		exit 1
	}

	# Branches allowed to change protected files.
	$ProtectedFileAllowedBranches = '^(meta|update)/|^patch-'

	# Get changed files in the PR range (only changes made in the head branch).
	# Using three-dot syntax to compare against merge-base, not absolute diff.
	$diff = git diff --name-only "$baseSha...$headSha"
	if ($LASTEXITCODE -ne 0) {
		throw "Failed to compute diff between $baseSha and $headSha."
	}

	# Fail if any forbidden file is changed from non-allowed branches.
	foreach ($file in $diff) {
		foreach ($name in $ForbiddenFiles) {
			$pattern = "(^|[\\/])$([regex]::Escape($name))$"
			if ($file -match $pattern) {
				if ($headRef -notmatch $ProtectedFileAllowedBranches) {
					Write-Error "Changes to $name are only allowed from update/*, meta/*, or patch-* branches."
					exit 1
				}
			}
		}
	}

	Write-Host "✓ AppSource metadata check passed: No unauthorized changes to protected files."
}
