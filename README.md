# BE-terna Fashion
[![Board Status](https://dev.azure.com/BE-terna-Development/c61ba0e0-eb01-4746-ae5c-76ccb44da3d3/740dc888-ff13-4cde-89ea-58c1a10cd86a/_apis/work/boardbadge/f59972f0-3782-4ea8-b996-8f206b49273d?columnOptions=1)](https://dev.azure.com/BE-terna-Development/c61ba0e0-eb01-4746-ae5c-76ccb44da3d3/_boards/board/t/740dc888-ff13-4cde-89ea-58c1a10cd86a/Requirements/)

[![CI/CD](https://github.com/BE-terna-OneBC/BC.BE-Fashion/actions/workflows/CICD.yaml/badge.svg)](https://github.com/BE-terna-OneBC/BC.BE-Fashion/actions/workflows/CICD.yaml)
[![Publish To Environment](https://github.com/BE-terna-OneBC/BC.BE-Fashion/actions/workflows/PublishToEnvironment.yaml/badge.svg)](https://github.com/BE-terna-OneBC/BC.BE-Fashion/actions/workflows/PublishToEnvironment.yaml)
[![Test Next Major](https://github.com/BE-terna-OneBC/BC.BE-Fashion/actions/workflows/NextMajor.yaml/badge.svg)](https://github.com/BE-terna-OneBC/BC.BE-Fashion/actions/workflows/NextMajor.yaml)
[![Test Next Minor](https://github.com/BE-terna-OneBC/BC.BE-Fashion/actions/workflows/NextMinor.yaml/badge.svg)](https://github.com/BE-terna-OneBC/BC.BE-Fashion/actions/workflows/NextMinor.yaml)

## Project Overview
BE-terna Fashion provides Business Central solutions for the fashion industry. The primary language is AL.

## AL-Go Versioning

The repository uses AL-Go `versioningStrategy` `16`. This keeps Major and Minor consistent across projects using the repository setting; the Build component comes from each app's `app.json`, and Revision comes from the GitHub Actions run number.

## Repository at a Glance

| Area | Purpose | Notes |
| --- | --- | --- |
| `FashionSource` | Core product source | Contains the main BE-terna Fashion app and its test app. |
| `FashionDemo` | Demo data app | Depends on the core Fashion app and is not published from the build. |
| `FashionModule` | Add-on feature apps | Contains standalone module apps (Commission, EDI, Item Correction, Number Series Management, Purchase Matrix, WAIRConnector) and their test apps. |
| `build/projects` | AL-Go projects | One `.AL-Go` folder per project; each project is delivered as its own AppSource offer. |
| `.github` | AL-Go and GitHub workflows | Controls PR validation, CI/CD, delivery, and repository-wide build settings. |
| `.codeAnalyse` | Shared analyzer rules | Root-level aggregators combine shared and project-specific rulesets. |

## Link Matrix

| Area | Purpose | Link |
| --- | --- | --- |
| Product | EULA | [License Agreement](https://fashion.help.be-terna.com/About/License-Agreement/) |
| Product | Documentation | [Fashion Help](https://fashion.help.be-terna.com/) |
| Product | Website | [BE-terna Fashion](https://www.be-terna.com/industries/fashion) |
| Product | Marketplace listing | [AppSource App](https://appsource.microsoft.com/en-us/product/dynamics-365-business-central/PUBID.terna%7CAID.be-fashion%7CPAPPID.9ca43dd6-c7c1-4045-b85f-a09da1c2ca4a?tab=Overview) |
| Internal | SharePoint | [BC DACH SharePoint](https://ternaprod.sharepoint.com/:u:/r/sites/BC_DACH_Business_Line/SitePages/Home.aspx?csf=1&web=1&e=vpfiO3) |
| Planning | Board status | [Azure Boards Requirements](https://dev.azure.com/BE-terna-Development/c61ba0e0-eb01-4746-ae5c-76ccb44da3d3/_boards/board/t/740dc888-ff13-4cde-89ea-58c1a10cd86a/Requirements/) |
| Planning | Backlog | [Ticket Backlog](https://dev.azure.com/BE-terna-Development/BC%20DACH/_backlogs/backlog/BC%20Fashion/Epics) |
| Planning | Wiki | [BC Overview](https://dev.azure.com/BE-terna-Development/BC%20DACH/_wiki/wikis/BC.OneBC.wiki/6518/BC-Overview) |
| Contribution | Workflow | [How to Contribute](https://dev.azure.com/BE-terna-Development/BC%20DACH/_wiki/wikis/BC.OneBC.wiki/7510/Workflow-Contribute-Code-to-one-product-app) |
| Contribution | Commit messages | [Commit Message Guidelines](https://github.com/BE-terna-OneBC/BC.BE-Fashion/blob/22ba0ff35973978a767ac19f77d9c325fa475773/.github/copilot/CopilotCommitMessageInstructions.yml) |
| Testing | Development environment | [Fashion-DEV](https://businesscentral.dynamics.com/ff76d581-3569-4f50-9fe6-81d7f3166345/Fashion-DEV) |
| Delivery | NuGet feed | [GitHub Packages](https://nuget.pkg.github.com/be-terna-onebc/index.json) |
| CI/CD | Main pipeline | [CI/CD](https://github.com/BE-terna-OneBC/BC.BE-Fashion/actions/workflows/CICD.yaml) |
| CI/CD | Environment publish | [Publish To Environment](https://github.com/BE-terna-OneBC/BC.BE-Fashion/actions/workflows/PublishToEnvironment.yaml) |
| CI/CD | Next major validation | [Test Next Major](https://github.com/BE-terna-OneBC/BC.BE-Fashion/actions/workflows/NextMajor.yaml) |
| CI/CD | Next minor validation | [Test Next Minor](https://github.com/BE-terna-OneBC/BC.BE-Fashion/actions/workflows/NextMinor.yaml) |

## Fashion Architecture

### Project Structure

```mermaid
flowchart TB
  Repo["BC.BE-Fashion Repository"] --> ALGo["AL-Go projects in build/projects: FashionSource, FashionDemo, and module folders"]
  ALGo --> FS["FashionSource: core BE-terna Fashion app and BE-terna Fashion Tests"]
  FS --> FD["FashionDemo: demo dataset app, depends on BE-terna Fashion, doNotPublishApps=true"]
  FS --> FM["FashionModule-Commission, -EDI, -ItemCorrection, -PurchaseMatrix, -WAIRConnector: one standalone module app plus test app each, depends on BE-terna Fashion"]
  ALGo --> FMN["FashionModule-NumberSeriesManagement: standalone module app plus test app, no Fashion dependency"]
```

Each AL-Go project (`build/projects/<Project>/.AL-Go/settings.json`) is one AppSource offer with its own `deliverToAppSource` setting. Module project folders use short names such as `Commission` and `NumberSeries`; their AL-Go display names remain unchanged. The source folders stay in place; `appFolders`, `testFolders`, and `mainAppFolder` reference them via `../../../`. Use the `projects` input of the Publish To AppSource workflow to deliver a single module or all projects.

The custom AL-Go overrides `PipelineInitialize.ps1` and `InstallMissingDependencies.ps1` have a single implementation in `build/scripts/`. Each project's `.AL-Go` folder only contains a wrapper that forwards `$parameters` to it, so changes are made once in `build/scripts/`. `cloudDevEnv.ps1` and `localDevEnv.ps1` remain per project because they are AL-Go system files maintained by Update AL-Go System Files.

### Pipeline Behavior

Compiler-folder and workspace compilation are disabled by default in this
repository, overriding the template default. Only `Pull Request Build.settings.json`
enables them; PR builds skip publishing apps and building tests. CI/CD uses
Business Central containers and explicitly enables publishing apps, building
tests, and running the configured AL tests. The Test Current, Test Next Major,
and Test Next Minor workflows also retain container-based builds and tests.
FashionDemo is the exception: it uses compiler folders in every workflow, as it
has no configured AL test apps. Workspace compilation remains PR-only.

```mermaid
flowchart LR
  Change["Repository change"] --> PR["Pull Request or merge queue"]
  Change --> CI["Full CI/CD: push to main/release/* or manual run"]
  PR --> Incremental["incrementalBuilds.onPull_Request=true and mode=modifiedApps"]
  Incremental --> PRBuild["Builds changed apps and all apps depending on them; unchanged apps can come from baseline artifacts"]
  CI --> Full["incrementalBuilds.onPush=false"]
  Full --> FullBuild["Full build of the relevant AL-Go projects, including artifacts, signing, and delivery/deployment checks"]
  Change --> FullPattern["fullBuildPatterns: .github/*, build/scripts/*"]
  FullPattern --> ForcedFull["Relevant GitHub/AL-Go file changes force a conservative full build"]
```

### Rulesets

```mermaid
flowchart TB
  ProjectSettings["build/projects/*/.AL-Go/settings.json"] --> RootAggregator["rulesetFile points to a root aggregator: ../../../.codeAnalyse/FashionSource.ruleset.json, ../../../.codeAnalyse/FashionDemo.ruleset.json, or ../../../.codeAnalyse/FashionModule.ruleset.json"]
  RootAggregator --> Common["Root shared rules: .codeAnalyse/BE-Fashion.common.ruleset.json with AA, AC, AS, AW, DC, FC, LC, PC"]
  RootAggregator --> ProjectLocal["Project-local rules: Fashion*/.codeAnalyse/BE-Fashion.ruleset.json with project-specific rules"]
  Common --> SharedImpact["Changes affect all projects that include the common aggregator"]
  ProjectLocal --> LocalImpact["Changes affect only the owning project"]
```

In short: `FashionSource` is the base layer; changes there cascade to demo and module apps. PR builds are faster, but they are not limited to only the directly changed app because dependent apps are included. Full CI/CD is more conservative and is the authoritative check for releases, artifacts, and deployments. Shared analyzer rules belong in the root ruleset; project-specific changes belong in the matching `Fashion*/.codeAnalyse` folder.

The `.codeAnalyse` directory also contains template-managed BE-terna analyzer rules. Fashion's existing rule settings remain in separate files (`BE-Fashion.common.ruleset.json`, the `Fashion*.ruleset.json` aggregators, and their referenced rule files), so template updates do not overwrite Fashion-specific settings. Changes to root or project-specific `.codeAnalyse` rules trigger a full build.

### NuGet Dependency Compatibility

The shared `build/scripts/InstallMissingDependencies.ps1` override (invoked by each project's `build/projects/*/.AL-Go/InstallMissingDependencies.ps1` wrapper) selects direct dependencies from the required minimum version up to, but excluding, the next major version. They use BcContainerHelper's `LatestMatching` selection for direct and transitive dependencies. Compiler-folder builds forward AL-Go's installed apps, platform version, and country so packages requiring a newer Business Central platform/application are rejected.

Transitive dependencies retain the ranges declared in their NuGet metadata; the direct dependency's upper bound is not inherited. Compatibility filtering therefore requires packages to declare accurate platform/application requirements. A missing compatible direct package fails the build explicitly.

Container publishing temporarily excludes AppSourceSymbols and MSSymbols trusted feeds, including the configured `MSSymbolsNuGetFeedUrl`. This prevents installation of symbol-only apps with the same app ID and version as a full app, including transitive dependencies such as License Management. GitHub Packages and other trusted app feeds remain available; they must supply installable apps. The original feeds are restored even if publishing fails. Compiler-folder builds retain access to symbol feeds.

Run the offline regression check with BcContainerHelper installed:

```powershell
.\scripts\Tests\Test-InstallMissingDependencies.ps1
```

The check uses the installed BcContainerHelper resolver with synthetic packages and no network access. It covers all three overrides, rejects transitive Core 29 on BC 28, checks minimum versions and dependency artifact copying, and exercises container parameter forwarding without Docker.

See [PowerShell Regression Tests](scripts/Tests/README.md) for prerequisites and detailed coverage.
