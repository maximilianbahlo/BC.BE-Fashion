<#
.SYNOPSIS
    Auto-DemoData Agent - Generates demo data for new/changed entities in PRs.

.DESCRIPTION
    This script orchestrates the generation of demo data AL codeunits for the
    BE-Fashion-Demo app based on changes detected in the main Fashion app.
    
    It is designed to run both locally and in CI (GitHub Actions).

.PARAMETER PRNumber
    The PR number to analyze. If not provided, analyzes uncommitted changes.

.PARAMETER BaseBranch
    The base branch to compare against. Defaults to 'main'.

.PARAMETER DryRun
    If set, only reports what would be generated without making changes.

.PARAMETER OutputPath
    Path to write generated files. Defaults to the demo app source path.

.EXAMPLE
    # Local: Analyze changes vs main
    .\Invoke-DemoDataGeneration.ps1

.EXAMPLE
    # CI: Analyze specific PR
    .\Invoke-DemoDataGeneration.ps1 -PRNumber 123 -BaseBranch main

.PARAMETER Path
    Scan a specific source folder (repo-relative) for entities missing demo data.
    This enables the "manual" mode without needing a PR or git diff.

.EXAMPLE
    # Dry run to see what would be generated
    .\Invoke-DemoDataGeneration.ps1 -DryRun

.EXAMPLE
    # Manual mode: scan a specific module folder for missing demo data
    .\Invoke-DemoDataGeneration.ps1 -Path "FashionSource/BE-Fashion.app.source/src/PDM/process-chain"
#>
[CmdletBinding()]
param(
    [Parameter()]
    [int]$PRNumber,

    [Parameter()]
    [string]$BaseBranch = 'main',

    [Parameter()]
    [switch]$DryRun,

    [Parameter()]
    [string]$OutputPath,

    [Parameter()]
    [string]$Path
)

$ErrorActionPreference = 'Stop'

#region Configuration
$Script:RepoRoot = Split-Path -Parent (Split-Path -Parent $PSScriptRoot)
$Script:FashionSourcePath = Join-Path $Script:RepoRoot 'FashionSource' 'BE-Fashion.app.source' 'src'
$Script:DemoAppPath = Join-Path $Script:RepoRoot 'FashionDemo' 'BE-Fashion-Demo.app.source'
$Script:DemoSrcPath = Join-Path $Script:DemoAppPath 'src'
$Script:SkillPath = Join-Path $Script:RepoRoot '.github' 'skills' 'auto-demodata' 'SKILL.md'

if (-not $OutputPath) {
    $OutputPath = $Script:DemoSrcPath
}

# Module mapping: source folder -> demo module name
$Script:ModuleMapping = @{
    'Foundation' = 'Core'
    'Finance'    = 'Finance'
    'Inventory'  = 'Inventory'
    'Retail'     = 'MerchandiseMgt'
    'PDM'        = 'MerchandiseMgt'
    'Pricing'    = 'Pricing'
    'Purchase'   = 'Purchase'
    'Sales'      = 'Sales'
    'Warehouse'  = 'Warehouse'
    'CRM'        = 'Core'
}
#endregion

#region Functions

function Get-ChangedALFiles {
    <#
    .SYNOPSIS
        Gets list of changed/new AL files in the Fashion source relative to base branch.
    #>
    [CmdletBinding()]
    param(
        [string]$Base = $BaseBranch
    )

    Write-Verbose "Detecting changed AL files against '$Base'..."

    # Git pathspecs must be repo-relative, not absolute
    $repoRelativePath = $Script:FashionSourcePath.Substring($Script:RepoRoot.Length + 1) -replace '\\', '/'

    # Use two-dot diff (Base..HEAD) for linear comparison
    $diffOutput = git diff --name-only --diff-filter=AM "${Base}..HEAD" -- "$repoRelativePath" 2>&1
    if ($LASTEXITCODE -ne 0) {
        # Fallback: try three-dot (merge-base) for cross-branch comparison
        Write-Verbose "Two-dot diff failed, trying three-dot (merge-base)..."
        $diffOutput = git diff --name-only --diff-filter=AM "${Base}...HEAD" -- "$repoRelativePath" 2>&1
    }
    if ($LASTEXITCODE -ne 0) {
        # Fallback: uncommitted/staged changes
        Write-Warning "Could not determine changed files from branch diff. Using staged changes."
        $diffOutput = git diff --cached --name-only --diff-filter=AM -- "$repoRelativePath" 2>&1
    }

    $changedFiles = $diffOutput | Where-Object { $_ -match '\.al$' }
    return $changedFiles
}

function Get-ALFilesFromPath {
    <#
    .SYNOPSIS
        Scans a folder for all AL files (manual mode, no git diff needed).
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$ScanPath
    )

    $absolutePath = if ([System.IO.Path]::IsPathRooted($ScanPath)) {
        $ScanPath
    }
    else {
        Join-Path $Script:RepoRoot $ScanPath
    }

    if (-not (Test-Path $absolutePath)) {
        Write-Error "Path not found: $absolutePath"
        return @()
    }

    Write-Verbose "Scanning folder for AL files: $absolutePath"

    # Exclude _Obsolete folders
    $alFiles = Get-ChildItem -Path $absolutePath -Filter '*.al' -Recurse |
    Where-Object { $_.FullName -notmatch '_Obsolete' } |
    ForEach-Object {
        # Convert to repo-relative path with forward slashes
        $_.FullName.Substring($Script:RepoRoot.Length + 1) -replace '\\', '/'
    }

    return $alFiles
}

