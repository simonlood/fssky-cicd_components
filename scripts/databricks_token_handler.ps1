
## This script uses service principals (f.ex Azure devops AzureCLI -task) credentials to aquire AAD tokens and then uses the AAD tokens to get a databricks token through workspace api.
## Requires that the used SP is contributor or owner of the given workspace.
## The databricks token is set as azure devops pipeline variable using task.setvariable interface.


param(
	[parameter(Mandatory = $true)] [String] $resource_group_name,
	[parameter(Mandatory = $true)] [String] $databricks_workspace_name,
	[parameter(Mandatory = $true)] [String] $databricks_location,
	[parameter(Mandatory = $true)] [String] $subscription_id
)
## Script scoped variables for different tokens.
$AAD_MANAGEMENT_ENDPOINT_TOKEN = $null
$AAD_DATABRICKS_TOKEN = $null
$DATABRICKS_ACCESS_TOKEN = $null

function get_aad_tokens {
	# Get tokens for Databricks workspace and Azure management
	$script:AAD_DATABRICKS_TOKEN = (az account get-access-token --resource 2ff814a6-3304-4ab8-85cb-cd0e6f879c1d |ConvertFrom-Json).accessToken
	write-host "Databricks Access token has been created"
	
	#Azure AD management endpoint access token
	$script:AAD_MANAGEMENT_ENDPOINT_TOKEN = (az account get-access-token --resource 'https://management.core.windows.net/' |ConvertFrom-Json).accessToken
	write-host "Azure AD Access token has been created"	
}

function get_databricks_token {
	# Create auth headers for authorization request to databricks workspace
	$resource_id = "/subscriptions/$subscription_id/resourceGroups/$resource_group_name/providers/Microsoft.Databricks/workspaces/$databricks_workspace_name"

	$headers = @{
		Authorization="Bearer $script:AAD_DATABRICKS_TOKEN"
		"X-Databricks-Azure-SP-Management-Token"=$script:AAD_MANAGEMENT_ENDPOINT_TOKEN
		"X-Databricks-Azure-Workspace-Resource-Id"=$resource_id
	}
	$payload = @{
		comment= "This token is generated for pipeline/ CICD usage for service principal"
		lifetime_seconds = 900
	}| ConvertTo-Json

	Write-Host "Using databricks resource-ID:"
	Write-Host $resource_id

	$databricks_url = "https://$databricks_location.azuredatabricks.net/api/2.0"
	# Make authorization request for service principal using Azure management token.
	$response = (Invoke-WebRequest -Uri $databricks_url"/token/create" -Method Post -Headers $headers -Body $payload -ContentType "application/json").Content | ConvertFrom-Json
	$script:DATABRICKS_ACCESS_TOKEN = $response.token_value

	write-host "Authorization request to databricks workspace has been completed"
	
}

## Script logic
get_aad_tokens
get_databricks_token
write-host "##vso[task.setvariable variable=dbw-access-token]$DATABRICKS_ACCESS_TOKEN"
