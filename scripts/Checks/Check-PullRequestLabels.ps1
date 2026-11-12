function Invoke-PullRequestLabelCheck {
	<#
	.SYNOPSIS
	Ensures pull requests have at least one label for proper changelog categorization.
	
	.DESCRIPTION
	According to release.yml and ConventionalCommits.yml, PRs should be labeled with:
	fix, bug, feature, task, event, billable, refactor, docu, devops, test,
	obsolete, internal, or release-critical.
	This ensures PRs appear correctly in release notes.
	#>
	[CmdletBinding()]
	param()

	$requiredLabels = @(
		'fix', 'bug', 'feature', 'task', 'event', 'billable',
		'refactor', 'docu', 'devops', 'test', 'obsolete', 'internal', 'release-critical'
	)

	# Get labels from GitHub Actions context (passed as comma-separated string)
	$labelsString = $env:PR_LABELS

	if ([string]::IsNullOrWhiteSpace($labelsString)) {
		Write-Error "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
		Write-Error "❌ No Labels Assigned"
		Write-Error "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
		Write-Error "This PR has no labels. Please add at least one label:"
		Write-Error ""
		Write-Error "  Required labels (choose one or more):"
		foreach ($label in $requiredLabels) {
			Write-Error "    • $label"
		}
		Write-Error ""
		Write-Error "Labels ensure proper categorization in release notes."
		Write-Error "See: .github/release.yml and ConventionalCommits.yml"
		Write-Error "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
		exit 1
	}

	# Parse comma-separated labels
	$labels = $labelsString -split ',' | ForEach-Object { $_.Trim() } | Where-Object { $_ -ne '' }

	# Check if at least one required label exists
	$hasValidLabel = $false
	foreach ($label in $labels) {
		if ($requiredLabels -contains $label) {
			$hasValidLabel = $true
			break
		}
	}

	if (-not $hasValidLabel) {
		Write-Warning "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
		Write-Warning "⚠️  PR Label Warning"
		Write-Warning "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
		Write-Warning "Current labels: $($labels -join ', ')"
		Write-Warning "Consider adding a conventional label: $($requiredLabels -join ', ')"
		Write-Warning "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
		# Optionally change to exit 1 to make this blocking
	}
	else {
		Write-Host "✓ PR label check passed: Labels detected - $($labels -join ', ')"
	}
}