function Get-RelevantEntities {
    <#
    .SYNOPSIS
        Parses changed AL files to extract entities that need demo data.
    .DESCRIPTION
        Identifies tables, enums, and pages that represent new business entities
        requiring demo data generation.
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string[]]$ChangedFiles
    )

    $entities = @()

    foreach ($file in $ChangedFiles) {
        $fullPath = Join-Path $Script:RepoRoot $file
        if (-not (Test-Path $fullPath)) {
            Write-Warning "File not found: $fullPath"
            continue
        }

        $content = Get-Content -Path $fullPath -Raw
        $fileName = Split-Path -Leaf $file
        # Git returns repo-relative paths like "FashionSource/BE-Fashion.app.source/src/Sales/..."
        # Strip the known prefix to get module-relative path
        $srcPrefix = 'FashionSource/BE-Fashion.app.source/src/'
        $relativePath = $file -replace [regex]::Escape($srcPrefix), ''

        # Determine source module from path
        $sourceModule = ($relativePath -split '[/\\]')[0]
        $demoModule = $Script:ModuleMapping[$sourceModule]
        if (-not $demoModule) {
            Write-Verbose "No demo module mapping for source folder '$sourceModule', skipping: $fileName"
            continue
        }

        # Parse AL object type and name
        $objectMatch = [regex]::Match($content, '(?m)^(table|tableextension|enum|enumextension|page|pageextension|codeunit)\s+(\d+)\s+"([^"]+)"')
        if (-not $objectMatch.Success) {
            Write-Verbose "Could not parse AL object from: $fileName"
            continue
        }

        $objectType = $objectMatch.Groups[1].Value
        $objectId = $objectMatch.Groups[2].Value
        $objectName = $objectMatch.Groups[3].Value

        # Extract namespace
        $nsMatch = [regex]::Match($content, '(?m)^namespace\s+(.+);')
        $namespace = if ($nsMatch.Success) { $nsMatch.Groups[1].Value } else { '' }

        # Only tables and enums typically need demo data
        if ($objectType -notin @('table', 'tableextension', 'enum', 'enumextension')) {
            Write-Verbose "Skipping non-data object: $objectType '$objectName'"
            continue
        }

        # Extract fields for tables (with FlowField detection, Option members, exact types)
        $fields = @()
        if ($objectType -in @('table', 'tableextension')) {
            # Split content by field blocks for detailed parsing
            $fieldBlockPattern = '(?s)field\((\d+);\s*"([^"]+)";\s*([^)]+)\)\s*\{([^}]*)\}'
            $fieldBlockMatches = [regex]::Matches($content, $fieldBlockPattern)
            foreach ($fm in $fieldBlockMatches) {
                $fieldId = $fm.Groups[1].Value
                $fieldName = $fm.Groups[2].Value
                $fieldType = $fm.Groups[3].Value.Trim()
                $fieldBody = $fm.Groups[4].Value

                # Detect FlowFields
                $isFlowField = $fieldBody -match 'FieldClass\s*=\s*FlowField'
                # Detect Editable = false
                $isEditable = -not ($fieldBody -match 'Editable\s*=\s*false')
                # Extract OptionMembers
                $optionMembers = ''
                $enumNamespace = ''
                if ($fieldBody -match 'OptionMembers\s*=\s*([^;]+)') {
                    $optionMembers = $Matches[1].Trim()
                }
                # For Enum fields, resolve enum values from source files
                if ($fieldType -match '^Enum\s+"([^"]+)"' -and -not $optionMembers) {
                    $enumName = $Matches[1]
                    $enumFiles = Get-ChildItem -Path $Script:FashionSourcePath -Recurse -Filter "*.al" |
                    Where-Object { (Get-Content $_.FullName -Raw) -match "enum\s+\d+\s+`"$([regex]::Escape($enumName))`"" } |
                    Select-Object -First 1
                    if ($enumFiles) {
                        $enumContent = Get-Content $enumFiles.FullName -Raw
                        $enumValueMatches = [regex]::Matches($enumContent, 'value\(\d+;\s*"?([^")\r\n]+)"?\)')
                        if ($enumValueMatches.Count -gt 0) {
                            $optionMembers = ($enumValueMatches | ForEach-Object { $_.Groups[1].Value.Trim() }) -join ','
                        }
                        # Extract enum namespace for using directive resolution
                        if ($enumContent -match '^\s*namespace\s+([^\s;]+)') {
                            $enumNamespace = $Matches[1]
                        }
                    }
                }
                # Extract TableRelation
                $tableRelation = ''
                if ($fieldBody -match 'TableRelation\s*=\s*"([^"]+)"') {
                    $tableRelation = $Matches[1]
                }

                $fields += @{
                    Id            = $fieldId
                    Name          = $fieldName
                    Type          = $fieldType
                    IsFlowField   = $isFlowField
                    IsEditable    = $isEditable
                    OptionMembers = $optionMembers
                    TableRelation = $tableRelation
                    EnumNamespace = $enumNamespace
                }
            }

            # Fallback: simple regex for fields without body braces
            if ($fields.Count -eq 0) {
                $simpleFieldMatches = [regex]::Matches($content, 'field\((\d+);\s*"([^"]+)";\s*([^)]+)\)')
                foreach ($fm in $simpleFieldMatches) {
                    $fields += @{
                        Id            = $fm.Groups[1].Value
                        Name          = $fm.Groups[2].Value
                        Type          = $fm.Groups[3].Value.Trim()
                        IsFlowField   = $false
                        IsEditable    = $true
                        OptionMembers = ''
                        TableRelation = ''
                    }
                }
            }
        }

        # Collect all required using namespaces for this entity (own + enum fields)
        $requiredUsings = @()
        if ($namespace) { $requiredUsings += $namespace }
        foreach ($f in $fields) {
            if ($f.EnumNamespace -and $f.EnumNamespace -ne $namespace) {
                $requiredUsings += $f.EnumNamespace
            }
        }
        $requiredUsings = $requiredUsings | Sort-Object -Unique

        $entities += @{
            File           = $file
            FileName       = $fileName
            ObjectType     = $objectType
            ObjectId       = $objectId
            ObjectName     = $objectName
            Namespace      = $namespace
            DemoModule     = $demoModule
            SourceModule   = $sourceModule
            Fields         = $fields
            RequiredUsings = $requiredUsings
        }
    }

    return $entities
}

function Test-DemoDataExists {
    <#
    .SYNOPSIS
        Checks if demo data already exists for a given entity.
        Returns $true if entity is already covered or does not need dedicated demo data.
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [hashtable]$Entity
    )

    # Enums and enum extensions never need their own demo data codeunit
    if ($Entity.ObjectType -in @('enum', 'enumextension')) {
        return $true
    }

    # Table extensions don't need their own demo data - they extend existing tables
    if ($Entity.ObjectType -eq 'tableextension') {
        return $true
    }

    # Cue tables don't need demo data; Setup tables DO (in 1-Setup phase)
    $skipPatterns = @('Cue', 'Salesp/Purchaser', 'Us. Setup')
    foreach ($pattern in $skipPatterns) {
        if ($Entity.ObjectName -like "*$pattern*") {
            return $true
        }
    }

    $modulePath = Join-Path $OutputPath $Entity.DemoModule
    if (-not (Test-Path $modulePath)) {
        return $false
    }

    # Search for existing demo CUs referencing this entity (exact name or parent table name)
    $searchNames = @($Entity.ObjectName)
    # For child tables (Ln, Line, Entry), also check if parent table has demo data
    # e.g. "Process Chain Ln" is covered if "Process Chain" has coverage
    $parentName = $Entity.ObjectName -replace '\s+(Ln|Line|Entry|Hdr Tp As|Tp As)$', ''
    if ($parentName -ne $Entity.ObjectName) {
        $searchNames += $parentName
    }

    $alFiles = Get-ChildItem -Path $modulePath -Filter "*.al" -Recurse
    foreach ($name in $searchNames) {
        # Match against tabledata permissions to confirm the CU actually inserts
        # records for this table, not just references it for lookups.
        $tabledataPattern = 'tabledata\s+"' + [regex]::Escape($name) + '"\s*='
        $existingFiles = $alFiles | Where-Object { (Get-Content $_.FullName -Raw) -match $tabledataPattern }
        if ($existingFiles.Count -gt 0) {
            return $true
        }
    }

    return $false
}

function Get-ExistingDemoExamples {
    <#
    .SYNOPSIS
        Collects existing demo code examples from target modules for context.
    #>
    [CmdletBinding()]
    param(
        [string[]]$Modules
    )

    $examples = ''
    foreach ($mod in $Modules) {
        $modPath = Join-Path $OutputPath $mod
        if (-not (Test-Path $modPath)) { continue }

        # Get the Start/Impl codeunit to show module registration pattern
        $implFile = Get-ChildItem -Path $modPath -Filter "*Impl*.al" -Recurse | Select-Object -First 1
        if ($implFile) {
            $implContent = Get-Content $implFile.FullName -Raw
            $examples += "`n### Existing Module Impl ($mod):`n``````al`n$implContent`n```````n"
        }

        # Get a Label codeunit if one exists
        $labelFile = Get-ChildItem -Path $modPath -Filter "*Label*.al" -Recurse | Select-Object -First 1
        if ($labelFile) {
            $labelContent = Get-Content $labelFile.FullName -Raw
            # Truncate if very long
            if ($labelContent.Length -gt 3000) {
                $labelContent = $labelContent.Substring(0, 3000) + "`n// ... truncated"
            }
            $examples += "`n### Existing Labels ($mod):`n``````al`n$labelContent`n```````n"
        }
    }

    return $examples
}

function Get-FreeCodeunitIds {
    <#
    .SYNOPSIS
        Finds free codeunit IDs in the demo app's ID ranges.
    #>
    [CmdletBinding()]
    param(
        [int]$Count = 10
    )

    # Read ID ranges from app.json
    $appJsonPath = Join-Path $Script:DemoAppPath 'app.json'
    $appJson = Get-Content $appJsonPath -Raw | ConvertFrom-Json
    $idRanges = $appJson.idRanges

    # Scan all existing codeunit IDs in demo app
    $usedIds = @()
    Get-ChildItem -Path $Script:DemoSrcPath -Filter '*.al' -Recurse | ForEach-Object {
        $fileContent = Get-Content $_.FullName -Raw
        if ($fileContent -match 'codeunit\s+(\d+)\s') {
            $usedIds += [int]$Matches[1]
        }
    }
    $usedIds = $usedIds | Sort-Object -Unique

    # Find free IDs across all ranges
    $freeIds = @()
    foreach ($range in $idRanges) {
        for ($id = [int]$range.from; $id -le [int]$range.to; $id++) {
            if ($id -notin $usedIds) {
                $freeIds += $id
                if ($freeIds.Count -ge $Count) { break }
            }
        }
        if ($freeIds.Count -ge $Count) { break }
    }

    return $freeIds
}

function New-DemoDataPrompt {
    <#
    .SYNOPSIS
        Generates the prompt for the AI agent to create demo data.
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [hashtable[]]$Entities
    )

    $skillContent = ''
    if (Test-Path $Script:SkillPath) {
        $skillContent = Get-Content -Path $Script:SkillPath -Raw
    }

    # Group entities by module
    $byModule = $Entities | Group-Object { $_.DemoModule }

    # Collect existing demo patterns from the target module(s)
    $existingExamples = Get-ExistingDemoExamples -Modules ($byModule | ForEach-Object { $_.Name })

    # Find free codeunit IDs (enough for expected output)
    $freeIds = Get-FreeCodeunitIds -Count 10

    $prompt = @"
You are the Auto-DemoData Agent for the BE-terna Fashion Demo app.
Your job is to produce COMPILABLE AL codeunits that need ZERO manual edits.

## SKILL Reference
$skillContent

## CRITICAL RULES (non-negotiable)

### Architecture
- Codeunit IDs: Use ONLY the IDs listed in "Available Codeunit IDs" section below. They are guaranteed free.
- namespace: BeTerna.Fashion.Demo.<Module>
- You MUST add "using" directives for ALL namespaces of referenced tables/enums (see "Required Using Directives" section below)
- Using directives MUST be sorted alphabetically
- Access = Internal on every codeunit
- Permissions = tabledata "Table Name" = ri (read + insert ONLY — demo data never modifies/deletes)
- Subfolder names use HYPHENS: 1-Setup, 2-MasterData, 3-Transactional (NEVER underscores)
- Do NOT generate a Module Impl codeunit - it already exists

### Variable Declarations
- Only declare variables that are actually USED in the code body
- Do NOT declare a Labels codeunit variable unless you call methods on it
- Order variables by type: Record, Report, Codeunit, XmlPort, Page, Query, then scalar types
- Within the same type, sort alphabetically by variable name

### Labels Codeunit
- Only generate Label variables and getter procedures that are ACTUALLY CALLED from other generated codeunits
- ALL Label variables MUST have Locked = true (they are internal tokens, not user-facing)
- Locked labels MUST use the 'Tok' suffix (e.g. ProcessChainDocNosTok), NEVER 'Lbl'
- Only non-Locked labels (user-facing descriptions) use the 'Lbl' suffix
- Do NOT generate Tok/Lbl pairs "just in case" — only what is referenced

### Insert Calls
- Use Insert(true) for master/transactional data (triggers handle No. Series etc.)
- Use Insert(false) for setup tables (no trigger logic needed for demo data)

### Data Completeness
- EVERY table listed in the "Entities to Process" section MUST have at least one record inserted
- If Table B references Table A (via foreign key), you MUST create Table A data FIRST
- Every Code/No. referenced in a lookup MUST exist (either created by you or pre-existing)
- Do NOT look up external records (e.g. Base Calendar, No. Series) that may not exist in the demo company. Leave optional FK fields empty rather than erroring on missing data.
- Create ALL required master data (Tasks, Templates) before referencing them in headers/lines
- A Template Header is useless without Template Lines - always create BOTH
- A Document Header is useless without Document Lines - always create BOTH
- Every table declared in Permissions MUST actually be used (insert records into it)
- Fields marked [FLOWFIELD-DO NOT WRITE] MUST NEVER be assigned - they are calculated
- Fields marked [NOT EDITABLE] should generally NOT be assigned unless you know why
- Fields with [Options: X,Y,Z] are OPTION fields - assign with Rec."Field" := Rec."Field"::X
- Token/Code values in Labels MUST fit the field length (e.g. Code[10] means max 10 chars!)
- Description field lengths from the table definition are authoritative (e.g. Text[30] = max 30 chars)

### AL Syntax
- DateFormula fields: ALWAYS use Evaluate(). Example:
  var DurationFormula: DateFormula;
  Evaluate(DurationFormula, '<1W>');
  Rec.Duration := DurationFormula;
- NEVER assign a text literal directly to a DateFormula field
- Each procedure that creates a record should return its primary key
- Use if-not-Get pattern for idempotency:
  if not Rec.Get('CODE') then begin ... Insert() end;
- Use Labels (Locked = true, suffix 'Tok') for all Code/Token values
- Do NOT use List literals (e.g. [val1, val2]) or "foreach var" - use explicit procedure calls instead
- Option/Enum fields: assign with Rec."Field" := Rec."Field"::OptionValue (NOT integer values)
- For Enum fields: ONLY use enum values listed in the [Options: ...] marker - do NOT invent values
- For Option-typed parameters in procedures: use the Option type (not Enum) since the source table defines it as Option
- Codeunit names MUST be 30 characters or fewer (AL compiler limit AL0305)

### Output Format
- NO markdown code fences (no triple backticks)
- Raw AL code only
- One file per ---FILE: ... --- block

## Existing Code Patterns (from this repo)

### Pattern 1: Setup with No Series
```
namespace BeTerna.Fashion.Demo.MerchandiseMgt;
using BeTerna.Fashion.Demo.Core;
using Microsoft.Foundation.NoSeries;

codeunit 5240888 "Create Merchandise No Series"
{
    Access = Internal;
    var
        NoSeries: Record "No. Series";
        CreateCoreNoSeries: Codeunit "Create Core No Series";
        MerchandiseLabels: Codeunit "Merchandise Labels";

    trigger OnRun()
    begin
        CreateItemRequestNoSeries();
    end;

    procedure CreateItemRequestNoSeries(): Code[20]
    begin
        Clear(NoSeries);
        if NoSeries.Get(MerchandiseLabels.GetItemRequestsTok()) then
            exit(NoSeries.Code);
        CreateCoreNoSeries.CreateNoSeriesCode(NoSeries, MerchandiseLabels.GetItemRequestsTok(), MerchandiseLabels.GetItemRequestsTok(), true, false, 'IR0001', 'IR9999');
        exit(NoSeries.Code);
    end;
}
```

### Pattern 2: DateFormula Usage
```
local procedure CreateBatchSetupDaily()
var
    BatSetup: Record "BET FN Picking Prpsl Bat Setup";
    ShipmentDateFormula: DateFormula;
begin
    if BatSetup.Get(Labels.GetBatchDailyTok()) then
        exit;
    Evaluate(ShipmentDateFormula, '<7D>');
    BatSetup.Init();
    BatSetup.Code := Labels.GetBatchDailyTok();
    BatSetup."Shipment Date Formula" := ShipmentDateFormula;
    BatSetup.Insert(true);
end;
```

### Pattern 3: Label Codeunit (Tokens + Descriptions)
```
namespace BeTerna.Fashion.Demo.MerchandiseMgt;

codeunit XXXXXXX "Process Chain Labels"
{
    SingleInstance = true;
    Access = Internal;
    var
        DesignApprovalTok: Label 'DESIGN', Locked = true, MaxLength = 10;
        DesignApprovalLbl: Label 'Design Approval', MaxLength = 80;

    procedure GetDesignApprovalTok(): Code[10]
    begin
        exit(DesignApprovalTok);
    end;

    procedure GetDesignApprovalLbl(): Text[80]
    begin
        exit(DesignApprovalLbl);
    end;
}
```

$existingExamples

## Available Codeunit IDs (use these, they are FREE and not taken)
$($freeIds -join ', ')

## Entities to Process

"@

    foreach ($group in $byModule) {
        $prompt += "`n### Module: $($group.Name)`n"
        foreach ($entity in $group.Group) {
            $prompt += @"

#### $($entity.ObjectType) "$($entity.ObjectName)" (ID: $($entity.ObjectId))
- Source: $($entity.File)
- Namespace: $($entity.Namespace)

"@
            # Output required using directives for this entity
            if ($entity.RequiredUsings -and $entity.RequiredUsings.Count -gt 0) {
                $prompt += "- Required usings for this table: ``$($entity.RequiredUsings -join '``, ``')```n"
            }

            if ($entity.Fields.Count -gt 0) {
                $prompt += "- Fields (WRITABLE unless marked):`n"
                foreach ($f in $entity.Fields) {
                    $markers = @()
                    if ($f.IsFlowField) { $markers += 'FLOWFIELD-DO NOT WRITE' }
                    if (-not $f.IsEditable) { $markers += 'NOT EDITABLE' }
                    if ($f.OptionMembers) { $markers += "Options: $($f.OptionMembers)" }
                    if ($f.TableRelation) { $markers += "→ $($f.TableRelation)" }
                    $markerStr = if ($markers.Count -gt 0) { " [$($markers -join '; ')]" } else { '' }
                    $prompt += "  - `"$($f.Name)`" ($($f.Type))$markerStr`n"
                }
            }
        }
    }

    # Collect using directives per-entity so the AI only adds what's needed per file
    $prompt += "`n## Using Directives Rule`n"
    $prompt += "Each codeunit MUST include ONLY the ``using`` directives for namespaces it actually references (i.e. tables/enums it declares in ``var`` or ``Permissions``).`n"
    $prompt += "Do NOT blindly copy all namespaces into every file. The namespace is listed per entity above — use it to determine which ``using`` is needed.`n"
    $prompt += "Also add ``using Microsoft.Foundation.Calendar;`` if you reference Base Calendar.`n"

    # Build explicit expected output file list
    $expectedFiles = @()
    $Script:ExpectedFiles = $null
    $tableEntities = $Entities | Where-Object { $_.ObjectType -eq 'table' }
    $setupTables = @()
    $masterTables = @()
    $transactionalTables = @()

    foreach ($tbl in $tableEntities) {
        # Setup tables go to 1-Setup
        if ($tbl.ObjectName -match 'Setup$') {
            $setupTables += $tbl
            continue
        }
        # Check if it has FK references to other new tables -> transactional
        $hasFKToNewTable = $false
        if ($tbl.Fields) {
            foreach ($f in $tbl.Fields) {
                if ($f.TableRelation) {
                    $refTable = $f.TableRelation -replace '"', '' -replace '\s*where\s*\(.*', ''
                    if ($tableEntities | Where-Object { $_.ObjectName -eq $refTable }) {
                        $hasFKToNewTable = $true
                        break
                    }
                }
            }
        }
        # Tables ending in "Ln" or "Line" with a header reference are transactional
        if ($hasFKToNewTable -or $tbl.ObjectName -match '\bLn$|\bLine$') {
            $transactionalTables += $tbl
        }
        else {
            $masterTables += $tbl
        }
    }

    $prompt += "`n## Required Output — MANDATORY File List`n"
    $prompt += "You MUST generate EXACTLY these files (no more, no less):`n`n"

    foreach ($group in ($Entities | Group-Object { $_.DemoModule })) {
        $moduleName = $group.Name
        $moduleTables = $group.Group | Where-Object { $_.ObjectType -eq 'table' }
        if ($moduleTables.Count -eq 0) { continue }

        # 1. Labels file
        $labelFileName = ($moduleTables[0].ObjectName -replace '\s*(Hdr|Ln|Line|Header|Template|Templ|Setup).*', '') -replace '\s+', ''
        $expectedFiles += "$moduleName/Label/${labelFileName}Labels.Codeunit.al"
        $prompt += "1. ``$moduleName/Label/${labelFileName}Labels.Codeunit.al`` — Labels for ALL tables in this module`n"

        $fileIdx = 2

        # 1b. Setup files
        $setupInModule = $setupTables | Where-Object { $_.DemoModule -eq $moduleName }
        if ($setupInModule.Count -gt 0) {
            # Find module's own NoSeries codeunit name
            $noSeriesPath = Join-Path $OutputPath $moduleName "1-Setup"
            $noSeriesFile = Get-ChildItem -Path $noSeriesPath -Filter "*NoSeries*.Codeunit.al" -ErrorAction SilentlyContinue | Select-Object -First 1
            if (-not $noSeriesFile) {
                $noSeriesFile = Get-ChildItem -Path $noSeriesPath -Filter "*No*Series*.Codeunit.al" -ErrorAction SilentlyContinue | Select-Object -First 1
            }
            $noSeriesCUName = $null
            if ($noSeriesFile) {
                $nsContent = Get-Content -Path $noSeriesFile.FullName -Raw -Encoding utf8
                $nsMatch = [regex]::Match($nsContent, '(?m)^codeunit\s+\d+\s+"([^"]+)"')
                if ($nsMatch.Success) { $noSeriesCUName = $nsMatch.Groups[1].Value }
            }
        }
        foreach ($st in $setupInModule) {
            $fileName = "Create" + ($st.ObjectName -replace '\s+', '')
            $expectedFiles += "$moduleName/1-Setup/$fileName.Codeunit.al"
            $noSeriesHint = if ($noSeriesCUName) { " Use ``$noSeriesCUName`` for No. Series creation (NOT ``Create Core No Series``)." } else { "" }
            $prompt += "$fileIdx. ``$moduleName/1-Setup/$fileName.Codeunit.al`` — Create setup record for table ``$($st.ObjectName)`` (use Insert(false)).$noSeriesHint`n"
            $fileIdx++
        }

        # 2. Master data files
        $masterInModule = $masterTables | Where-Object { $_.DemoModule -eq $moduleName }
        foreach ($mt in $masterInModule) {
            $fileName = "Create" + ($mt.ObjectName -replace '\s+', '')
            # Combine header+lines
            $matchingLines = $transactionalTables | Where-Object { $_.DemoModule -eq $moduleName -and $_.ObjectName -match "^$([regex]::Escape($mt.ObjectName))\s*(Ln|Line)" }
            if ($matchingLines) {
                foreach ($ml in $matchingLines) { $transactionalTables = $transactionalTables | Where-Object { $_ -ne $ml } }
            }
            $expectedFiles += "$moduleName/2-MasterData/$fileName.Codeunit.al"
            $prompt += "$fileIdx. ``$moduleName/2-MasterData/$fileName.Codeunit.al`` — Create records for table ``$($mt.ObjectName)``"
            if ($matchingLines) { $prompt += " (include lines: $($matchingLines.ObjectName -join ', '))" }
            $prompt += "`n"
            $fileIdx++
        }

        # 3. Transactional files
        $transInModule = $transactionalTables | Where-Object { $_.DemoModule -eq $moduleName }
        # Group headers with their lines
        $processedTrans = @{}
        foreach ($tt in $transInModule) {
            if ($processedTrans.ContainsKey($tt.ObjectName)) { continue }
            $baseName = $tt.ObjectName -replace '\s*(Ln|Line)$', ''
            $headerMatch = $transInModule | Where-Object { $_.ObjectName -eq $baseName -or $_.ObjectName -eq "$baseName Hdr" -or $_.ObjectName -eq "$baseName Header" } | Select-Object -First 1
            $lineMatch = $transInModule | Where-Object { $_.ObjectName -match "^$([regex]::Escape($baseName))\s*(Ln|Line)$" } | Select-Object -First 1

            if ($headerMatch -and $lineMatch) {
                $fileName = "Create" + ($baseName -replace '\s+', '')
                $expectedFiles += "$moduleName/3-Transactional/$fileName.Codeunit.al"
                $prompt += "$fileIdx. ``$moduleName/3-Transactional/$fileName.Codeunit.al`` — Create records for ``$($headerMatch.ObjectName)`` AND ``$($lineMatch.ObjectName)```n"
                $processedTrans[$headerMatch.ObjectName] = $true
                $processedTrans[$lineMatch.ObjectName] = $true
            }
            else {
                $fileName = "Create" + ($tt.ObjectName -replace '\s+', '')
                $expectedFiles += "$moduleName/3-Transactional/$fileName.Codeunit.al"
                $prompt += "$fileIdx. ``$moduleName/3-Transactional/$fileName.Codeunit.al`` — Create records for table ``$($tt.ObjectName)```n"
                $processedTrans[$tt.ObjectName] = $true
            }
            $fileIdx++
        }
    }

    $prompt += "`nDo NOT skip any file from this list. Do NOT combine files beyond what is specified above.`n"
    $prompt += "Do NOT generate files for enum extensions, table extensions, or cue tables.`n"

    $prompt += @"

## File Structure Rules

1. **Labels Codeunit** (<Module>/Label/<EntityGroup>Labels.Codeunit.al)
   - All token codes (Code[x] Label, Locked=true, MaxLength matching field length) and description labels
   - Getter procedures returning the correct AL types (Code[x], Text[y])

2. **Setup Codeunits** (<Module>/1-Setup/Create<EntityName>.Codeunit.al)
   - One codeunit per Setup table
   - Use Insert(false) — setup records are NOT validated on insert
   - Pattern: Get() -> exit if exists, else Init() + assign fields + Insert(false)
   - For "No. Series" fields (field name ends with "Nos" or "Document Nos" with TableRelation to "No. Series"):
     call the module's OWN NoSeries codeunit (e.g. "Create Merchandise No Series", NOT "Create Core No Series")
     The module NoSeries codeunit exposes a procedure that creates/returns the series Code[20]
   - NEVER reference "Create Core No Series" directly — it is Access = Internal to another module
   - Permissions = tabledata "<SetupTable>" = ri

3. **Master Data Codeunits** (<Module>/2-MasterData/Create<EntityName>.Codeunit.al)
   - One codeunit per master data table (tables without foreign keys to other new tables)
   - Create 3 individual demo records per table — each with its own dedicated local procedure (e.g. CreateRecord1(), CreateRecord2(), CreateRecord3()) called from OnRun. Do NOT use loops or variables like "for i := 1 to N".
   - Must be created BEFORE any transactional data that references them

4. **Transactional Data Codeunits** (<Module>/3-Transactional/Create<EntityName>.Codeunit.al)
   - One codeunit per transactional/document table (tables with FK to master data)
   - Create 3 individual demo records per table — each with its own dedicated local procedure. Do NOT use loops. For header/line tables, create matching line records inside the header procedure.
   - Reference master data created in step 2

## Output Format
---FILE: <ModuleName>/<Subfolder>/<FileName>.Codeunit.al---
<raw AL code - NO code fences>
---END FILE---
"@

    $Script:ExpectedFiles = $expectedFiles
    return $prompt
}

function Invoke-DemoDataGeneration {
    <#
    .SYNOPSIS
        Main orchestration function for demo data generation.
    #>
    [CmdletBinding()]
    param()

    Write-Host "=== Auto-DemoData Agent ===" -ForegroundColor Cyan
    Write-Host "Repository root: $Script:RepoRoot"
    Write-Host "Fashion source: $Script:FashionSourcePath"
    Write-Host "Demo output: $OutputPath"
    if ($Path) {
        Write-Host "Mode: Path scan ($Path)" -ForegroundColor Cyan
    }
    else {
        Write-Host "Mode: Git diff vs $BaseBranch" -ForegroundColor Cyan
    }
    Write-Host ""

    # Step 1: Detect files (either from git diff or folder scan)
    Write-Host "[1/5] Detecting AL files..." -ForegroundColor Yellow
    if ($Path) {
        $changedFiles = Get-ALFilesFromPath -ScanPath $Path
    }
    else {
        $changedFiles = Get-ChangedALFiles
    }
    if (-not $changedFiles -or $changedFiles.Count -eq 0) {
        Write-Host "No changed AL files detected. Nothing to do." -ForegroundColor Green
        return @{ Status = 'NoOp'; Message = 'No changed AL files detected.' }
    }
    Write-Host "  Found $($changedFiles.Count) changed AL file(s)." -ForegroundColor Gray

    # Step 2: Parse entities
    Write-Host "[2/5] Analyzing entities..." -ForegroundColor Yellow
    $entities = Get-RelevantEntities -ChangedFiles $changedFiles
    if (-not $entities -or $entities.Count -eq 0) {
        Write-Host "No relevant data entities found in changes. Nothing to do." -ForegroundColor Green
        return @{ Status = 'NoOp'; Message = 'No relevant data entities in changed files.' }
    }
    Write-Host "  Found $($entities.Count) relevant entit(y/ies)." -ForegroundColor Gray

    # Step 3: Filter already-covered entities
    Write-Host "[3/5] Checking existing demo data coverage..." -ForegroundColor Yellow
    $newEntities = @()
    foreach ($entity in $entities) {
        if (-not (Test-DemoDataExists -Entity $entity)) {
            $newEntities += $entity
            Write-Host "  NEW: [$($entity.DemoModule)] $($entity.ObjectType) '$($entity.ObjectName)'" -ForegroundColor White
        }
        else {
            Write-Host "  EXISTS: [$($entity.DemoModule)] $($entity.ObjectType) '$($entity.ObjectName)'" -ForegroundColor DarkGray
        }
    }

    if ($newEntities.Count -eq 0) {
        Write-Host "All entities already have demo data coverage. Nothing to do." -ForegroundColor Green
        return @{ Status = 'NoOp'; Message = 'All entities already covered by existing demo data.' }
    }

    # Step 4: Generate prompt for AI agent
    Write-Host "[4/5] Generating agent prompt..." -ForegroundColor Yellow
    $prompt = New-DemoDataPrompt -Entities $newEntities

    $promptOutputDir = Join-Path $Script:RepoRoot '.github' 'prompts'
    if (-not (Test-Path $promptOutputDir)) {
        New-Item -ItemType Directory -Path $promptOutputDir -Force | Out-Null
    }
    $promptOutputPath = Join-Path $promptOutputDir 'demodata-agent-prompt.md'
    $prompt | Set-Content -Path $promptOutputPath -Encoding utf8
    Write-Host "  Prompt written to: $promptOutputPath" -ForegroundColor Gray

    if ($DryRun) {
        Write-Host ""
        Write-Host "[DRY RUN] Would generate demo data for $($newEntities.Count) entit(y/ies)." -ForegroundColor Magenta
        Write-Host "  Prompt saved to: $promptOutputPath" -ForegroundColor Magenta
        return @{
            Status   = 'DryRun'
            Entities = $newEntities
            Prompt   = $promptOutputPath
        }
    }

    # Step 5: Invoke AI agent (in CI this calls GitHub Copilot / LLM API)
    Write-Host "[5/5] Invoking AI agent for demo data generation..." -ForegroundColor Yellow
    $result = Invoke-AIAgent -Prompt $prompt -Entities $newEntities

    return $result
}

function Invoke-AIAgent {
    <#
    .SYNOPSIS
        Calls the AI agent to generate demo data. 
        In CI, this uses the GitHub Copilot API. Locally, outputs the prompt for manual use.
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$Prompt,

        [Parameter(Mandatory)]
        [hashtable[]]$Entities
    )

    # Check if running in CI with API access
    $apiToken = $env:GITHUB_TOKEN
    # GitHub Models API - free for GitHub Actions with GITHUB_TOKEN
    $defaultEndpoint = 'https://models.inference.ai.azure.com/chat/completions'
    $copilotEndpoint = if ($env:COPILOT_API_ENDPOINT) { $env:COPILOT_API_ENDPOINT } else { $defaultEndpoint }

    if ($apiToken) {
        Write-Host "  Using GitHub Models API: $copilotEndpoint" -ForegroundColor Gray
        
        $headers = @{
            'Authorization' = "Bearer $apiToken"
            'Content-Type'  = 'application/json'
            'Accept'        = 'application/json'
        }

        $body = @{
            messages    = @(
                @{ role = 'system'; content = 'You are the Auto-DemoData Agent. Generate AL codeunit files for Business Central demo data. Return ONLY the file blocks in the specified format, no explanations.' }
                @{ role = 'user'; content = $Prompt }
            )
            model       = 'gpt-4o'
            temperature = 0.2
            max_tokens  = 16384
        } | ConvertTo-Json -Depth 10

        try {
            $response = Invoke-RestMethod -Uri $copilotEndpoint -Method Post -Headers $headers -Body $body -TimeoutSec 120
            $generatedContent = $response.choices[0].message.content
        }
        catch {
            Write-Error "AI Agent API call failed: $_"
            return @{ Status = 'Error'; Message = $_.Exception.Message }
        }

        try {
            # Parse and write generated files
            $filesWritten = Write-GeneratedFiles -Content $generatedContent

            # Check if output was truncated (missing files) and do continuation calls
            $expectedFiles = $Script:ExpectedFiles
            $writtenFileNames = $filesWritten | ForEach-Object { Split-Path -Leaf $_ }
            $missingFiles = $expectedFiles | Where-Object { (Split-Path -Leaf $_) -notin $writtenFileNames }

            $maxContinuations = 3
            $continuationCount = 0
            while ($missingFiles.Count -gt 0 -and $continuationCount -lt $maxContinuations) {
                $continuationCount++
                Write-Host "  Output truncated - $($missingFiles.Count) file(s) missing. Continuation call $continuationCount..." -ForegroundColor Yellow

                $missingList = ($missingFiles | ForEach-Object { "- ``$_``" }) -join "`n"
                $continuationPrompt = @"
You previously generated demo data files but the output was truncated. Generate ONLY the following remaining files that were NOT yet produced:

$missingList

Use the same conventions, namespaces, Labels codeunit references, and patterns as before. Each file must be wrapped in ---FILE: <path>--- and ---END FILE--- markers.
The Labels codeunit for this module is already generated. Reference it for any Tok/Lbl values.

$Prompt
"@
                $contBody = @{
                    messages    = @(
                        @{ role = 'system'; content = 'You are the Auto-DemoData Agent. Generate AL codeunit files for Business Central demo data. Return ONLY the file blocks in the specified format, no explanations.' }
                        @{ role = 'user'; content = $continuationPrompt }
                    )
                    model       = 'gpt-4o'
                    temperature = 0.2
                    max_tokens  = 16384
                } | ConvertTo-Json -Depth 10

                try {
                    $contResponse = Invoke-RestMethod -Uri $copilotEndpoint -Method Post -Headers $headers -Body $contBody -TimeoutSec 120
                    $contContent = $contResponse.choices[0].message.content
                    $contFiles = Write-GeneratedFiles -Content $contContent
                    $filesWritten += $contFiles
                }
                catch {
                    Write-Warning "Continuation call $continuationCount failed: $_"
                    break
                }

                $writtenFileNames = $filesWritten | ForEach-Object { Split-Path -Leaf $_ }
                $missingFiles = $expectedFiles | Where-Object { (Split-Path -Leaf $_) -notin $writtenFileNames }
            }

            if ($missingFiles.Count -gt 0) {
                Write-Warning "Still missing $($missingFiles.Count) file(s) after $continuationCount continuation(s): $($missingFiles -join ', ')"
            }

            # Post-process: deterministic repairs for common AI mistakes
            Repair-GeneratedFiles -FilesWritten $filesWritten -Entities $Entities

            # Update module dependencies (Impl, PermissionSet, NoSeries)
            Update-ModuleDependencies -FilesWritten $filesWritten -Entities $Entities
            
            return @{
                Status       = 'Generated'
                FilesWritten = $filesWritten
                Entities     = $Entities
            }
        }
        catch {
            Write-Error "Post-processing failed: $_"
            Write-Host "  Stack trace: $($_.ScriptStackTrace)" -ForegroundColor Red
            return @{ Status = 'Error'; Message = $_.Exception.Message; FilesWritten = $filesWritten }
        }
    }
    else {
        Write-Host "  No GITHUB_TOKEN set. Prompt saved for manual agent invocation." -ForegroundColor Yellow
        Write-Host "  Set GITHUB_TOKEN env var or use GitHub Copilot Chat with /auto-demodata skill." -ForegroundColor Yellow
        return @{
            Status   = 'PromptReady'
            Entities = $Entities
            Message  = 'Prompt generated. Set GITHUB_TOKEN for automated generation, or use /auto-demodata in Copilot Chat.'
        }
    }
}

