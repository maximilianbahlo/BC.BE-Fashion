# Setup 

> [!IMPORTANT]
> You need admin rights and you have to execute everything in a admin shell.

## 0. Windows Settings

``` PowerShell
# Make sure you are allowed to execute PS-Scripts
Set-ExecutionPolicy Unrestricted
```

- Install Container and Hyper-V in Windows
    - [Step by Step Guide](https://learn.microsoft.com/de-de/windows-server/virtualization/hyper-v/get-started/install-hyper-v?pivots=windows)

## 1. Install a Package Manager (we use choco)

- Install it from [here](https://chocolatey.org/install) and test if a new PowerShell session can find it: - use the individual install methode

``` PowerShell
choco --version
```

## 2. Install packages with choco

``` PowerShell
choco install git # plain git for windows

choco install gh # GitHub CLI
```

## 3. Install docker with choco

``` PowerShell
New-LocalGroup -Name "docker-users" -Description "Group for Docker users"
Add-LocalGroupMember -Group "docker-users" -Member $env:USERNAME

choco install docker-engine
choco install docker-cli
```

## 4. Install PowerShell modules: 

``` PowerShell  
Install-PackageProvider -Name NuGet -Force # needed for BCContainerHelper
Install-Module BCContainerHelper -AllowClobber -Scope CurrentUser -Force

Install-Module AppInsights -AllowClobber -Scope CurrentUser -Force # for telemetry data to support you a bit more

Install-Module XliffSync # helps with the translation of xlif-files

Install-Module Az # for everyting Azure releated
``` 

> [!IMPORTANT] 
> Modify the `deamon.json` under `C:\ProgramData\Docker\config`
> If there is no json, create one
> at the end it has to look like that:

``` JSON
{  
    "registry-mirrors": [],  
    "insecure-registries": [],  
    "debug": false,  
    "experimental": false,  
    "group" : "docker-users",
    "storage-opts" : ["size=200G"]
}
```

> [!NOTE] 
> Everyone who wants to save the docker data on the **D** drive:
> add `"data-root": "D:\\Docker"` to the `deamon.json`

> [!NOTE] 
> you can set a dns server here for all your docker containers if you want
> add `"dns": ["8.8.8.8"]` to the `deamon.json`

-----------------------------------------------------------------

## 5. Useful but not nessessary

- sql-server-management-studio (ssms) 
    - [download](https://learn.microsoft.com/de-de/ssms/download-sql-server-management-studio-ssms?view=sql-server-ver16)
- PowerShell 7
    - [download](https://learn.microsoft.com/en-us/powershell/scripting/install/installing-powershell-on-windows)

# Verify everything is installed correctly

> [!IMPORTANT]
> Restart your Computer now.

``` PowerShell
# 1. Check your Package Manager
choco --version

# 2 Check your choco packages
git --version
gh --version

# 3. Check docker
docker --version 

# 4. Check your Powershell Modules: 
$modules = @("BCContainerHelper", "AppInsights", "XliffSync", "Az")

foreach ($module in $modules) {
    Get-module -Name $module -ListAvailable
} 
```

# Check your permissions and fix if needed

``` PowerShell
Check-BCContainerHelperPermissions -fix
```

# Further Informations
- [BCContainerHelper on GitHub](https://github.com/microsoft/navcontainerhelper)
- [BCContainerHelper CheatSheet](https://ricardopaiva.github.io/cheatsheet/business-central-bccontainerhelper-cheat-sheet/)