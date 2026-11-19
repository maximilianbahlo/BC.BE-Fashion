function Get-PullRequestLabelSet {
	<#
	.SYNOPSIS
	Reads the PR label set (name, color, description) from .github/labels.yml.

	.DESCRIPTION
	The file uses a fixed, flat format (a list of entries with name, color and description), so it is
	parsed here without a YAML module.
	#>
	[CmdletBinding()]
	param(
		[string]$Path = (Join-Path $PSScriptRoot '../../.github/labels.yml')
	)

	if (-not (Test-Path -LiteralPath $Path)) { throw "Label file not found: $Path" }

	$labels = [System.Collections.Generic.List[object]]::new()
	$current = $null
	foreach ($line in Get-Content -LiteralPath $Path) {
		if ($line -match '^\s*(#.*)?$') { continue }
		if ($line -match '^-\s+name:\s*(.+?)\s*$') {
			$current = [ordered]@{ Name = $Matches[1].Trim('"', "'"); Color = ''; Description = '' }
			$labels.Add($current)
		}
		elseif ($current -and $line -match '^\s+(color|description):\s*(.*?)\s*$') {
			$key = (Get-Culture).TextInfo.ToTitleCase($Matches[1])
			$current[$key] = $Matches[2].Trim('"', "'")
		}
		else { throw "Unsupported line in ${Path}: $line" }
	}

	if ($labels.Count -eq 0) { throw "No labels found in $Path" }
	foreach ($label in $labels) {
		if (-not $label.Name) { throw "A label in $Path has no name." }
		if ($label.Color -notmatch '^[0-9A-Fa-f]{6}$') { throw "Label '$($label.Name)' needs a 6-digit hex color." }
		if ($label.Description.Length -gt 100) { throw "Label '$($label.Name)' has a description longer than 100 characters." }
	}
	$labels | ForEach-Object { [pscustomobject]$_ }
}