function Write-GeneratedFiles {
    <#
    .SYNOPSIS
        Parses AI-generated output and writes files to the demo app.
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string]$Content
    )

    $filesWritten = @()
    $filePattern = '(?s)---FILE:\s*(.+?)---\r?\n(.+?)---END FILE---'
    $fileBlockMatches = [regex]::Matches($Content, $filePattern)

    foreach ($m in $fileBlockMatches) {
        $relativePath = $m.Groups[1].Value.Trim()
        $fileContent = $m.Groups[2].Value.TrimEnd()

        # Strip leading "src/" if present (OutputPath already points to src/)
        $relativePath = $relativePath -replace '^src/', ''

        # Strip code fences (```al ... ```)
        $fileContent = $fileContent -replace '(?m)^```al\s*\r?\n', ''
        $fileContent = $fileContent -replace '(?m)^```\s*$', ''
        $fileContent = $fileContent.Trim()

        $targetPath = Join-Path $OutputPath $relativePath
        $targetDir = Split-Path -Parent $targetPath

        if (-not (Test-Path $targetDir)) {
            New-Item -ItemType Directory -Path $targetDir -Force | Out-Null
        }

        if (Test-Path $targetPath) {
            Write-Host "  SKIP (exists): $relativePath" -ForegroundColor DarkGray
            continue
        }

        $fileContent | Set-Content -Path $targetPath -Encoding utf8 -NoNewline
        $filesWritten += $targetPath
        Write-Host "  Created: $relativePath" -ForegroundColor Green
    }

    if ($filesWritten.Count -eq 0) {
        Write-Warning "No files were parsed from AI output. Check the response format."
    }

    return $filesWritten
}

