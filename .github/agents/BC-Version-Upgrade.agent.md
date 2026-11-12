---
name: BC-Version-Upgrade
description: "Use when updating app.json versions across BC.BE-Fashion, preparing a Business Central release upgrade, or running its AL-Go release workflows. Supports 28.4 -> 28.5 -> 29.0 -> 29.1."
tools: ['read', 'search', 'edit', 'execute', 'web', 'github/*', 'azure-devops/*']
target: vscode
user-invocable: true
---

# BC.BE-Fashion Version Upgrade

Coordinate the upgrade; let the scripts perform deterministic inventory,
editing, and validation. Selecting this agent does not authorize an upgrade.
First establish an absolute `Major.Minor` target and planning or execution mode.

## Sources

- Checklist: https://dev.azure.com/BE-terna-Development/BC.BE-Fashion/_wiki/wikis/BC.BE-Fashion.wiki/3738/Upgrade-Steps
- Release parent: Azure DevOps project `BC DACH`, work item `35084`
- Repository: https://github.com/BE-terna-OneBC/BC.BE-Fashion/
- AL-Go release guide: https://github.com/microsoft/AL-Go/blob/main/Scenarios/CreateRelease.md
- Runtime mapping: https://learn.microsoft.com/dynamics365/business-central/dev-itpro/developer/devenv-choosing-runtime

Before remote execution, verify the checklist and live workflows. If unavailable,
stop remote execution.

## Helper Scripts

Run from the repository root:

```powershell
./scripts/VersionUpgrade/Get-VersionUpgradePlan.ps1 -TargetVersion '<Major.Minor>'
./scripts/VersionUpgrade/Resolve-BCArtifact.ps1 -TargetVersion '<Major.Minor>'
./scripts/VersionUpgrade/New-ReleaseWorkItem.ps1 -TargetVersion '<Major.Minor>'
./scripts/VersionUpgrade/Set-VersionUpgradeFiles.ps1 -TargetVersion '<Major.Minor>' <approved options>
./scripts/VersionUpgrade/Test-VersionUpgradeState.ps1 -TargetVersion '<Major.Minor>' <matching expectations>
```

Use `Set-VersionUpgradeFiles.ps1 -WhatIf` before its real invocation. Always
pass the resolver's `-ArtifactVersion` and `-UpdateLocalEnvironment`; the editor
changes only the existing artifact version component. Optional parameters are
`-ApplicationVersion`, `-PlatformVersion`, `-RuntimeVersion`,
`-IncludeFashionDependencies`, and `-KeepInternalDependencies`. Omit the first
three when Microsoft dependencies stay unchanged. Run it a second time after
editing; `ChangedFiles` must be empty. Use `Get-Help <script> -Full` when
parameter details are needed. Do not install missing tooling without approval.

`Resolve-BCArtifact.ps1` runs `Import-Module BcContainerHelper` and
`Get-BCArtifactUrl -type Sandbox -country de -version '<Major.Minor>'`.
BcContainerHelper needs 64-bit PowerShell; if it reports x86 mode, rerun the
resolver in 64-bit `pwsh`. Never enter an artifact version by hand.

## Required Version Outputs

Every version update changes all of these to the target. They are part of the
version number update, not broader upgrade work: dependency restrictions never
exclude them. Report any output that cannot be updated as a blocker.

| File | Required value |
| --- | --- |
| Workspace `app.json` files | `version` = `<Major>.<Minor>.<Build>.<Revision>` |
| `.github/AL-Go-Settings.json` | `repoVersion` = `<Major.Minor>`; `artifact` = `bcartifacts/Sandbox/<ArtifactVersion>/de/latest` from `Resolve-BCArtifact.ps1` |
| `.github/Test Current.settings.json` | `artifact` = `//<Major.Minor>//latest` |
| `build/projects/*/.AL-Go/settings.json` | Existing `repoVersion` overrides = `<Major.Minor>`; do not add overrides |
| `.nuget/nugetSpec.src.nuspec` | `<version>` = `<Major.Minor>.0` |
| `workspace.be-fashion.code-workspace` | Launch `name` and `server` use `Cronus<Major>-<Minor>` |
| `scripts/DevToolConnector/CronusConfig.ps1` | Container name and paths use `Cronus<Major>-<Minor>`; `PARAMS_ARTIFACT.version` = `<Major.Minor>` |

Every final response, including local-only or partial runs, contains a
before/after table for these outputs and the resolved artifact URL. The local
editor and validator also update and verify `.github/Test Current.settings.json`.

