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

[Test-InstallMissingDependencies.ps1](Test-InstallMissingDependencies.ps1) exercises the dependency overrides in `FashionSource`, `FashionDemo`, and `FashionModule` using the real installed BcContainerHelper resolver.

It verifies that:

- Shipping Labels 28 resolves its transitive Core dependency to 28 rather than 29 when targeting BC 28.
- Packages requiring a newer platform or application version are rejected.
- The minimum requested dependency version is respected, with an explicit error if no compatible direct package exists.
- The target country reaches transitive downloads.
- Compatible apps are copied to both the symbols folder and dependency artifact folder.
- Container name, tenant, and `skipVerification` are preserved in the container path.

The test uses synthetic package metadata and manifests. Feed access, binary manifest extraction, and container publishing are replaced with local test doubles; dependency resolution remains real. No network access, credentials, Docker, or Business Central environment is required to run it.

Temporary files are created in a uniquely named system temporary directory and removed afterward. The test restores the original `Secrets` environment variable and its global fixture variable.

This is an offline regression, not a live feed or deployment test. Production compatibility filtering depends on accurate platform/application requirements in NuGet metadata.
