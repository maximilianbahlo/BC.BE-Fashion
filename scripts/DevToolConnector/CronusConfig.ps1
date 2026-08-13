####### 1. Personal Parameters #######
$Username = "$env:username" # the username for your container (Windows or UserPassword). Change if you are using UserPassword
$credential = Get-Credential -UserName $Username -Message "Enter Your Password ... "
$containerName = "Cronus28-4" # Allowed characters are letters (a-z), numbers (0-9) and dashes (-); Container name should not exceed 15 characters
$authMethode = "Windows" # Windows, UserPassword

$projectPath = "C:\Apps\Cronus28-4" # path where the project folder will be created
$licensePath = "C:\Apps\Cronus28-4\license" # path where your license file is stored
$artifactPath = "C:\Apps\Cronus28-4\artifacts" # path where the downloaded artifacts will be stored
$sourcePath = "C:\Repos\" # path where your repositories will be cloned

####### 2. Project Parameters #######
$global:PARAMS_PROJECT = @{
    customerName         = "BE-terna" # or be-terna if this is for a product
    ManagerName          = "BC DACH Dev" # to have a contact person
    ManagerEmail         = "BCDev@be-terna.com" # to have a contact person
    projectPlatform      = "GitHub" # GitHub, AzureDevOps, LocalDir
    # For AzureDevOpsNuGet (works only with NuGet packages):
    # nugetSource          = "https://pkgs.dev.azure.com/{YourOrganization}/_packaging/{YourFeedName}/nuget/v3/index.json" 
    # nugetPackageName     = @("package1") # use @
    # For AzureDevOps (works only with universal packages):
    # azureTenantId        = "tenantID"
    # azureOrganizationURL = "https://dev.azure.com/Orga"
    # scope                = "project"
    # projectID            = "ProjectID_or_Name"
    # feed                 = "feedName"
    # packageName          = @("package1") # use @("package1", "package2") for multiple packages
    # version              = "*" # use "*" to get the latest version
}

# Defines the repositories you want to clone
# IMPORTANT: Your Project you want to build and get the dependencies for has to be the first one in the following list. 
$global:PARAMS_REPOS = @(
    "https://github.com/BE-terna-OneBC/BC.BE-Fashion.git" # With this you will get the dependencies for the Fashion Repo.
) 

# Feature Keys
$global:PARAMS_FEATURES = @{
    appSourceCopAnalyzer = $true
}

####### 3. Environment Parameters #######
$global:PARAMS_ARTIFACT = @{
    version            = "28.4" # not needed for NextMinor/NextMajor
    country            = "de" # w1, us, ...
    type               = "Sandbox" # Sandbox, OnPrem
    select             = "Latest" # Latest, NextMajor, NextMinor, Current, All, Closest
    accept_insiderEula = $true
}

###### Optional (Change only if you know what you do!) #######
$global:PARAMS_CONTAINER = @{
    containerName            = $containerName
    auth                     = $authMethode
    # artifactUrl              = # will be set on step 03
    # licenseFile              = # will be set on step 03
    credential               = $credential
    assignPremiumPlan        = $true
    useSSL                   = $true 
    installCertificateOnHost = $true # only true if you want to use SSL
    includeTestToolkit       = $true # set $false if you use FN-DB or External DB
    includeTestLibrariesOnly = $true # set $false if you use FN-DB or External DB
    dns                      = "8.8.8.8"
    shortcuts                = "None"
    isolation                = "hyperv"
    multitenant              = $false
    accept_eula              = $true
    accept_insiderEula       = $true
    accept_outdated          = $true
    updateHosts              = $true
    useBestContainerOS       = $true
    alwaysPull               = $true
}

# Defines parameters you need to connect to an external SQL Server on your host machine
# Set 'active' to $true if you want to use an external SQL DB.
$global:PARAMS_EXTERNAL_DB = @{
    active             = $false
    databaseServer     = "host.containerhelper.internal,1433"
    databaseName       = "DB_NAME"
    databaseInstance   = "SQLEXPRESS"
    databaseCredential = New-Object pscredential "sa", (ConvertTo-SecureString -String "Nlsystem!1" -AsPlainText -Force)
}

####### DO NOT CHANGE #######
####### 4. Constants #######
$global:PARAMS_PATHS = @{
    project   = $projectPath
    license   = $licensePath
    source    = $sourcePath
    artifacts = $artifactPath
    shortcuts = "$projectPath\shortcuts"
    # add more paths if needed
}

$global:PARAMS_FEATURES = @{
    appSourceCopAnalyzer = $true # set to $true to enable AppSourceCop configuration update
}

$global:PARAMS_METADATA = @{
    version = "1.0.7"
    support = "https://github.com/BE-terna-OneBC/BC.DevTool/issues"
    wiki    = "https://github.com/BE-terna-OneBC/BC.DevTool/wiki"
}