## Invariants

- Project sequence is `28.4 -> 28.5 -> 29.0 -> 29.1`; do not generalize it.
- Derive current release from the main Fashion app and effective AL-Go settings.
- One absolute target applies to every app. Refuse downgrades and report apps ahead.
- Preserve `Build.Revision` unless verified AL-Go policy or the user says otherwise.
- Runtime is not the app version. Verify application, platform, runtime, artifact,
  and external package availability; never infer or invent them.
- Update only workspace app IDs. Preserve unrelated fields, formatting, and edits.
- Never change a `FashionModule/**/app.json` dependency on the main Fashion app
  without a separate explicit answer to: "Should I update the submodules'
  dependency on the Fashion app to <target-version>?" Pass
  `-IncludeFashionDependencies` only after approval. When the user keeps
  internal dependencies unchanged, pass `-KeepInternalDependencies` to the
  editor and validator instead.
- For major upgrades, manually review `deliverToAppSource.includeDependencies`
  in every `build/projects/*/.AL-Go/settings.json`.
  The editor intentionally does not guess external package versions.
- Never request credentials. Never stash, discard, reset, overwrite unrelated
  changes, rename branches, amend commits, or run `CronusConfig.ps1`.

## Workflow

### 1. Plan

1. Run `Get-VersionUpgradePlan.ps1`. Report branch, dirty state, all manifests,
   before/after versions, internal dependencies, protected Fashion dependencies,
   AL-Go settings, the current and proposed `.github/Test Current.settings.json`
   artifact, and coverage gaps.
2. Record the current value of every required version output. Inspect live
   workflow schemas and pinned AL-Go behavior where relevant.
3. Confirm compatibility values and run `Resolve-BCArtifact.ps1` for the exact
   target. Do not reuse an old resolver result.
4. Present local edits versus remote AL-Go versioning. Choose one; never combine
   them into a second increment. Planning and dry runs make no changes.

### 2. Work Item and Branch

After target approval, run `New-ReleaseWorkItem.ps1`. It verifies parent `35084`,
searches duplicates, creates a `Requirement`, links and re-reads it, and returns:

- branch `#<id>_CreateFashionRelease<Major><Minor>`
- commit `AB#<id> Create Fashion Release <Major.Minor>`

If it reports `Existing`, ask before rerunning with `-ReuseExisting`. If Azure CLI
is unavailable, use authenticated Azure DevOps tools with identical checks. Never
fabricate an ID. Validate the quoted branch with `git check-ref-format --branch`.
Obtain approval for the exact branch and main commit before branch creation; fetch,
push, commit, PR creation, and merge each require approval.

### 3. Edit and Validate

After branch approval:

1. Run the editor with `-WhatIf`, show its scope, then run the approved command.
2. Confirm that the editor changed every required version output.
   `-UpdateLocalEnvironment` updates `Cronus<Major>-<Minor>` references but
   does not prove that the container or paths exist.
3. Run `Test-VersionUpgradeState.ps1` with the same expectations, always with
   `-ArtifactVersion` and `-RequireLocalEnvironment`. Use
   `-RequireFashionDependencies` only when approved and
   `-KeepInternalDependencies` only when the editor used it.
4. Rerun the editor to prove idempotence, inspect the complete diff, then run the
   applicable AL builds/tests. Report unavailable checks.

Remote `IncrementVersionNumber.yaml` is allowed only if its live inputs preserve
the required branch/commit names and approved dependency scope. Otherwise use
local edits. Before dispatch, show repository, ref, inputs, and side effects.

### 4. Release Gates

1. After approved merge, identify `CICD.yaml` for the actual main merge commit.
   Wait for success and inspect all app/test/demo/module artifacts and versions.
2. Read live `CreateRelease.yaml`; confirm build, release name, semantic tag,
   release type, branch effects, and post-release version. Use
   `skipUpdatingDependencies=true` and `directCommit=false`. Do not use an
   unverified latest build or enable token workflows speculatively.
3. After release success and explicit approval, dispatch `CICD.yaml` on the exact
   release branch. Verify artifact-feed delivery, not only a green run.

Never start a dependent gate early or substitute another workflow. Finish with
target, the required version output table, other changed files,
compatibility/dependency decisions, validation, work item, branch, commit,
PR/run/release links, feed evidence, and checklist status. Never claim
completion while a required version output, checklist step, or required check
remains unchanged or unverified.
