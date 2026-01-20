<#
This script approves Pending Private endpoint connections from given json file (contains reseourceIds for ADF endpoint resources) that can be created with terraform.
It can be used to automate ADF managed endpoints that cannot be auto approved when provisioned with Terraform.
Without approval ADF managed integration runtime cannot access the resource private endpoint and the ADF LinkedService connection test fails.

How to use:
run following pwsh command in '\dataplatform\terraform' folder, after running terraform with output resource:
    & '..\..\cicd_components\scripts\approve_adf_managed_endpoints.ps1' -private_endpoints_json_file '.\tf_output_adf_private_endpoint_resources.json'

#>


[CmdletBinding()]
param (
    [Parameter(Mandatory = $true)]
    [String]
    $private_endpoints_json_file
)


function approve_pending_private_endpoint_connection_requests_for_resourceid {
    param (
        [Parameter(Mandatory = $true)]
        [String]
        $ResourceId
    )
	$Resource = Get-AzResource -ResourceId $ResourceId
	$name = $Resource.Name
	if ($Resource) {
	    Write-Output "Getting Private Link Endpoint Connection for $name"
	    $ResourcePendingConnection = Get-AzPrivateEndpointConnection -PrivatelinkResourceId $Resource.ResourceId | Where-Object -FilterScript {$_.PrivateLinkServiceConnectionState.Status -EQ 'Pending'}
	    if ($ResourcePendingConnection) {
	        Write-Output "Approving all Private Link Endpoint Connections"
	        foreach ($Connection in $ResourcePendingConnection)
	        {
	            Approve-AzPrivateEndpointConnection -ResourceId $Connection.Id
	        }
	    }
	    else
	    {
	        Write-Output "No pending connections for $name"
	    }
	}
	else
	{
	    Write-Output "No resource found with id: $ResourceId"
	}
}

## Read terraforms output json as Hashtable
$private_endpoints_from_terraform = ConvertFrom-Json -AsHashtable -InputObject (Get-Content $private_endpoints_json_file)

foreach ($endpoint in $private_endpoints_from_terraform.GetEnumerator()) {
    Write-Host $endpoint.Name
    approve_pending_private_endpoint_connection_requests_for_resourceid -ResourceId $endpoint.Value
}