function Repair-GeneratedFiles {
    <#
    .SYNOPSIS
        Deterministic post-processing to fix common AI code-generation issues:
        1. Inject missing 'using' directives
        2. Sort 'using' directives alphabetically (AA0477)
        3. Fix permission levels RIMD → ri (AC0032 - demo data only inserts)
        4. Remove unused variable declarations (AA0137)
        5. Sort variable declarations by type (AA0021: Record before Codeunit)
        6. Warn on Option parameters (LC0088 - must be restructured, no pragma)
        7. Fix Insert() → Insert(false) (LC0040)
        8. Add Locked = true to all Label variables (LC0091)
        9. Rename Locked labels from Lbl → Tok suffix (AC0021)
        9b. Cross-file Tok rename for callers
        10. Remove unused procedures from Labels codeunit (LC0052)
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string[]]$FilesWritten,

        [Parameter(Mandatory)]
        [hashtable[]]$Entities
    )

    # --- Step 0: Fix duplicate object IDs ---
    # Scan existing demo app for all used codeunit IDs, then reassign duplicates
    $demoSrcPath = $OutputPath
    $existingIds = @{}
    Get-ChildItem -Path $demoSrcPath -Filter "*.al" -Recurse | Where-Object { $_.FullName -notin $FilesWritten } | ForEach-Object {
        $fc = Get-Content $_.FullName -Raw
        if ($fc -match '(?m)^(codeunit|table|enum|page|permissionset)\s+(\d+)\s+') {
            $existingIds[[int]$Matches[2]] = $true
        }
    }
    # Allowed ID ranges from app.json (find free slots within these)
    $appJsonPath = Join-Path (Split-Path $demoSrcPath -Parent) "app.json"
    $idRanges = @()
    if (Test-Path $appJsonPath) {
        $appJson = Get-Content $appJsonPath -Raw | ConvertFrom-Json
        foreach ($r in $appJson.idRanges) {
            $idRanges += @{ From = [int]$r.from; To = [int]$r.to }
        }
    }
    if ($idRanges.Count -eq 0) {
        $idRanges = @(
            @{ From = 5240882; To = 5240981 },
            @{ From = 5399150; To = 5399199 },
            @{ From = 5594401; To = 5594500 }
        )
    }
    # Build list of all free IDs across ranges
    $freeIds = [System.Collections.Generic.Queue[int]]::new()
    foreach ($range in $idRanges) {
        for ($i = $range.From; $i -le $range.To; $i++) {
            if (-not $existingIds.ContainsKey($i)) { $freeIds.Enqueue($i) }
        }
    }

    # Also collect IDs from the generated files themselves to avoid internal duplicates
    $generatedIds = @{}
    foreach ($filePath in $FilesWritten) {
        if (-not (Test-Path $filePath)) { continue }
        $fc = Get-Content -Path $filePath -Raw
        if ($fc -match '(?m)^(codeunit|table|enum|page|permissionset)\s+(\d+)\s+') {
            $id = [int]$Matches[2]
            if ($existingIds.ContainsKey($id) -or $generatedIds.ContainsKey($id)) {
                # Get next free ID from the valid ranges
                while ($freeIds.Count -gt 0 -and ($generatedIds.ContainsKey($freeIds.Peek()) -or $existingIds.ContainsKey($freeIds.Peek()))) { $null = $freeIds.Dequeue() }
                if ($freeIds.Count -eq 0) { Write-Warning "No free IDs available in allowed ranges!"; continue }
                $nextId = $freeIds.Dequeue()
                $fc = $fc -replace "(?m)^((codeunit|table|enum|page|permissionset)\s+)$id(\s+)", "`${1}$nextId`${3}"
                $fc | Set-Content -Path $filePath -Encoding utf8 -NoNewline
                $existingIds[$nextId] = $true
                $generatedIds[$nextId] = $true
                Write-Host "  FIXED: $(Split-Path -Leaf $filePath) [ID $id -> $nextId (duplicate)]" -ForegroundColor Cyan
            }
            else {
                $existingIds[$id] = $true
                $generatedIds[$id] = $true
            }
        }
    }

    foreach ($filePath in $FilesWritten) {
        if (-not (Test-Path $filePath)) { continue }
        $content = Get-Content -Path $filePath -Raw
        $lines = @(Get-Content -Path $filePath)
        $modified = $false
        $fixes = @()

        # --- 1. Inject missing usings ---
        $referencedEntities = @()
        foreach ($entity in $Entities) {
            if ($entity.ObjectType -ne 'table') { continue }
            $escapedName = [regex]::Escape($entity.ObjectName)
            if ($content -match "tabledata\s+`"$escapedName`"" -or $content -match "Record\s+`"$escapedName`"") {
                $referencedEntities += $entity
            }
        }

        $requiredNamespaces = @()
        foreach ($entity in $referencedEntities) {
            if ($entity.RequiredUsings) {
                $requiredNamespaces += $entity.RequiredUsings
            }
        }
        $requiredNamespaces = $requiredNamespaces | Sort-Object -Unique

        $existingUsings = [regex]::Matches($content, '^\s*using\s+([^;]+);', 'Multiline') | ForEach-Object { $_.Groups[1].Value.Trim() }

        $fileNamespace = ''
        if ($content -match '(?m)^\s*namespace\s+([^;\s]+)') {
            $fileNamespace = $Matches[1]
        }

        $missingUsings = $requiredNamespaces | Where-Object { $_ -ne $fileNamespace -and $_ -notin $existingUsings }

        if ($missingUsings.Count -gt 0) {
            # Find insertion point
            $insertAfterLine = -1
            for ($i = 0; $i -lt $lines.Count; $i++) {
                if ($lines[$i] -match '^\s*using\s+') { $insertAfterLine = $i }
            }
            if ($insertAfterLine -eq -1) {
                for ($i = 0; $i -lt $lines.Count; $i++) {
                    if ($lines[$i] -match '^\s*namespace\s+') { $insertAfterLine = $i; break }
                }
            }

            $newUsingLines = $missingUsings | ForEach-Object { "using $_;" }
            $newLines = @()
            $newLines += $lines[0..$insertAfterLine]
            $newLines += $newUsingLines
            $newLines += $lines[($insertAfterLine + 1)..($lines.Count - 1)]
            $lines = $newLines
            $content = $lines -join "`n"
            $modified = $true
            $fixes += "+usings($($missingUsings -join ', '))"
        }

        # --- 2. Sort using directives alphabetically ---
        $usingLineIndices = @()
        for ($i = 0; $i -lt $lines.Count; $i++) {
            if ($lines[$i] -match '^\s*using\s+[^;]+;') { $usingLineIndices += $i }
        }
        if ($usingLineIndices.Count -gt 1) {
            $usingTexts = $usingLineIndices | ForEach-Object { $lines[$_] }
            $sortedUsings = $usingTexts | Sort-Object
            $needsSort = $false
            for ($i = 0; $i -lt $usingTexts.Count; $i++) {
                if ($usingTexts[$i] -ne $sortedUsings[$i]) { $needsSort = $true; break }
            }
            if ($needsSort) {
                for ($i = 0; $i -lt $usingLineIndices.Count; $i++) {
                    $lines[$usingLineIndices[$i]] = $sortedUsings[$i]
                }
                $content = $lines -join "`n"
                $modified = $true
                $fixes += "sorted-usings"
            }
        }

        # --- 3. Fix permission levels RIMD → ri ---
        # Only for InherentPermissions/Permissions on generated demo data codeunits
        $newContent = $content -replace '(tabledata\s+"[^"]+"\s*=\s*)RIMD', '${1}ri'
        $newContent = $newContent -replace '(tabledata\s+"[^"]+"\s*=\s*)rIMD', '${1}ri'
        $newContent = $newContent -replace '(tabledata\s+"[^"]+"\s*=\s*)Rimd', '${1}ri'
        if ($newContent -ne $content) {
            $content = $newContent
            $lines = $content -split "`n"
            $modified = $true
            $fixes += "permissions→ri"
        }

        # --- 4. Remove unused variable declarations ---
        # Find global var block and check each variable for usage in procedure bodies
        $varBlockStart = -1
        $varBlockEnd = -1
        $inVarBlock = $false
        for ($i = 0; $i -lt $lines.Count; $i++) {
            if ($lines[$i] -match '^\s*var\s*$' -and -not $inVarBlock) {
                # Only the global var block (before trigger/procedure)
                $varBlockStart = $i
                $inVarBlock = $true
            }
            elseif ($inVarBlock -and $lines[$i] -match '^\s*(trigger|local\s+procedure|procedure|internal\s+procedure)\s+') {
                $varBlockEnd = $i - 1
                break
            }
        }

        if ($varBlockStart -ge 0 -and $varBlockEnd -gt $varBlockStart) {
            # Get the code body (everything after var block)
            $codeBody = ($lines[($varBlockEnd + 1)..($lines.Count - 1)]) -join "`n"
            $linesToRemove = @()

            for ($i = $varBlockStart + 1; $i -le $varBlockEnd; $i++) {
                if ($lines[$i] -match '^\s*(\w+)\s*:\s*(Record|Codeunit|Page|Report|XmlPort|Query)\s+"([^"]+)"') {
                    $varName = $Matches[1]
                    # Check if varName is actually used in code body
                    if ($codeBody -notmatch [regex]::Escape($varName)) {
                        $linesToRemove += $i
                    }
                }
            }

            if ($linesToRemove.Count -gt 0) {
                $removedVars = $linesToRemove | ForEach-Object { ($lines[$_] -replace '^\s*(\w+)\s*:.*', '$1').Trim() }
                $removeSet = [System.Collections.Generic.HashSet[int]]::new([int[]]$linesToRemove)
                $newLines = @()
                for ($idx = 0; $idx -lt $lines.Count; $idx++) {
                    if (-not $removeSet.Contains($idx)) { $newLines += $lines[$idx] }
                }
                $lines = $newLines
                $content = $lines -join "`n"
                $modified = $true
                $fixes += "removed-vars($($removedVars -join ', '))"
            }
        }

        # --- 5. Sort variable declarations by type (Record first, then Codeunit, then others) ---
        # Re-detect var block after potential removals
        $varBlockStart = -1
        $varBlockEnd = -1
        $inVarBlock = $false
        for ($i = 0; $i -lt $lines.Count; $i++) {
            if ($lines[$i] -match '^\s*var\s*$' -and -not $inVarBlock) {
                $varBlockStart = $i
                $inVarBlock = $true
            }
            elseif ($inVarBlock -and $lines[$i] -match '^\s*(trigger|local\s+procedure|procedure|internal\s+procedure)\s+') {
                $varBlockEnd = $i - 1
                break
            }
        }

        if ($varBlockStart -ge 0 -and $varBlockEnd -gt $varBlockStart) {
            $varLines = @()
            $nonVarLines = @()
            for ($i = $varBlockStart + 1; $i -le $varBlockEnd; $i++) {
                if ($lines[$i] -match '^\s*\w+\s*:') {
                    $varLines += $lines[$i]
                }
                else {
                    $nonVarLines += @{ Index = $i; Line = $lines[$i] }
                }
            }

            if ($varLines.Count -gt 1) {
                # Sort: Record < Report < Codeunit < XmlPort < Page < Query < rest
                $typeOrder = @{
                    'Record'       = 1
                    'Report'       = 2
                    'Codeunit'     = 3
                    'XmlPort'      = 4
                    'Page'         = 5
                    'Query'        = 6
                    'Notification' = 7
                    'BigText'      = 8
                    'DateFormula'  = 9
                    'RecordId'     = 10
                    'RecordRef'    = 11
                    'FieldRef'     = 12
                }

                $sortedVarLines = $varLines | Sort-Object {
                    if ($_ -match ':\s*(Record|Report|Codeunit|XmlPort|Page|Query|Notification|BigText|DateFormula|RecordId|RecordRef|FieldRef)\b') {
                        $typeOrder[$Matches[1]]
                    }
                    else { 99 }
                }, { $_ }

                $needsVarSort = $false
                for ($i = 0; $i -lt $varLines.Count; $i++) {
                    if ($varLines[$i] -ne $sortedVarLines[$i]) { $needsVarSort = $true; break }
                }

                if ($needsVarSort) {
                    # Rebuild var block
                    $newVarBlock = @($lines[$varBlockStart])  # "    var" line
                    $newVarBlock += $sortedVarLines
                    $remainingLines = $lines[($varBlockEnd + 1)..($lines.Count - 1)]
                    $lines = $lines[0..($varBlockStart - 1)] + $newVarBlock + $remainingLines
                    $content = $lines -join "`n"
                    $modified = $true
                    $fixes += "sorted-vars"
                }
            }
        }

        # --- 6. Remove duplicate procedure names (AL0440) ---
        $lines = $content -split "`n"
        $procNames = @{}
        $duplicateLines = @()
        for ($i = 0; $i -lt $lines.Count; $i++) {
            if ($lines[$i] -match '^\s*(local\s+)?procedure\s+(\w+)\s*\(') {
                $pName = $Matches[2]
                if ($procNames.ContainsKey($pName)) {
                    # Find extent of this duplicate procedure (until next procedure or end of var/begin/end block)
                    $startDup = $i
                    $endDup = $i
                    $braceDepth = 0
                    for ($j = $i + 1; $j -lt $lines.Count; $j++) {
                        if ($lines[$j] -match '^\s*begin\s*$') { $braceDepth++ }
                        if ($lines[$j] -match '^\s*end;\s*$') {
                            $endDup = $j
                            break
                        }
                    }
                    for ($k = $startDup; $k -le $endDup; $k++) {
                        $duplicateLines += $k
                    }
                    # Also remove blank line before
                    if ($startDup -gt 0 -and $lines[$startDup - 1] -match '^\s*$') {
                        $duplicateLines += ($startDup - 1)
                    }
                }
                else {
                    $procNames[$pName] = $i
                }
            }
        }
        if ($duplicateLines.Count -gt 0) {
            $dupSet = [System.Collections.Generic.HashSet[int]]::new([int[]]$duplicateLines)
            $newLines = @()
            for ($i = 0; $i -lt $lines.Count; $i++) {
                if (-not $dupSet.Contains($i)) { $newLines += $lines[$i] }
            }
            $content = $newLines -join "`n"
            $modified = $true
            $fixes += "removed-duplicate-procs"
        }

        # --- 7. Flag Option parameters for manual review (LC0088) ---
        # Option-typed parameters trigger LC0088. The AI prompt already instructs to avoid them,
        # but if they slip through, warn so the code can be restructured (NO pragma disable).
        $lines = $content -split "`n"
        $optionProcFound = $false
        for ($i = 0; $i -lt $lines.Count; $i++) {
            if ($lines[$i] -match '^\s*(local\s+)?procedure\s+(\w+)\(' -and $lines[$i] -match '\bOption\b') {
                $procName = $Matches[2]
                Write-Warning "  LC0088: Procedure '$procName' in $(Split-Path -Leaf $filePath) has Option parameter - restructure to inline or use Enum!"
                $optionProcFound = $true
            }
        }
        if ($optionProcFound) {
            $fixes += "WARN:LC0088-Option-params"
        }

        # --- 8. Fix Insert() without explicit RunTrigger parameter (LC0040) ---
        $newContent = $content -replace '\.Insert\(\)\s*;', '.Insert(false);'
        if ($newContent -ne $content) {
            $content = $newContent
            $lines = $content -split "`n"
            $modified = $true
            $fixes += "Insert(false)"
        }

        # --- 9. Ensure all Label variables have Locked = true (LC0091) ---
        $lines = $content -split "`n"
        $labelsFixed = $false
        for ($i = 0; $i -lt $lines.Count; $i++) {
            # Match Label declarations without Locked = true
            if ($lines[$i] -match ":\s*Label\s+'[^']+'" -and $lines[$i] -notmatch 'Locked\s*=\s*true') {
                # Add Locked = true after the label string
                $lines[$i] = $lines[$i] -replace "(Label\s+'[^']+')", '$1, Locked = true'
                $labelsFixed = $true
            }
        }
        if ($labelsFixed) {
            $content = $lines -join "`n"
            $modified = $true
            $fixes += "labels-locked"
        }

        # --- 10. Rename Locked label vars from 'Lbl' suffix to 'Tok' suffix (AC0021) ---
        $lines = $content -split "`n"
        $tokRenamed = $false
        for ($i = 0; $i -lt $lines.Count; $i++) {
            # Match: SomethingLbl: Label '...', Locked = true
            if ($lines[$i] -match '^\s*(\w+)Lbl\s*:\s*Label\s+.*Locked\s*=\s*true') {
                $baseName = $Matches[1]
                $oldVarName = "${baseName}Lbl"
                $newVarName = "${baseName}Tok"
                # Skip if target Tok name already exists in the file (avoid collision)
                $tokExists = $lines | Where-Object { $_ -match "^\s*${newVarName}\s*:" }
                if ($tokExists) { continue }
                # Rename in this line (declaration)
                $lines[$i] = $lines[$i] -replace "\b$oldVarName\b", $newVarName
                # Rename all references in the file
                for ($j = 0; $j -lt $lines.Count; $j++) {
                    if ($j -eq $i) { continue }
                    if ($lines[$j] -match "\b$oldVarName\b") {
                        $lines[$j] = $lines[$j] -replace "\b$oldVarName\b", $newVarName
                        # Also rename getter procedure: GetXxxLbl → GetXxxTok
                        $lines[$j] = $lines[$j] -replace "\bGet${baseName}Lbl\b", "Get${baseName}Tok"
                    }
                }
                # Rename getter procedure declaration
                for ($j = 0; $j -lt $lines.Count; $j++) {
                    if ($lines[$j] -match "\bGet${baseName}Lbl\b") {
                        $lines[$j] = $lines[$j] -replace "\bGet${baseName}Lbl\b", "Get${baseName}Tok"
                    }
                }
                $tokRenamed = $true
            }
        }
        if ($tokRenamed) {
            $content = $lines -join "`n"
            $modified = $true
            $fixes += "Lbl->Tok(Locked)"
        }

        # Write back if modified
        if ($modified) {
            $content | Set-Content -Path $filePath -Encoding utf8 -NoNewline
            Write-Host "  FIXED: $(Split-Path -Leaf $filePath) [$($fixes -join '; ')]" -ForegroundColor Cyan
        }
    }

    # --- 9b. Cross-file Tok rename: update callers that reference renamed GetXxxLbl → GetXxxTok ---
    $labelsFile = $FilesWritten | Where-Object { $_ -match 'Labels\.Codeunit\.al$' }
    if ($labelsFile -and (Test-Path $labelsFile)) {
        $labContent = Get-Content -Path $labelsFile -Raw
        # Collect all Tok getter names from the Labels file
        $tokGetters = [regex]::Matches($labContent, '\bprocedure\s+(Get\w+Tok)\s*\(') | ForEach-Object { $_.Groups[1].Value }
        if ($tokGetters.Count -gt 0) {
            foreach ($callerPath in ($FilesWritten | Where-Object { $_ -ne $labelsFile -and (Test-Path $_) })) {
                $callerContent = Get-Content -Path $callerPath -Raw
                $callerModified = $false
                foreach ($tokName in $tokGetters) {
                    # Derive the old Lbl name: GetXxxTok → GetXxxLbl
                    $lblName = $tokName -replace 'Tok$', 'Lbl'
                    if ($callerContent -match "\b$([regex]::Escape($lblName))\b") {
                        $callerContent = $callerContent -replace "\b$([regex]::Escape($lblName))\b", $tokName
                        $callerModified = $true
                    }
                }
                if ($callerModified) {
                    $callerContent | Set-Content -Path $callerPath -Encoding utf8 -NoNewline
                    Write-Host "  FIXED: $(Split-Path -Leaf $callerPath) [caller Lbl->Tok]" -ForegroundColor Cyan
                }
            }
        }
    }

    # --- 11. Remove unused procedures from Labels codeunit (LC0052) ---
    $labelsFile = $FilesWritten | Where-Object { $_ -match 'Labels\.Codeunit\.al$' }
    if ($labelsFile) {
        $otherFiles = $FilesWritten | Where-Object { $_ -ne $labelsFile }
        $otherContent = ($otherFiles | Where-Object { Test-Path $_ } | ForEach-Object { Get-Content $_ -Raw }) -join "`n"
        $labelsContent = Get-Content -Path $labelsFile -Raw
        $labelsLines = @($labelsContent -split "`n")

        # Find all procedure names in the labels file
        $procRanges = @()
        for ($i = 0; $i -lt $labelsLines.Count; $i++) {
            if ($labelsLines[$i] -match '^\s*procedure\s+(\w+)\s*\(') {
                $procName = $Matches[1]
                # Find the end of this procedure (next "end;" at same indent or next procedure)
                $procStart = $i
                $procEnd = $i
                for ($j = $i + 1; $j -lt $labelsLines.Count; $j++) {
                    if ($labelsLines[$j] -match '^\s*end;\s*$') {
                        $procEnd = $j
                        break
                    }
                }
                $procRanges += @{ Name = $procName; Start = $procStart; End = $procEnd }
            }
        }

        # Identify unused procedures (not called from other generated files)
        $unusedRanges = @()
        foreach ($proc in $procRanges) {
            if ($otherContent -notmatch [regex]::Escape($proc.Name)) {
                $unusedRanges += $proc
            }
        }

        if ($unusedRanges.Count -gt 0) {
            # Also find unused label variables
            $removeLineSet = [System.Collections.Generic.HashSet[int]]::new()
            foreach ($proc in $unusedRanges) {
                for ($i = $proc.Start; $i -le $proc.End; $i++) { [void]$removeLineSet.Add($i) }
                # Remove blank/comment lines before procedure (section headers)
                for ($i = $proc.Start - 1; $i -ge 0; $i--) {
                    if ($labelsLines[$i] -match '^\s*$' -or $labelsLines[$i] -match '^\s*//') {
                        [void]$removeLineSet.Add($i)
                    }
                    else { break }
                }
            }

            # Also remove var declarations for labels only used by removed procedures
            # Build kept procedure content ONLY (excluding var section) to check references
            $keptProcContent = ''
            $inVarSection = $false
            for ($i = 0; $i -lt $labelsLines.Count; $i++) {
                if ($removeLineSet.Contains($i)) { continue }
                if ($labelsLines[$i] -match '^\s*var\s*$') { $inVarSection = $true; continue }
                if ($inVarSection -and $labelsLines[$i] -match '^\s*\w+\s*:\s*Label\s') { continue }
                if ($inVarSection -and $labelsLines[$i] -notmatch '^\s*\w+\s*:') { $inVarSection = $false }
                $keptProcContent += $labelsLines[$i] + "`n"
            }

            # Find label vars that are no longer referenced in kept procedures or other files
            for ($i = 0; $i -lt $labelsLines.Count; $i++) {
                if ($removeLineSet.Contains($i)) { continue }
                if ($labelsLines[$i] -match "^\s*(\w+)\s*:\s*Label\s+'") {
                    $labelVar = $Matches[1]
                    # Check if referenced in kept procedure bodies or other generated files
                    $usedInKept = $keptProcContent -match "\b$([regex]::Escape($labelVar))\b"
                    $usedInOther = $otherContent -match "\b$([regex]::Escape($labelVar))\b"
                    if (-not $usedInKept -and -not $usedInOther) {
                        [void]$removeLineSet.Add($i)
                        # Also remove comment lines above
                        for ($j = $i - 1; $j -ge 0; $j--) {
                            if ($labelsLines[$j] -match '^\s*//') { [void]$removeLineSet.Add($j) }
                            else { break }
                        }
                    }
                }
            }

            $newLabelsLines = @()
            for ($i = 0; $i -lt $labelsLines.Count; $i++) {
                if (-not $removeLineSet.Contains($i)) {
                    $newLabelsLines += $labelsLines[$i]
                }
            }

            $removedProcs = $unusedRanges | ForEach-Object { $_.Name }
            $newLabelsContent = $newLabelsLines -join "`n"
            $newLabelsContent | Set-Content -Path $labelsFile -Encoding utf8 -NoNewline
            Write-Host "  FIXED: $(Split-Path -Leaf $labelsFile) [removed-unused-procs($($removedProcs -join ', '))]" -ForegroundColor Cyan
        }
    }

    # --- 12. Replace cross-module "Create Core No Series" references with module's own NoSeries CU ---
    foreach ($filePath in $FilesWritten) {
        $content = Get-Content -Path $filePath -Raw -Encoding utf8
        if ($content -notmatch 'Create Core No Series') { continue }

        # Find the module's own NoSeries codeunit
        $relPath = $filePath -replace [regex]::Escape($OutputPath), '' -replace '^[\\/]', ''
        $moduleName = ($relPath -split '[\\/]')[0]
        $setupPath = Join-Path $OutputPath $moduleName "1-Setup"
        $noSeriesFile = Get-ChildItem -Path $setupPath -Filter "*NoSeries*.Codeunit.al" -ErrorAction SilentlyContinue | Where-Object { $_.FullName -ne $filePath } | Select-Object -First 1
        if (-not $noSeriesFile) {
            $noSeriesFile = Get-ChildItem -Path $setupPath -Filter "*No*Series*.Codeunit.al" -ErrorAction SilentlyContinue | Where-Object { $_.FullName -ne $filePath } | Select-Object -First 1
        }
        if ($noSeriesFile) {
            $nsContent = Get-Content -Path $noSeriesFile.FullName -Raw -Encoding utf8
            $nsMatch = [regex]::Match($nsContent, '(?m)^codeunit\s+\d+\s+"([^"]+)"')
            if ($nsMatch.Success) {
                $moduleCUName = $nsMatch.Groups[1].Value
                $content = $content -replace 'Create Core No Series', $moduleCUName
                # Also fix the using directive
                $content = $content -replace 'using BeTerna\.Fashion\.Demo\.Core;', ''
                $content | Set-Content -Path $filePath -Encoding utf8 -NoNewline
                Write-Host "  FIXED: $(Split-Path -Leaf $filePath) [replaced 'Create Core No Series' with '$moduleCUName']" -ForegroundColor Cyan
            }
        }
    }

    # --- 13. Fix incorrect method calls on NoSeries codeunit in Setup files ---
    # The AI may call non-existent methods like .CreateNoSeriesCode() on the module NoSeries CU.
    # We fix this by matching the Setup table's No. Series field to the procedure that Update-NoSeriesCU will create.
    $setupFiles = $FilesWritten | Where-Object { $_ -match '[\\/]1-Setup[\\/]' -and $_ -notmatch 'NoSeries' }
    foreach ($setupFile in $setupFiles) {
        $content = Get-Content -Path $setupFile -Raw -Encoding utf8
        # Find the module's NoSeries codeunit
        $relPath = $setupFile -replace [regex]::Escape($OutputPath), '' -replace '^[\\/]', ''
        $moduleName = ($relPath -split '[\\/]')[0]
        $setupPath = Join-Path $OutputPath $moduleName "1-Setup"
        $noSeriesFile = Get-ChildItem -Path $setupPath -Filter "*NoSeries*.Codeunit.al" -ErrorAction SilentlyContinue | Where-Object { $_.FullName -ne $setupFile } | Select-Object -First 1
        if (-not $noSeriesFile) {
            $noSeriesFile = Get-ChildItem -Path $setupPath -Filter "*No*Series*.Codeunit.al" -ErrorAction SilentlyContinue | Where-Object { $_.FullName -ne $setupFile } | Select-Object -First 1
        }
        if (-not $noSeriesFile) { continue }

        $nsContent = Get-Content -Path $noSeriesFile.FullName -Raw -Encoding utf8
        $nsObjMatch = [regex]::Match($nsContent, '(?m)^codeunit\s+\d+\s+"([^"]+)"')
        if (-not $nsObjMatch.Success) { continue }
        $noSeriesCUName = $nsObjMatch.Groups[1].Value
        $noSeriesVarName = $noSeriesCUName -replace '\s+', ''

        # Find the setup entity for this file
        $setupEntity = $Entities | Where-Object { $_.ObjectType -eq 'table' -and $_.ObjectName -match 'Setup$' -and $_.DemoModule -eq $moduleName } | Select-Object -First 1
        if (-not $setupEntity -or -not $setupEntity.Fields) { continue }

        # For each No. Series field, determine the correct procedure name
        $noSeriesFields = $setupEntity.Fields | Where-Object {
            $_.TableRelation -match 'No\.\s*Series' -or $_.Name -match 'Nos\.?$|No\.\s*Series'
        }

        $modified = $false
        foreach ($nsField in $noSeriesFields) {
            $correctProcName = "Create" + ($nsField.Name -replace '\s+', '' -replace 'Nos\.?$', 'NoSeries')

            # Fix patterns like: VarName.CreateNoSeriesCode(...) or VarName.SomeWrongMethod(...)
            # The call may span multiple lines. Replace entire call expression with: VarName.CorrectProcName()
            if ($content -match "$noSeriesVarName\.\w+\(") {
                # Use dotall-capable regex to match multi-line call: VarName.Method( ... );
                $content = $content -replace "(?s)$noSeriesVarName\.\w+\([^;]*\)", "$noSeriesVarName.$correctProcName()"
                $modified = $true
            }
        }

        if ($modified) {
            # Inline temp variable pattern: "TempVar := Proc();\n ... Field := TempVar;" -> "Field := Proc();"
            # Match: <varName> := <call>;\r?\n ... <field> := <varName>;
            $tempVarPattern = '(?m)^\s*(\w+)\s*:=\s*(' + [regex]::Escape($noSeriesVarName) + '\.\w+\(\))\s*;\s*\r?\n'
            $tempVarMatches = [regex]::Matches($content, $tempVarPattern)
            foreach ($tvm in $tempVarMatches) {
                $tempVarName = $tvm.Groups[1].Value
                $callExpr = $tvm.Groups[2].Value
                # Remove the assignment line
                $content = $content.Replace($tvm.Value, '')
                # Replace all usages of the temp var with the call expression
                $content = $content -replace "(?m):=\s*$tempVarName\s*;", ":= $callExpr;"
            }

            # Also remove unused NoSeries Record variable if present
            $content = $content -replace '(?m)^\s*NoSeries: Record "No\. Series";\r?\n', ''
            # Remove temp variable declarations like "NoSeriesCode: Code[20];" only if no longer referenced
            $codeVarPattern = [regex]::Matches($content, '(?m)^\s*(\w+): Code\[\d+\];')
            foreach ($cv in $codeVarPattern) {
                $varName = $cv.Groups[1].Value
                # Check if this variable is still used in the procedure body
                $bodyUsages = [regex]::Matches($content, "(?m)(?<!:\s)$varName(?!\s*:)")
                # Subtract the declaration itself
                if ($bodyUsages.Count -le 1) {
                    $content = $content.Replace($cv.Value + "`n", '')
                    $content = $content.Replace($cv.Value + "`r`n", '')
                }
            }
            # Remove empty var blocks left behind
            $content = $content -replace '(?m)^\s*var\r?\n\s*begin', "    begin"
            $content | Set-Content -Path $setupFile -Encoding utf8 -NoNewline
            Write-Host "  FIXED: $(Split-Path -Leaf $setupFile) [fixed NoSeries method call]" -ForegroundColor Cyan
        }
    }

    # --- 14. Fix incorrect enum values (AI may "correct" typos in enum member names) ---
    # Build lookup of all enum values from source entities
    $enumValueMap = @{}
    foreach ($entity in $Entities) {
        if ($entity.ObjectType -in @('enum', 'enumextension') -and $entity.Fields) {
            foreach ($f in $entity.Fields) {
                if ($f.OptionMembers) {
                    $enumValueMap[$entity.ObjectName] = $f.OptionMembers -split ','
                }
            }
        }
        # Also collect from field-level enum references
        if ($entity.Fields) {
            foreach ($f in $entity.Fields) {
                if ($f.Type -match '^Enum\s+"([^"]+)"' -and $f.OptionMembers) {
                    $enumName = $Matches[1]
                    $enumValueMap[$enumName] = $f.OptionMembers -split ','
                }
            }
        }
    }
    if ($enumValueMap.Count -gt 0) {
        foreach ($filePath in $FilesWritten) {
            if (-not (Test-Path $filePath)) { continue }
            $fc = Get-Content -Path $filePath -Raw
            $fcModified = $false
            foreach ($enumName in $enumValueMap.Keys) {
                $validValues = $enumValueMap[$enumName]
                # Find assignments like: field := EnumName::Value or "Enum Name"::Value
                $assignPattern = "(?:$([regex]::Escape($enumName))|`"$([regex]::Escape($enumName))`")::([\w]+)"
                $enumUsages = [regex]::Matches($fc, $assignPattern)
                foreach ($usage in $enumUsages) {
                    $usedValue = $usage.Groups[1].Value
                    if ($usedValue -notin $validValues) {
                        # Try case-insensitive fuzzy match
                        $correctValue = $validValues | Where-Object { $_ -ieq $usedValue -or ($_ -replace '[^a-zA-Z]', '') -ieq ($usedValue -replace '[^a-zA-Z]', '') } | Select-Object -First 1
                        if ($correctValue -and $correctValue -ne $usedValue) {
                            $fc = $fc.Replace("::$usedValue", "::$correctValue")
                            $fcModified = $true
                        }
                    }
                }
            }
            if ($fcModified) {
                $fc | Set-Content -Path $filePath -Encoding utf8 -NoNewline
                Write-Host "  FIXED: $(Split-Path -Leaf $filePath) [corrected enum values]" -ForegroundColor Cyan
            }
        }
    }
}

function Update-ModuleDependencies {
    <#
    .SYNOPSIS
        After file generation, updates the Impl codeunit, PermissionSet, and NoSeries codeunit
        to include references to all newly generated codeunits/tables.
    #>
    param(
        [Parameter(Mandatory)]
        [string[]]$FilesWritten,

        [Parameter(Mandatory)]
        [object[]]$Entities
    )

    $DemoSrcPath = $OutputPath

    # Group generated files by module
    $moduleFiles = @{}
    foreach ($f in $FilesWritten) {
        # Extract module from path: .../src/<Module>/...
        $relPath = $f -replace [regex]::Escape($DemoSrcPath), '' -replace '^[\\/]', ''
        $parts = $relPath -split '[\\/]'
        if ($parts.Count -ge 2) {
            $moduleName = $parts[0]
            if (-not $moduleFiles.ContainsKey($moduleName)) { $moduleFiles[$moduleName] = @() }
            $moduleFiles[$moduleName] += $f
        }
    }

    foreach ($moduleName in $moduleFiles.Keys) {
        $startPath = Join-Path $DemoSrcPath $moduleName "Start"
        if (-not (Test-Path $startPath)) { continue }

        # Find Impl codeunit
        $implFile = Get-ChildItem -Path $startPath -Filter "*Impl.Codeunit.al" | Select-Object -First 1
        if ($implFile) {
            Update-ImplCodeunit -ImplFilePath $implFile.FullName -GeneratedFiles $moduleFiles[$moduleName]
        }

        # Find PermissionSet
        $permFile = Get-ChildItem -Path $startPath -Filter "*Demo.PermissionSet.al" | Select-Object -First 1
        if ($permFile) {
            Update-PermissionSet -PermFilePath $permFile.FullName -GeneratedFiles $moduleFiles[$moduleName] -Entities $Entities
        }

        # Find NoSeries codeunit for setup wiring
        $setupPath = Join-Path $DemoSrcPath $moduleName "1-Setup"
        $noSeriesFile = Get-ChildItem -Path $setupPath -Filter "*NoSeries*.Codeunit.al" -ErrorAction SilentlyContinue | Select-Object -First 1
        if (-not $noSeriesFile) {
            $noSeriesFile = Get-ChildItem -Path $setupPath -Filter "*No*Series*.Codeunit.al" -ErrorAction SilentlyContinue | Select-Object -First 1
        }

        # Update NoSeries if there are Setup tables with No. Series fields
        $setupEntities = $Entities | Where-Object { $_.ObjectType -eq 'table' -and $_.ObjectName -match 'Setup$' -and $_.DemoModule -eq $moduleName }
        if ($noSeriesFile -and $setupEntities) {
            Update-NoSeriesCU -NoSeriesFilePath $noSeriesFile.FullName -SetupEntities $setupEntities
        }
    }
}

function Update-ImplCodeunit {
    <#
    .SYNOPSIS
        Adds .Run() calls and variable declarations to the Impl codeunit for newly generated codeunits.
    #>
    param(
        [Parameter(Mandatory)]
        [string]$ImplFilePath,

        [Parameter(Mandatory)]
        [string[]]$GeneratedFiles
    )

    $content = Get-Content -Path $ImplFilePath -Raw -Encoding utf8

    # Parse generated codeunit names from files and classify by phase
    $setupCUs = @()
    $masterCUs = @()
    $transactionalCUs = @()

    foreach ($f in $GeneratedFiles) {
        if ($f -match 'Label[s]?\.Codeunit\.al$') { continue } # Skip labels
        # Read actual AL object name from file
        $fileContent = Get-Content -Path $f -Raw -Encoding utf8 -ErrorAction SilentlyContinue
        if (-not $fileContent) { continue }
        $objMatch = [regex]::Match($fileContent, '(?m)^codeunit\s+\d+\s+"([^"]+)"')
        if (-not $objMatch.Success) { continue }
        $cuName = $objMatch.Groups[1].Value
        # Determine phase from path
        if ($f -match '[\\/]1-Setup[\\/]') {
            $setupCUs += $cuName
        }
        elseif ($f -match '[\\/]2-MasterData[\\/]') {
            $masterCUs += $cuName
        }
        elseif ($f -match '[\\/]3-Transactional[\\/]') {
            $transactionalCUs += $cuName
        }
    }

    $modified = $false

    # Add to CreateSetupData()
    foreach ($cu in $setupCUs) {
        if ($content -notmatch [regex]::Escape($cu)) {
            $content = Add-RunCallToProc -Content $content -ProcName 'CreateSetupData' -CUName $cu
            $modified = $true
        }
    }

    # Add to CreateMasterData()
    foreach ($cu in $masterCUs) {
        if ($content -notmatch [regex]::Escape($cu)) {
            $content = Add-RunCallToProc -Content $content -ProcName 'CreateMasterData' -CUName $cu
            $modified = $true
        }
    }

    # Add to CreateTransactionalData()
    foreach ($cu in $transactionalCUs) {
        if ($content -notmatch [regex]::Escape($cu)) {
            $content = Add-RunCallToProc -Content $content -ProcName 'CreateTransactionalData' -CUName $cu
            $modified = $true
        }
    }

    if ($modified) {
        $content | Set-Content -Path $ImplFilePath -Encoding utf8 -NoNewline
        Write-Host "  UPDATED: $(Split-Path -Leaf $ImplFilePath) [added .Run() calls]" -ForegroundColor Green
    }
}

function Add-RunCallToProc {
    <#
    .SYNOPSIS
        Inserts a variable declaration and .Run() call into a specific procedure.
        Uses a line-based approach for reliability.
    #>
    param(
        [string]$Content,
        [string]$ProcName,
        [string]$CUName
    )

    $lines = $Content -split "`n"
    $varName = $CUName -replace '\s+', ''

    # Find the procedure line
    $procIdx = -1
    for ($i = 0; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match "procedure\s+$ProcName\s*\(\)") {
            $procIdx = $i
            break
        }
    }
    if ($procIdx -lt 0) { return $Content }

    # Find 'var' and 'begin' and 'end;' for this procedure
    $varIdx = -1
    $beginIdx = -1
    $endIdx = -1
    for ($i = $procIdx + 1; $i -lt $lines.Count; $i++) {
        if ($lines[$i] -match '^\s*var\s*$' -and $varIdx -lt 0 -and $beginIdx -lt 0) {
            $varIdx = $i
        }
        elseif ($lines[$i] -match '^\s*begin\s*$' -and $beginIdx -lt 0) {
            $beginIdx = $i
        }
        elseif ($lines[$i] -match '^\s*end;\s*$' -and $beginIdx -ge 0) {
            $endIdx = $i
            break
        }
    }
    if ($beginIdx -lt 0 -or $endIdx -lt 0) { return $Content }

    # Insert .Run() call before end;
    $runLine = "        $varName.Run();"
    $newLines = [System.Collections.ArrayList]::new($lines)
    $newLines.Insert($endIdx, $runLine)

    # Insert variable declaration
    $varDecl = "        $varName`: Codeunit `"$CUName`";"
    if ($varIdx -ge 0) {
        # Add after last existing variable (line before begin, adjusted for our insert)
        $newLines.Insert($beginIdx, $varDecl)
    }
    else {
        # No var block - insert var + declaration before begin
        $newLines.Insert($beginIdx, $varDecl)
        $newLines.Insert($beginIdx, "    var")
    }

    return ($newLines -join "`n")
}

function Update-PermissionSet {
    <#
    .SYNOPSIS
        Adds codeunit and tabledata permissions to the module's PermissionSet.
    #>
    param(
        [Parameter(Mandatory)]
        [string]$PermFilePath,

        [Parameter(Mandatory)]
        [string[]]$GeneratedFiles,

        [Parameter(Mandatory)]
        [object[]]$Entities
    )

    $content = Get-Content -Path $PermFilePath -Raw -Encoding utf8

    $newCodeunits = @()
    $newTabledata = @()

    # Add codeunit permissions for generated files — read actual AL object name from file
    foreach ($f in $GeneratedFiles) {
        $fileContent = Get-Content -Path $f -Raw -Encoding utf8 -ErrorAction SilentlyContinue
        if (-not $fileContent) { continue }
        $objMatch = [regex]::Match($fileContent, '(?m)^codeunit\s+\d+\s+"([^"]+)"')
        if (-not $objMatch.Success) { continue }
        $cuName = $objMatch.Groups[1].Value
        if ($content -notmatch [regex]::Escape("`"$cuName`"")) {
            $newCodeunits += $cuName
        }
    }

    # Add tabledata permissions for all entities (skip Internal tables)
    $requiredUsings = @()
    foreach ($entity in ($Entities | Where-Object { $_.ObjectType -eq 'table' })) {
        $tableName = $entity.ObjectName
        # Read source file to check Access level and get namespace
        $srcFile = $entity.File
        if ($srcFile) {
            $fullSrcPath = Join-Path $Script:RepoRoot $srcFile
            $srcContent = Get-Content -Path $fullSrcPath -Raw -Encoding utf8 -ErrorAction SilentlyContinue
            if ($srcContent) {
                # Skip tables with Access = Internal (not accessible from Demo app)
                if ($srcContent -match 'Access\s*=\s*Internal') { continue }
                # Extract namespace for using directive
                if ($srcContent -match '^\s*namespace\s+([^;]+);') {
                    $ns = $Matches[1].Trim()
                    if ($ns) {
                        $requiredUsings += $ns
                    }
                }
            }
        }
        if ($content -notmatch "tabledata\s+`"$([regex]::Escape($tableName))`"") {
            $newTabledata += $tableName
        }
    }

    if ($newCodeunits.Count -eq 0 -and $newTabledata.Count -eq 0) { return }

    # Find the closing semicolon of the Permissions block
    # Pattern: last entry before the closing ";"
    $lines = $content -split "`n"
    $permEndIdx = -1
    for ($i = $lines.Count - 1; $i -ge 0; $i--) {
        if ($lines[$i] -match '^\s*tabledata|^\s*codeunit') {
            $permEndIdx = $i
            break
        }
    }

    if ($permEndIdx -lt 0) { return }

    # Ensure last existing line ends with comma (not semicolon)
    $lines[$permEndIdx] = $lines[$permEndIdx] -replace ';\s*$', ','

    # Build new entries
    $newEntries = @()
    foreach ($cu in ($newCodeunits | Sort-Object)) {
        $newEntries += "        codeunit `"$cu`" = x,"
    }
    foreach ($td in ($newTabledata | Sort-Object)) {
        $newEntries += "        tabledata `"$td`" = ri,"
    }

    # Last entry ends with semicolon
    if ($newEntries.Count -gt 0) {
        $newEntries[$newEntries.Count - 1] = $newEntries[$newEntries.Count - 1] -replace ',\s*$', ';'
    }

    # Insert new entries after the last existing permission line
    $newLines = $lines[0..$permEndIdx] + $newEntries + $lines[($permEndIdx + 1)..($lines.Count - 1)]
    $newContent = $newLines -join "`n"

    # Add required using directives for table namespaces
    $requiredUsings = $requiredUsings | Select-Object -Unique | Sort-Object
    foreach ($ns in $requiredUsings) {
        $usingLine = "using $ns;"
        if ($newContent -notmatch [regex]::Escape($usingLine)) {
            # Insert after namespace line
            $newContent = $newContent -replace '(namespace [^;]+;\r?\n)', "`$1$usingLine`n"
        }
    }

    $newContent | Set-Content -Path $PermFilePath -Encoding utf8 -NoNewline
    Write-Host "  UPDATED: $(Split-Path -Leaf $PermFilePath) [added $($newCodeunits.Count) codeunits, $($newTabledata.Count) tabledata]" -ForegroundColor Green
}

function Update-NoSeriesCU {
    <#
    .SYNOPSIS
        For Setup tables with No. Series fields, adds procedures to the module's NoSeries codeunit
        and wires them into the Setup codeunit.
    #>
    param(
        [Parameter(Mandatory)]
        [string]$NoSeriesFilePath,

        [Parameter(Mandatory)]
        [object[]]$SetupEntities
    )

    $content = Get-Content -Path $NoSeriesFilePath -Raw -Encoding utf8

    # Find Setup entities with fields that reference "No. Series"
    foreach ($setupEntity in $SetupEntities) {
        if (-not $setupEntity.Fields) { continue }

        $noSeriesFields = $setupEntity.Fields | Where-Object {
            $_.TableRelation -match 'No\.\s*Series' -or $_.Name -match 'Nos\.?$|No\.\s*Series'
        }

        foreach ($nsField in $noSeriesFields) {
            # Generate procedure name from field name
            $procName = "Create" + ($nsField.Name -replace '\s+', '' -replace 'Nos\.?$', 'NoSeries')
            if ($content -match [regex]::Escape($procName)) { continue }

            # Generate a No. Series code from the field context
            $baseCode = ($nsField.Name -replace '\s*(Nos\.?|No\.\s*Series)$', '') -replace '\s+', ''
            $shortCode = ($baseCode.Substring(0, [Math]::Min(4, $baseCode.Length))).ToUpper()
            $startNo = "${shortCode}0001"
            $endNo = "${shortCode}9999"



            # Add procedure before closing }
            $newProc = @"

    procedure $procName(): Code[20]
    begin
        Clear(NoSeries);

        if NoSeries.Get('$shortCode') then
            exit(NoSeries.Code);

        CreateCoreNoSeries.CreateNoSeriesCode(NoSeries, '$shortCode', '$($nsField.Name -replace 'Nos\.?$', '')', true, false, '$startNo', '$endNo');
        exit(NoSeries.Code);
    end;
"@
            # Insert before final closing brace
            $lastBrace = $content.LastIndexOf('}')
            if ($lastBrace -gt 0) {
                $content = $content.Insert($lastBrace, "$newProc`n")
            }

            # Also add to OnRun trigger if not already there
            if ($content -notmatch "$procName\(\);" -or $content -match "trigger OnRun\(\).*?begin(.*?)end;" -and $Matches[1] -notmatch $procName) {
                $content = $content -replace '(trigger OnRun\(\)\s*\r?\n\s*begin\s*\r?\n)', "`$1        $procName();`n"
            }

            Write-Host "  UPDATED: $(Split-Path -Leaf $NoSeriesFilePath) [added $procName procedure]" -ForegroundColor Green
        }
    }

    $content | Set-Content -Path $NoSeriesFilePath -Encoding utf8 -NoNewline
}

function Test-GeneratedFiles {
    <#
    .SYNOPSIS
        Validates generated AL files for basic correctness.
    #>
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)]
        [string[]]$Files
    )

    $errors = @()

    foreach ($file in $Files) {
        if (-not (Test-Path $file)) {
            $errors += "File not found: $file"
            continue
        }

        $content = Get-Content -Path $file -Raw
        $fileName = Split-Path -Leaf $file

        # Check namespace
        if ($content -notmatch '(?m)^namespace\s+BeTerna\.Fashion\.Demo\.') {
            $errors += "$fileName : Missing or incorrect namespace (expected BeTerna.Fashion.Demo.*)"
        }

        # Check Access modifier
        if ($content -notmatch 'Access\s*=\s*Internal') {
            $errors += "$fileName : Missing 'Access = Internal'"
        }

        # Check object declaration
        if ($content -notmatch '(?m)^(codeunit|table|page|enum)\s+\d+\s+"[^"]+"') {
            $errors += "$fileName : No valid AL object declaration found"
        }

        # Check for Permissions on codeunits accessing table data
        if ($content -match 'Record\s+"' -and $content -notmatch 'Permissions\s*=') {
            $errors += "$fileName : Accesses records but missing Permissions declaration"
        }

        # Check braces are balanced
        $openBraces = ([regex]::Matches($content, '\{')).Count
        $closeBraces = ([regex]::Matches($content, '\}')).Count
        if ($openBraces -ne $closeBraces) {
            $errors += "$fileName : Unbalanced braces (open=$openBraces, close=$closeBraces)"
        }

        # Check codeunit name length (max 30 chars)
        $nameMatch = [regex]::Match($content, 'codeunit\s+\d+\s+"([^"]+)"')
        if ($nameMatch.Success -and $nameMatch.Groups[1].Value.Length -gt 30) {
            $errors += "$fileName : Codeunit name '$($nameMatch.Groups[1].Value)' exceeds 30 characters ($($nameMatch.Groups[1].Value.Length))"
        }

        # Check every table in Permissions actually has Insert() called
        $permMatches = [regex]::Matches($content, 'tabledata\s+"([^"]+)"')
        foreach ($pm in $permMatches) {
            $tableName = $pm.Groups[1].Value
            if ($content -notmatch [regex]::Escape($tableName) + '.*\.Insert\(') {
                # Check with variable reference pattern (Record declaration -> .Insert)
                $hasRecord = $content -match "Record\s+`"$([regex]::Escape($tableName))`""
                $hasInsert = $content -match '\.Insert\('
                if (-not ($hasRecord -and $hasInsert)) {
                    $errors += "$fileName : Table '$tableName' declared in Permissions but no Insert() found"
                }
            }
        }

        # Check using directives for non-Demo namespaces referenced
        if ($content -match 'Record\s+"' -and $content -notmatch '(?m)^using\s+') {
            $errors += "$fileName : Uses Record types but has no 'using' directives"
        }
    }

    if ($errors.Count -gt 0) {
        Write-Host ""
        Write-Host "=== Validation Errors ===" -ForegroundColor Red
        foreach ($err in $errors) {
            Write-Host "  ERROR: $err" -ForegroundColor Red
        }
        return $false
    }

    Write-Host "  All files passed validation." -ForegroundColor Green
    return $true
}
#endregion

#region Main Execution
if ($MyInvocation.InvocationName -ne '.') {
    $result = Invoke-DemoDataGeneration

    # Run validation if files were generated
    if ($result.Status -eq 'Generated' -and $result.FilesWritten.Count -gt 0) {
        Write-Host ""
        Write-Host "=== Validating Generated Files ===" -ForegroundColor Cyan
        $valid = Test-GeneratedFiles -Files $result.FilesWritten
        if (-not $valid) {
            Write-Error "Validation failed. See errors above."
            exit 1
        }
    }

    # Output summary
    Write-Host ""
    Write-Host "=== Summary ===" -ForegroundColor Cyan
    Write-Host "  Status: $($result.Status)"
    if ($result.FilesWritten) {
        Write-Host "  Files generated: $($result.FilesWritten.Count)"
    }
    if ($result.Message) {
        Write-Host "  Message: $($result.Message)"
    }

    # Exit code for CI
    if ($result.Status -eq 'Error') {
        exit 1
    }
}
#endregion
