Param([Hashtable] $parameters)

# Dot-source so BcContainerHelper's class methods resolve $script: variables in the caller's script scope.
. (Join-Path $PSScriptRoot '../../../scripts/PipelineInitialize.ps1') -parameters $parameters
