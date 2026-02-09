function Invoke-DevOpsLinkCheck {
	<#
	.SYNOPSIS
	Validates that PR description contains a DevOps work item reference (AB#xxxxx).
	
	.DESCRIPTION
	According to pull_request_template.md, PRs must link to DevOps tickets.
	This check ensures traceability between PRs and work items and will fail if no link is found.
	#>
	[CmdletBinding()]
	param()

	# Get PR title and body from GitHub Actions context
	$prTitle = $env:PR_TITLE
	$prBody = $env:PR_BODY

	if ([string]::IsNullOrWhiteSpace($prTitle) -and [string]::IsNullOrWhiteSpace($prBody)) {
		Write-Warning "Unable to check DevOps link: Missing PR_TITLE and PR_BODY."
		return
	}

	# Pattern matches: AB#12345, Fixed AB#12345, Fixes AB#67890, etc.
	$devOpsPattern = 'AB#\d+'
	$searchText = "$prTitle $prBody"

	if ($searchText -match $devOpsPattern) {
		$workItems = [regex]::Matches($searchText, $devOpsPattern) | ForEach-Object { $_.Value } | Select-Object -Unique
		Write-Host "✓ DevOps link check passed: Found work items - $($workItems -join ', ')"
	}
	else {
		Write-Error "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
		Write-Error "❌ DevOps Link Missing"
		Write-Error "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
		Write-Error "This PR does not reference a DevOps work item."
		Write-Error ""
		Write-Error "Please add 'Fixed AB#xxxxx' or 'AB#xxxxx' to PR title or description."
		Write-Error "Link: https://dev.azure.com/BE-terna-Development/BC%20DACH/_backlogs/backlog/BC%20Fashion/Features"
		Write-Error "━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━━"
		exit 1
	}
}
