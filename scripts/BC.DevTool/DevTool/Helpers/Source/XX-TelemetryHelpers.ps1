class AppInsights {
    $ConnectionStringKey = "fb694f3b-a35c-4205-ba43-52dbc18230a2"
    $EventMapping = @{
        "00-SetParameters"          = "BE-Dev-000" 
        "01-SetupProject"           = "BE-Dev-001" 
        "02-CloneRepos"             = "BE-Dev-002" 
        "03-CreateContainer"        = "BE-Dev-003" 
        "04-DownloadArtifacts"      = "BE-Dev-004" 
        "05-PublishAppsInContainer" = "BE-Dev-005" 
    }

    AppInsights() {
    }

    SendTrace([string]$message, [Hashtable]$properties) {
        Import-Module AppInsights -ErrorAction SilentlyContinue
        Send-AppInsightsTrace `
            -Message $message `
            -Severity Information `
            -InstrumentationKey $this.ConnectionStringKey `
            -Properties @{ CustomProperty = $properties } 
    }
    [String] GetEventID($functionName) {
        return $this.EventMapping[$functionName]
    }

    [Hashtable] GetDefaultProperties($eventID, $functionName, $status) {
        return @{
            "OS"          = [System.Environment]::OSVersion.VersionString
            "MachineName" = [System.Environment]::MachineName
            "EventId"     = "$eventID"
            "Function"    = "$functionName"
            "Status"      = "$status"
        }
    }
}

function Send-Trace {
    param(
        [string]$functionName,
        [ValidateSet("Success", "Error", "Warning", "Task")]
        [string]$status = "Success",
        [string]$message,
        [Hashtable]$properties
    )
    $trace = [AppInsights]::new()
    $properties += $trace.GetDefaultProperties(
        $trace.GetEventID(
            ($functionName -replace "^(.*?).ps1", '$1')
        ), 
        $functionName, 
        $status
    )


    switch ($status) {
        "Success" {
            $message = "$functionName finished successfully"

            $TEMP_PARAMS_CONTAINER = $PARAMS_CONTAINER.Clone()
            $TEMP_PARAMS_CONTAINER.Remove("credential")

            $TEMP_PARAMS_EXTERNAL_DB = $PARAMS_EXTERNAL_DB.Clone()
            $TEMP_PARAMS_EXTERNAL_DB.Remove("databaseCredential")

            $properties["PARAMS_PROJECT"] = $PARAMS_PROJECT
            $properties["PARAMS_ARTIFACT"] = $PARAMS_ARTIFACT
            $properties["PARAMS_CONTAINER"] = $TEMP_PARAMS_CONTAINER
            $properties["PARAMS_EXTERNAL_DB"] = $TEMP_PARAMS_EXTERNAL_DB
            $properties["PARAMS_REPOS"] = $PARAMS_REPOS
            $properties["PARAMS_METADATA"] = $PARAMS_METADATA
        }
        "Error" {
            $message = "$functionName failed"
        }
        "Warning" {
            $message = "$functionName encountered a warning"
        }
        "Task" {
            $message = "$functionName executed"
        }
        default {
            $message = "$functionName executed"
        }
    }

    $trace.SendTrace($message, $properties)
}