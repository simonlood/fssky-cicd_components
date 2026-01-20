param(
    [Parameter(Mandatory = $True)][string]$tenantId,
    [Parameter(Mandatory = $True)][string]$scopeSubscriptionId,
    [Parameter(Mandatory = $True)][string]$scopeResourceGroup,
    [Parameter(Mandatory = $True)][string]$scopeName,
    [Parameter(Mandatory = $True)][string]$linkedResource
)

try {
    Install-module az.accounts -allowclobber -force -scope:CurrentUser -erroraction stop
    Import-Module Az.Accounts
}
catch {
    Write-Host "Failed to load required modules"
    Write-Host "Error: $_"
    $output = Get-PSRepository | ConvertTo-Json -Depth 5
    Write-Host $output
    throw "Error loading modules."
}

# login
$servicePrincipalSecret = ConvertTo-SecureString -String $env:servicePrincipalKey -AsPlainText -Force
$Credential = New-Object -TypeName System.Management.Automation.PSCredential -ArgumentList $env:servicePrincipalId, $servicePrincipalSecret
Connect-AzAccount -ServicePrincipal -TenantId $tenantId -Credential $Credential -SubscriptionId $scopeSubscriptionId

# select subscription
Select-AzSubscription -SubscriptionId $scopeSubscriptionId

# Create random name for linked resource to scope
$random = Get-Random -Minimum 1000000000000 -Maximum 1999999999999
$name = $linkedResource.split("/")[-1] + "-" + $random

$scopes = ''
$scopes = az monitor private-link-scope scoped-resource list -g $scopeResourceGroup --scope-name $scopeName | ConvertFrom-Json
$scopeLinkedResources = $scopes | Where-Object LinkedResourceId -EQ $linkedResource
# Check if scope exist for linked resrouce and create one if there is not one already
if ( $scopeLinkedResources ) 
{
    'Scope already exist'
} else {
    'creating scope:' + $linkedResource
    az monitor private-link-scope scoped-resource create -g $scopeResourceGroup -n $name --scope-name $scopeName --linked-resource $linkedResource
}
