#--------------------------------------------------------------
# Script for setting logic app standard application settings 
#--------------------------------------------------------------
param
(
    [string] $resourceGroupName,
    [string] $logicAppName,
    $appSettings
)

# Install-Module -Name Az -AllowClobber -Scope CurrentUser -force

$subscriptionId = $env:ARM_SUBSCRIPTION_ID
$tenantId = $env:ARM_TENANT_ID
$clientId = $env:ARM_CLIENT_ID
$secret = $env:ARM_CLIENT_SECRET

$appSettingsJson = $appSettings | ConvertTo-Json 

# Set app settings
az login --service-principal -u $clientId -p $secret --tenant $tenantId
az account set --subscription $subscriptionId
az functionapp config appsettings set --name $logicAppName --resource-group $resourceGroupName --settings $appSettingsJson