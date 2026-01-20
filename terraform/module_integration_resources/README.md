## Providers

### Required providers
```
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 4.7.0"
    }
    azapi = {
      source  = "azure/azapi"
      version = "~> 2.0.1"
    }
  }
}

  ## "Backend" is used to save the state to Azure Blob in order to avoid developing conflicts. 
  backend "azurerm" {
    use_azuread_auth = true # This flag makes TF use AD auth (RBAC) to access backend storage.
  }
}
```

## Data

### Client config & subscription
```
data "azurerm_subscription" "current" {}
data "azurerm_client_config" "current" {}
```
# module_integration_resources
```
module "integration_resources" {
  source              = "../../cicd_components/terraform/module_integration_resources"
  resource_names      = module.resource_names.outputs.names
  resource_group_name = azurerm_resource_group.integration.name
  location            = azurerm_resource_group.integration.location
  key_vault           = azurerm_key_vault.keyvault.id
}
```
## Optional component configuration

### Application Insight

workspace_id must be provided to enable workspace based application insight.
```
application_insights = {
  workspace_id = azurerm_log_analytics_workspace.example.id
}
```

### Service Plans

Service plan creation is depended on function_app and logic_app variables.
- Workflow service plan will be created if logic apps without app_service_id are specified
- Windows service plan will be created if function apps without app_service_id and os_type = "Windows" are specified 
- Linux service plan will be created if function apps without app_service_id and os_type = "Linux" are specified 

If optional variables are not provided for service plans, SKUs will default to Y1 for Linux and Windows plans and WS1 for workflow plan.

```
app_service_plan_linux = {
  sku_name = "Y1"
}
app_service_plan_windows = {
  sku_name = "Y1"
}
app_service_plan_workflow = {
  sku_name                 = "WS1"
  per_site_scaling_enabled = false
}
```

### Storage Account Logs

If private_endpoint_subnet_id is provided Blob, File, Queue, Table private endpoints will be created for log storage.
allow_public_endpoint = true # Control if public endpoints are enabled from storage account. If set to false private_endpoint_subnet_id must be included.

```
storage_account_logs = {
  account_tier               = "Standard"
  account_replication_type   = "LRS"
  private_endpoint_subnet_id = azurerm_subnet.private_endpoint.id
  allow_public_endpoint      = true
}
```

### Function Apps

Function app configuration is passed as list of objects to integration resources module.
If private_endpoint_subnet_id and private_endpoint_name variables are specified module will create private endpoint for the function app.
Vnet integration can be applied by providing vnet_integration_subnet_id variable and vnet route all can be turned on by setting site_config.vnet_route_all_enabled = true.
Function app can be hosted on shared app service plan by providing app_service_id variable.

```
function_apps = [
  {
    function_app_name = "${local.ENVIRONMENT_VARIABLES.NAME_PREFIX}-func-finance-${var.ENVIRONMENT_TYPE}"
    app_settings = {
      "ENVIRONMENT_TYPE"         = "${var.ENVIRONMENT_TYPE}"
      "FUNCTIONS_WORKER_RUNTIME" = "dotnet"
    }
    os_type                     = "Windows"
    functions_extension_version = "~4"
  },
  {
    function_app_name = "${local.ENVIRONMENT_VARIABLES.NAME_PREFIX}-func-hr-${var.ENVIRONMENT_TYPE}"
    app_settings = {
      "ENVIRONMENT_TYPE" = "${var.ENVIRONMENT_TYPE}"
    }
    os_type                     = "Linux"
    private_endpoint_subnet_id  = azurerm_subnet.private_endpoint.id #Optional
    private_endpoint_name       = "${local.ENVIRONMENT_VARIABLES.NAME_PREFIX}-func-hr-pe-${var.ENVIRONMENT_TYPE}" #Optional"
    functions_extension_version = "~4"
    vnet_integration_subnet_id  = azurerm_subnet.function_app.id #Optional
    app_service_id              = azurerm_service_plan.shared.id 
    site_config = {
      always_on              = true
      vnet_route_all_enabled = true
      application_stack = {
        python_version = "3.9"
      }
    }
  }
]
```

### Logic Apps

Logic app configuration is passed as list of objects to integration resources module.
If private_endpoint_subnet_id and private_endpoint_name variables are provided module will create private endpoint for the logic app.
Vnet integration can be applied by providing vnet_integration_subnet_id variable and vnet route all can be turned on by setting site_config.vnet_route_all_enabled = true.
Logic app can be hosted on shared app service plan by providing app_service_id variable.
```
logic_apps = [
  {
    logic_app_name = "${local.ENVIRONMENT_VARIABLES.NAME_PREFIX}-logic-finance-${var.ENVIRONMENT_TYPE}"
    app_settings = {
      "ENVIRONMENT_TYPE"  = "${var.ENVIRONMENT_TYPE}"
    }
    app_service_id = azurerm_service_plan.app_service_plan_workflow.id #Optional
  },
  {
    logic_app_name = "${local.ENVIRONMENT_VARIABLES.NAME_PREFIX}-logic-hr-${var.ENVIRONMENT_TYPE}"
    app_settings = {
      "ENVIRONMENT_TYPE" = "${var.ENVIRONMENT_TYPE}"
    }
    private_endpoint_subnet_id = azurerm_subnet.private_endpoint.id #Optional
    private_endpoint_name      = "${local.ENVIRONMENT_VARIABLES.NAME_PREFIX}-logic-hr-pe-${var.ENVIRONMENT_TYPE}" #Optional
    vnet_integration_subnet_id = azurerm_subnet.logic_app.id #Optional
    site_config = {
      vnet_route_all_enabled = true
    }
  }
]
```