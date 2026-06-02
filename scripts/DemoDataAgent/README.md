# Auto-DemoData Agent

Automatically generates demo data AL codeunits for the BE-Fashion-Demo app when new data entities are introduced in the main Fashion app.

## How It Works

1. **Trigger**: Label `CreateDemoData` is added to a PR
2. **Detection**: Script analyzes changed AL files in `FashionSource/BE-Fashion.app.source/src/`
3. **Filtering**: Identifies new tables/enums that don't yet have demo data coverage
4. **Generation**: AI agent creates Process Codeunits following the demo app conventions
5. **Validation**: Generated files are checked for structural correctness
6. **Commit**: Valid files are pushed to a new `auto-demodata/<branch>` branch and a separate PR is opened targeting the source branch

## Architecture

```
┌─────────────────────────────────┐
│  GitHub Action (AutoDemoData.yml)│  ← Thin runner/orchestrator
│  - Trigger on label              │
│  - Checkout + fetch              │
│  - Call script                   │
│  - Commit results                │
└──────────────┬──────────────────┘
               │
               ▼
┌─────────────────────────────────┐
│  Invoke-DemoDataGeneration.ps1   │  ← All business logic
│  - Detect changed files          │
│  - Parse AL entities             │
│  - Check existing coverage       │
│  - Generate AI prompt            │
│  - Call LLM API (if available)   │
│  - Write & validate files        │
└──────────────┬──────────────────┘
               │
               ▼
┌─────────────────────────────────┐
│  SKILL.md                        │  ← Agent knowledge
│  - Folder structure rules        │
│  - Naming conventions            │
│  - Code patterns                 │
│  - Validation criteria           │
└─────────────────────────────────┘
```

## Local Usage

### Prerequisites

- PowerShell 7+
- Git (with the repo cloned and branches fetched)

### Run Locally

```powershell
# From repo root - analyze current branch vs main (git diff mode)
pwsh ./scripts/DemoDataAgent/Invoke-DemoDataGeneration.ps1

# Manual mode: scan a specific module folder for missing demo data
pwsh ./scripts/DemoDataAgent/Invoke-DemoDataGeneration.ps1 -Path "FashionSource/BE-Fashion.app.source/src/PDM/process-chain"

# Dry run - see what would be generated without changes
pwsh ./scripts/DemoDataAgent/Invoke-DemoDataGeneration.ps1 -DryRun

# Combine: dry-run a path scan
pwsh ./scripts/DemoDataAgent/Invoke-DemoDataGeneration.ps1 -Path "FashionSource/BE-Fashion.app.source/src/PDM/process-chain" -DryRun

# Verbose output for debugging
pwsh ./scripts/DemoDataAgent/Invoke-DemoDataGeneration.ps1 -DryRun -Verbose

# Specify a different base branch
pwsh ./scripts/DemoDataAgent/Invoke-DemoDataGeneration.ps1 -BaseBranch "origin/release/28.0"
```

### With LLM API (automated generation)

Set `GITHUB_TOKEN` for automated file generation via GitHub Models API:

```powershell
$env:GITHUB_TOKEN = "ghp_your-token-or-PAT"
pwsh ./scripts/DemoDataAgent/Invoke-DemoDataGeneration.ps1
```

The script uses `https://models.inference.ai.azure.com/chat/completions` by default.
Override with `$env:COPILOT_API_ENDPOINT` if needed.

### Without token (prompt-only mode)

Without `GITHUB_TOKEN`, the script generates a prompt file at:
```
.github/prompts/demodata-agent-prompt.md
```

Use this prompt with the `/auto-demodata` skill in Copilot Chat.

## CI Configuration

### Required Setup

1. **Label**: Create a `CreateDemoData` label in the repository
2. **Permissions**: The workflow uses `GITHUB_TOKEN` with `contents: write` and `pull-requests: write`
3. **No additional secrets/variables needed** — uses GitHub Models API with the built-in `GITHUB_TOKEN`

### Workflow Behavior

| Scenario | Result |
|----------|--------|
| No changed AL files | No-op, PR comment confirms nothing needed |
| Changed files but no new data entities | No-op, PR comment confirms existing coverage |
| New entities without demo data | Files generated, pushed to `auto-demodata/<branch>`, separate PR opened targeting source branch |
| Validation failure | Pipeline fails, error details in logs |

## Troubleshooting

### Script exits with "No changed AL files detected"

- Ensure the PR has actual changes in `FashionSource/BE-Fashion.app.source/src/`
- Check that the base branch is correctly fetched: `git fetch origin main`

### Script finds entities but no files are generated

- Without `GITHUB_TOKEN`, the script only generates the prompt file
- Check `.github/prompts/demodata-agent-prompt.md` for the generated prompt

### Validation errors after generation

- **Missing namespace**: Generated CU must use `BeTerna.Fashion.Demo.<Module>`
- **Missing Access = Internal**: All Process CUs require this
- **Unbalanced braces**: AI generation artifact — regenerate or fix manually
- **Missing Permissions**: Add `Permissions = tabledata "..." = RIMD;`

### Generated files don't compile

The structural validation catches common issues but cannot verify full AL compilation.
Run a full AL build after reviewing generated files:
```powershell
# Use AL-Go or VS Code AL extension to compile
```

## File Reference

| File | Purpose |
|------|---------|
| `.github/workflows/AutoDemoData.yml` | GitHub Action workflow (trigger + orchestration) |
| `scripts/DemoDataAgent/Invoke-DemoDataGeneration.ps1` | Main script with all business logic |
| `.github/skills/auto-demodata/SKILL.md` | Agent knowledge base (conventions, patterns) |
| `.github/prompts/demodata-agent-prompt.md` | Generated prompt (gitignored, transient) |
