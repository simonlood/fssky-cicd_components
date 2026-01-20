## Providers

### Required providers
```
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.83.0"
    }
  }
  ## "Backend" is used to save the state to Azure Blob in order to avoid developing conflicts. 
  backend "azurerm" {
    use_azuread_auth = true # This flag makes TF use AD auth (RBAC) to access backend storage.
  }
}
```

# module_app_service
```
module "example_apps" {
  source                     = "../../cicd_components/terraform/module_app_service"
  naming_prefix              = "c1-exple"
  naming_suffix              = "dev"
  resource_group_name        = azurerm_resource_group.rg.name
  location                   = azurerm_resource_group.rg.location
  private_endpoint_subnet_id = azurerm_subnet.private_connection.id
  workspace_id               = azurerm_log_analytics_workspace.example_app.id
  key_vault_id               = azurerm_key_vault.apps.id
  app_service_plan = {
    app_service_plan_sku_name = "B1"
  }
  app_services               = local.app_services
}
```

All base level variables are mandatory

| Name                       | Usage description                                          |
|----------------------------|------------------------------------------------------------|
| naming_prefix              | prefix for resource names                                  |
| naming_suffix              | suffix for resource names                                  |
| resource_group_name        | resource group name for all resources                      |
| location                   | region to deploy all resources                             |
| private_endpoint_subnet_id | subnet to deploy all private endpoints                     |
| workspace_id               | log analytics workspace to use for the application insight |
| key_vault_id               | Key vault to use for web apps                              |
| app_services               | list of objects with web app configurations                |
| app_service_plan           | objects with app service plan settings for web apps app    |

## Service Plans

Service plan creation is depended on operating system of the apps.
- Windows service plan will be created if windows_app_service_plan variable object is given
- Linux service plan will be created if linux_app_service_plan variable object is given
- If there is Linux and Windows apps. Both Windows and Linux plans variable object needs to be given to the module


| Name                                         | Usage description                                                                                                                                                                                                                                        | Mandatory |
|----------------------------------------------|----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|-----------|
| app_service_plan_sku_name                    | The SKU for the plan. Possible values include B1, B2, B3, D1, F1, I1, I2, I3, I1v2, I2v2, I3v2, I4v2, I5v2, I6v2, P1v2, P2v2, P3v2, P0v3, P1v3, P2v3, P3v3, P1mv3, P2mv3, P3mv3, P4mv3, P5mv3, S1, S2, S3, SHARED, EP1, EP2, EP3, WS1, WS2, WS3, and Y1. | True      |
| app_service_environment_id                   | The ID of the App Service Environment to create this Service Plan in.                                                                                                                                                                                    | False     |
| maximum_elastic_worker_count_in_elastic_plan | The maximum number of workers to use in an Elastic SKU Plan. Cannot be set unless using an Elastic SKU.                                                                                                                                                  | False     |
| worker_count_in_plan                         | The number of Workers (instances) to be allocated.                                                                                                                                                                                                       | False     |
| per_site_scaling_enabled                     | Should per-site scaling be enabled? Defaults to false.                                                                                                                                                                                                   | False     |
| zone_balancing_enabled                       | Should the Service Plan balance across Availability Zones in the region. Changing this forces a new resource to be created.                                                                                                                              | False     |

## app_services variables

app_services variable is list of objects that can be used for example from locals like below. Notice that vnet_integration_subnet_id must be same for all Linux apps and same for all the windows apps. Linux and Windows apps cannot share the same vnet integration subnet, but all app in same plan (Linux or Windows) must use the same integration subnet.

```
locals {
  app_services = [
    {
      application_registration_client_id = "6422c760-6cd7-44f2-9ca8-1e86aff86ea3"
      app_service_name                   = "app1111"
      os_type                            = "Linux"
      vnet_integration_subnet_id         = azurerm_subnet.vnet_integration.id
      client_secret_setting_name         = "CLIENT_SECRET_VALUE"
      application_stack = {
        dotnet_version = "8.0"
      }
      app_settings = { "CLIENT_SECRET_VALUE" = "test" }
    },
    {
      application_registration_client_id = "6422c760-6cd7-44f2-9ca8-1e86aff86ea3"
      app_service_name                   = "app333333"
      os_type                            = "Windows"
      vnet_integration_subnet_id         = azurerm_subnet.vnet_integration2.id
      client_secret_setting_name         = "CLIENT_SECRET_VALUE"
      application_stack = {
        dotnet_version = "v8.0"
      }
      app_settings = { "CLIENT_SECRET_VALUE" = "${data.azurerm_key_vault_secret.client_secret.value}" }
    },
    {
      application_registration_client_id = "6422c760-6cd7-44f2-9ca8-1e86aff86ea3"
      app_service_name                   = "app44444"
      os_type                            = "Windows"
      vnet_integration_subnet_id         = azurerm_subnet.vnet_integration2.id
      client_secret_setting_name         = "CLIENT_SECRET_VALUE"
      application_stack = {
        dotnet_version = "v8.0"
      }
      app_settings = { "CLIENT_SECRET_VALUE" = "${data.azurerm_key_vault_secret.client_secret.value}" }
    }
  ]
}
```

| Name                                 | Usage description                                                                                                                                    | Mandatory |
|--------------------------------------|------------------------------------------------------------------------------------------------------------------------------------------------------|-----------|
| app_service_name                     | name for the app                                                                                                                                     | True      |
| os_type                              | Operating system for the app. Can be Windows or Linux                                                                                                | True      |
| vnet_integration_subnet_id           | Subnet id for the app integration. Used for outgoing connections from the app. Must be separate                                                      | True      |
| application_stack                    | Development languages used in app                                                                                                                    | True      |
| app_settings                         | app settings added to the app                                                                                                                        | False     |
| application_registration_client_id   | The Client ID value from the application registration in Entra ID that that is linked to this App Service.                                           | True      |
| client_secret_setting_name           | The App Setting name that contains the client secret of the Client. NOTE: A setting with this name must exist in app_settings to function correctly. | *True     |
| client_secret_certificate_thumbprint | The thumbprint of the certificate used for signing purposes. NOTE: A setting with this name must exist in app_settings to function correctly.        | *True     |
| jwt_allowed_groups                   | A list of Allowed Groups in the JWT Claim.                                                                                                           | True      |
| jwt_allowed_client_applications      | A list of Allowed Client Applications in the JWT Claim.                                                                                              | False     |
| allowed_groups                       | The list of allowed Group Names for the Default Authorization Policy.                                                                                | False     |
| allowed_identities                   | The list of allowed Identities for the Default Authorization Policy.                                                                                 | False     |
| allowed_applications                 | The list of allowed Applications for the Default Authorization Policy.                                                                               | False     |
| allowed_audiences                    | Specifies a list of Allowed audience values to consider when validating JWTs issued by Azure Active Directory.                                       | False     |
| login_parameters                     | Login parameters for the Azure Active Directory authentication provider.                                                                             | False     |

*client_secret_setting_name or client_secret_certificate_thumbprint must be specified, not both!
