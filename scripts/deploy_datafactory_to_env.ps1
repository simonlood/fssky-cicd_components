param(
    [Parameter(Mandatory = $True)][string]$environment_type,
    [Parameter(Mandatory = $True)][string]$resource_group_name,
    [Parameter(Mandatory = $True)][string]$data_factory_name,
    [Parameter(Mandatory = $True)][string]$data_factory_root_path
)
## The script assumes that Cloud1 solution initialization has been made and following environment variables are set:
# ARM_SUBSCRIPTION_ID
# ARM_TENANT_ID

## How to use from local environment
## ..\cicd_components\scripts\deploy_datafactory_to_env.ps1 -environment_type "test" -data_factory_name "cloud1-dp-adf-test" -resource_group "cloud1-dp-rg-test" -data_factory_root_path ".\datafactory\"

## Documentation for the adf deplyment library can be found from 
## https://github.com/SQLPlayer/azure.datafactory.tools

## For debugging
# $resource_group_name_name = "c1-dp-rg-$environment_type"
# $data_factory_name = "c1-dp-adf-$environment_type"
# $data_factory_root_path = "C:\code\c1_datahub\dataplatform\datafactory"

## 
if(-not (Get-Module Az.DataFactory -ListAvailable)){
    Install-Module Az.DataFactory -Scope CurrentUser -Force
    }
if(-not (Get-Module azure.datafactory.tools -ListAvailable)){
    Install-Module azure.datafactory.tools -Scope CurrentUser -Force
    Import-Module -Name azure.datafactory.tools
    }

$context = Get-AzContext 
if (!$context)   
{
    Write-Host "pwsh az has not been connected. Connecting.."
    Connect-AzAccount -Subscription $env:ARM_SUBSCRIPTION_ID -Tenant $env:ARM_TENANT_ID
}

$Location = "WestEurope"

## Creates a new options-object
$opt = New-AdfPublishOption
## Add Exclusions for objects managed with Terraform
$opt.Excludes.Add("managedPrivateEndpoint.*", "")
$opt.Excludes.Add("managedVirtualNetwork*.*", "")
$opt.Excludes.Add("factory*.*", "")
$opt.Excludes.Add("integrationruntime.*", "")

## Only "tf-" prefixed linked services are excluded. Others are managed with ADT repository
$opt.Excludes.Add("linkedService.tf*", "")

## Excludes all temp -files that ADF sometimes leaves in repository
$opt.Excludes.Add("*.~*", "")

## Deployment will clean up ADF Objects that are removed from source code. However it will not touch to excluded objects (that are managed with TF) because of these settings:
$opt.DeleteNotInSource = $true
$opt.DoNotDeleteExcludedObjects = $true

Write-Host "opt-object is set as"
$opt
## Actual deployment run:
Publish-AdfV2FromJson `
    -RootFolder "$data_factory_root_path" `
    -ResourceGroupName "$resource_group_name"`
    -DataFactoryName "$data_factory_name"`
    -Location "$Location"`
    -Option $opt `
    -Stage $environment_type
