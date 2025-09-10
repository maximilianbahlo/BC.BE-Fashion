# Connect-DevTool.ps1
# Script connects to a local DevTool folder.
# Flow:
# - Checks whether a saved path exists in the DEVTOOL_PATH environment variable and is valid.
# - If not, prompts the user for a path, validates it (looks for _BE-SpeedRun.ps1 and 00-SetParameters.ps1)
# - Opens VS Code at the given folder (or opens the folder in Explorer if the `code` CLI is not available)
# - Persists the valid path in the user's DEVTOOL_PATH environment variable

$ErrorActionPreference = 'Stop'

$envVarName = 'DEVTOOL_PATH'

# Helper: sichere Lese-/Schreibe-Funktionen für dynamische env-Variablen
function Get-EnvVarValue {
    param([string]$Name)
    # Check the process environment first
    $val = (Get-Item -Path "env:$Name" -ErrorAction SilentlyContinue).Value
    if (-not $val) {
        # Fallback: read the user environment variable
        $val = [System.Environment]::GetEnvironmentVariable($Name, 'User')
    }
    return $val
}

function Set-EnvVarValue {
    param([string]$Name, [string]$Value)
    try {
        # Set for the current PowerShell session
        Set-Item -Path "env:$Name" -Value $Value -ErrorAction Stop
    } catch {
        # If Set-Item fails, try direct assignment
        try { env:$Name = $Value } catch { }
    }
}

# Persist the user environment variable and notify other processes (Explorer) about the change
function Persist-UserEnvVar {
    param([string]$Name, [string]$Value)
    try {
        [System.Environment]::SetEnvironmentVariable($Name, $Value, 'User')
        # Broadcast WM_SETTINGCHANGE so Explorer and other processes can see the change
        $signature = @'
    using System;
    using System.Runtime.InteropServices;
    public class NativeMethods {
      [DllImport("user32.dll",SetLastError=true,CharSet=CharSet.Auto)]
      public static extern IntPtr SendMessageTimeout(IntPtr hWnd, uint Msg, UIntPtr wParam, string lParam, uint fuFlags, uint uTimeout, out UIntPtr lpdwResult);
    }
'@
        Add-Type $signature -ErrorAction SilentlyContinue | Out-Null
        [UIntPtr]$result = [UIntPtr]0
        try {
            [NativeMethods]::SendMessageTimeout([IntPtr]0xffff, 0x1A, [UIntPtr]0, 'Environment', 0, 1000, [ref]$result) | Out-Null
        } catch {
            # ignore broadcast failures
        }
        return $true
    } catch {
        # fallback to setx if .NET call fails
        try {
            setx $Name "$Value" > $null
            return $true
        } catch {
            return $false
        }
    }
}

function Validate-DevToolPath {
    param([string]$Path)
    if (-not (Test-Path -Path $Path -PathType Container)) { return $false }
    $file1 = Join-Path $Path 'DevTool/_BE-SpeedRun.ps1'
    $file2 = Join-Path $Path 'DevTool/00-SetParameters.ps1'
    return (Test-Path -Path $file1 -PathType Leaf -ErrorAction SilentlyContinue) -and (Test-Path -Path $file2 -PathType Leaf -ErrorAction SilentlyContinue)
}

function Open-AtPath {
    param([string]$Path)
    # Prefer VS Code CLI if available
    $codeCmd = Get-Command code -ErrorAction SilentlyContinue
    if ($codeCmd) {
        Write-Host "Opening VS Code at: $Path"
        try {
            & code -n -- "$Path" 2>$null
        } catch {
            Write-Host "Failed to start 'code'; opening folder in Explorer instead."
            Start-Process -FilePath explorer.exe -ArgumentList ("`"$Path`"")
        }
    } else {
        Write-Host "VS Code CLI 'code' not found; opening folder in Explorer: $Path"
        Start-Process -FilePath explorer.exe -ArgumentList ("`"$Path`"")
    }
}

# 1) Check saved path (process env, else user env)
$saved = Get-EnvVarValue -Name $envVarName
if ($saved) {
    if (Validate-DevToolPath -Path $saved) {
        Write-Host "Found valid DevTool path from environment variable: $saved"
        # set for the current session
        Set-EnvVarValue -Name $envVarName -Value $saved
        Open-AtPath -Path $saved
        return
    } else {
        Write-Host "Saved path '$saved' is invalid or required files are missing. Please provide a new path."
    }
}

# 2) Interactive prompt
while ($true) {
    $inputPath = Read-Host -Prompt "Please enter path to the BC.DevTool folder (empty to cancel)"
    if ([string]::IsNullOrWhiteSpace($inputPath)) {
        Write-Host "Cancelled by user. No path set."
        break
    }
    try {
        $resolved = (Resolve-Path -Path $inputPath -ErrorAction Stop).ProviderPath
    } catch {
        Write-Host "Path not found or invalid: $inputPath"
        continue
    }

    if (Validate-DevToolPath -Path $resolved) {
        # Persistente Speicherung für den Benutzer
        # Persist the variable for the user (survives reboot) and set it for current session
        $persisted = Persist-UserEnvVar -Name $envVarName -Value $resolved
        if ($persisted) {
            Set-EnvVarValue -Name $envVarName -Value $resolved
            Write-Host "DevTool path saved in user environment variable $envVarName = $resolved"
        } else {
            Write-Host "Warning: Could not persistently set environment variable for user."
        }

        Open-AtPath -Path $resolved
        break
    } else {
        Write-Host "Invalid DevTool folder. Ensure the following files are present in the folder: '_BE-SpeedRun.ps1' and '00-SetParameters.ps1'."
        continue
    }
}