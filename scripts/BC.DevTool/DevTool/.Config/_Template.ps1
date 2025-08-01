####### 1. Personal Parameters #######
$Username = "YourName" # the username for your container (Windows or UserPassword)
$credential = Get-Credential -UserName $Username -Message "Enter Your Password ... "
$containerName = "container-name" # the name of your container, e.g. "cronus" or "cronus-test"
$authMethode = "Windows" # Windows, UserPassword

$projectPath = "Path\To\Your\Folder" 
$licensePath = "Path\To\Your\Folder\license"
$sourcePath = "Path\To\Your\Folder\source"
$artifactPath = "Path\To\Your\Folder\artifacts"

####### 2. Project Parameters #######
$global:PARAMS_PROJECT = @{
    customerName         = "TheNameOfTheCustomerProject" # or be-terna if this is for a product
    ManagerName          = "ManagerName" # to have a contact person
    ManagerEmail         = "ManagerEmail" # to have a contact person
    projectPlatform      = "AzureDevOps" # GitHub, AzureDevOps, LocalDir
    # For AzureDevOps (works only with univsersal packages):
    azureTenantId        = "tenantID"
    azureOrganizationURL = "https://dev.azure.com/Orga"
    scope                = "project"
    projectID            = "ProjectID_or_Name"
    feed                 = "feedName"
    packageName          = @("package1") # use @("package1", "package2") for multiple packages
    version              = "*" # use "*" to get the latest version
    # GitHub
}

# Defines the repositories you want to clone
$global:PARAMS_REPOS = @(
    "https://github.com/BE-terna-OneBC/BC.BE-Fashion.git",
    "https://github.com/BE-terna-OneBC/BC.Commerce-Interface.git"
)

####### 3. Environment Parameters #######
$global:PARAMS_ARTIFACT = @{
    version            = "26.0" # not needed for NextMinor/NextMajor
    country            = "de" # w1, us, ...
    type               = "Sandbox" # Sandbox, OnPrem
    select             = "Latest" # Latest, NextMajor, NextMinor, Current, All, Closet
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
    useSSL                   = $false 
    installCertificateOnHost = $false # only true if you want to use SSL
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

$global:PARAMS_METADATA = @{
    version = "1.0.2"
    support = "https://github.com/BE-terna-OneBC/BC.DevTool/issues"
    wiki    = "https://github.com/BE-terna-OneBC/BC.DevTool/wiki"
}
