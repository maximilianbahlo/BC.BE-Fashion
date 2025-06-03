# DO NOT MODIFY!
# if you need other params, please create another config file - thanks :)

####### 1. Personal Parameters #######
$Username = "$env:username"
$credential = Get-Credential -UserName $Username -Message "Enter Your Password ... "
$containerName = "Cronus26-1"
$authMethode = "Windows" # Windows, UserPassword

$projectPath = "D:\Apps\Cronus"
$licensePath = "D:\Apps\Cronus\license"
$artifactPath = "D:\Apps\Cronus\artifacts"
$sourcePath = "D:\Repos"

####### 2. Project Parameters #######
$global:PARAMS_PROJECT = @{
    customerName    = "Be-Terna"
    ManagerName     = "BC DACH Dev"
    ManagerEmail    = "BCDev@be-terna.com"
    projectPlatform = "GitHub" # GitHub, AzureDevOps, LocalDir
}

####### 3. Environment Parameters #######
$global:PARAMS_ARTIFACT = @{
    version            = "26.1" # not needed for NextMinor/NextMajor
    country            = "de" # w1, us, ...
    type               = "Sandbox" # Sandbox, OnPrem
    select             = "Latest" # Latest, NextMajor, NextMinor, Current, All, Closet
    accept_insiderEula = $true
}

$global:PARAMS_CONTAINER = @{
    containerName            = $containerName
    auth                     = $authMethode
    ###### Optional #######
    # artifactUrl              = # will be set on step 03
    # licenseFile              = # will be set on step 03
    credential               = $credential
    useSSL                   = $false 
    installCertificateOnHost = $false # only true if you want to use SSL
    includeTestToolkit       = $true # set $false if you use FN-DB
    includeTestLibrariesOnly = $true # set $false if you use FN-DB
    dns                      = "8.8.8.8"
    shortcuts                = "None"
    isolation                = "hyperv"
    assignPremiumPlan        = $false
    multitenant              = $false
    ####### DO NOT CHANGE #######
    accept_eula              = $true
    accept_insiderEula       = $true
    accept_outdated          = $true
    updateHosts              = $true
    useBestContainerOS       = $true
    alwaysPull               = $true
}

$global:PARAMS_EXTERNAL_DB = @{
    active             = $false # set to $true if you want to use an external SQL DB only
    databaseServer     = "host.containerhelper.internal,1433"
    databaseName       = "DB_NAME"
    databaseInstance   = "SQLEXPRESS"
    databaseCredential = New-Object pscredential "sa", (ConvertTo-SecureString -String "Nlsystem!1" -AsPlainText -Force)
}

$global:PARAMS_REPOS = @(
    "https://github.com/BE-terna-OneBC/BC.BE-Fashion.git"
)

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