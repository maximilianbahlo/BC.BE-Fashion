# PowerShell Regression Tests

This folder contains executable regression tests for repository scripts.

## Prerequisites

- PowerShell 7.
- BcContainerHelper installed locally. The test uses the newest installed version.

If BcContainerHelper is missing, install it in PowerShell:

```powershell
Install-Module BcContainerHelper -Scope CurrentUser
```

## Running the Dependency Selection Test

From the repository root:

```powershell
.\scripts\Tests\Test-InstallMissingDependencies.ps1
```

The test throws on failure and prints one `PASS` summary for each of the three AL-Go projects on success. When invoked with `pwsh -File`, failures produce a nonzero exit code:

```powershell
pwsh -NoProfile -File .\scripts\Tests\Test-InstallMissingDependencies.ps1
```

## Coverage

[Test-InstallMissingDependencies.ps1](Test-InstallMissingDependencies.ps1) exercises the shared dependency override `build/scripts/InstallMissingDependencies.ps1` through the wrapper of every AL-Go project below `build/projects` (`FashionSource`, `FashionDemo`, and the `FashionModule-*` projects) using the real installed BcContainerHelper resolver.

It verifies that:

- Shipping Labels 28 resolves its transitive Core dependency to 28 rather than 29 when targeting BC 28.
- Packages requiring a newer platform or application version are rejected.
- The minimum requested dependency version is respected, with an explicit error if no compatible direct package exists.
- The target country reaches transitive downloads.
- Compatible apps are copied to both the symbols folder and dependency artifact folder.
- Container name, tenant, and `skipVerification` are preserved in the container path.
- Container downloads choose full packages even when AppSourceSymbols offers symbols with identical app IDs and versions, including transitive dependencies.
- Other trusted app feeds remain available during container downloads.
- Compiler-folder downloads continue to allow symbol packages.
- Trusted feeds are restored after success, a publishing failure, or a missing installable package.
- A dependency available only from AppSourceSymbols or MSSymbols fails instead of being installed.

The test uses synthetic package metadata and manifests. Feed access, binary manifest extraction, and container publishing are replaced with local test doubles; dependency resolution remains real. No network access, credentials, Docker, or Business Central environment is required to run it.

Temporary files are created in a uniquely named system temporary directory and removed afterward. The test restores the original `Secrets` environment variable, its global fixture variable, and the global BcContainerHelper configuration variable.

This is an offline regression, not a live feed or deployment test. Production compatibility filtering depends on accurate platform/application requirements in NuGet metadata.

Container overrides temporarily exclude trusted feed URLs containing `/_packaging/AppSourceSymbols/` or `/_packaging/MSSymbols/`, and the configured `MSSymbolsNuGetFeedUrl`. GitHub Packages and other trusted app feeds remain available. This is a feed-level policy, not inspection of every downloaded package: feeds retained for installation must supply full apps, not symbol-only packages.
