# Version: 2.0
| Date       | version | change                                                                                   |
| ---------- | ------- | ---------------------------------------------------------------------------------------- |
| 13.5.2024  | 1.0     | initial versioning to module                                                             |
| 27.11.2025 | 2.0     | migrate to Workload Identity Federation, make SPN secrets optional for local development |

## Providers

### required providers
```hcl
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.31.0"
    }
    azuread = {
      source  = "hashicorp/azuread"
      version = "2.30.0"
    }
  }
  ## "Backend" is used to save the state to Azure Blob in order to avoid developing conflicts. 
  backend "azurerm" {
    use_azuread_auth           = true # This flag makes TF use AD auth (RBAC) to access backend storage.
    skip_provider_registration = true
  }
}

```
### General provider
```hcl
provider "azurerm" {
  features {}
}
provider "azurerm" {
  alias           = "connectivity"
  subscription_id = "" # Connectivity subscription ID for Hub virtual network and peering
  features {}
}
provider "azurerm" {
  alias           = "management"
  subscription_id = "" # Management subscription ID for backend resources like terraform state storage and Key vault
  features {}
}

```
## Module call example
```hcl
data "azurerm_subscription" "landing_zone" {
}

module "resource_names" {
  source       = "../../../cicd_components/terraform/module_core_resource_names"
  name_prefix  = "c1"
  name_project = "example"
  name_suffix  = "dev"
}

module "example_app_dev" {
  source            = "../../../cicd_components/terraform/module_vending_machine"
  resource_names    = module.resource_names.vending_machine
  tags              = { IAC = "level_3" }
  subscription_id   = data.azurerm_subscription.landing_zone.id
  reader_groups     = [azuread_group.app_readers]
  developer_groups  = [azuread_group.app_developers]
  landing_zone_type = "subscription"
  budget = {
    first_budget_notification = {
      emails = ["example@example.fi"]
    }
    second_budget_notification = {
      emails = ["example@example.fi"]
    }
  }
  network = {
    address_space = ["10.10.1.0/24"]
    hub_vnet      = data.azurerm_virtual_network.hub
  }
  backend = {
    key_vault_id         = data.azurerm_key_vault.backend.id
    storage_account_name = data.azurerm_storage_account.backend.name
  }
  providers = {
    azurerm.landing_zone = azurerm
    azurerm.connectivity = azurerm.connectivity
    azurerm.management   = azurerm.management
  }
}

data "azuread_client_config" "current" {}

# Groups
resource "azuread_group" "app_developers" {
  display_name     = "c1-core-example-solution-developers"
  owners           = [data.azuread_client_config.current.object_id]
  security_enabled = true
  description      = "Cloud1 core terraform solution example developers group. Created by core vending machine terraform"
}
resource "azuread_group" "app_readers" {
  display_name     = "c1-core-example-solution-readers"
  owners           = [data.azuread_client_config.current.object_id]
  security_enabled = true
  description      = "Cloud1 core terraform solution example readers group. Created by core vending machine terraform"
}

data "azurerm_key_vault" "backend" {
  provider            = azurerm.management
  name                = "c1-kv-core-lvl-3"
  resource_group_name = "c1-rg-core"
}

data "azurerm_storage_account" "backend" {
  provider            = azurerm.management
  name                = "c1stcorevmtfstate"
  resource_group_name = "c1-rg-core"
}

data "azurerm_virtual_network" "hub" {
  provider            = azurerm.connectivity
  name                = "c1-vnet-hub"
  resource_group_name = "c1-rg-core-connectivity"
}

```

## Module Variables

| Variable                                | Type         | Required | Default                       | Description                                                                                                                                       |
| --------------------------------------- | ------------ | -------- | ----------------------------- | ------------------------------------------------------------------------------------------------------------------------------------------------- |
| `landing_zone_type`                     | string       | **Yes**  | -                             | Landing zone type determines if access rights are added at subscription or resource group level. Valid values: `subscription` or `resource_group` |
| `resource_names`                        | map(any)     | **Yes**  | -                             | Map including resource names. Using resource_names module is recommended                                                                          |
| `tags`                                  | map(any)     | No       | `{}`                          | Tags added to all resources                                                                                                                       |
| `location`                              | string       | No       | `"west europe"`               | Azure resource location                                                                                                                           |
| `reader_groups`                         | list(any)    | No       | `[]`                          | List including zero or more reader groups                                                                                                         |
| `developer_groups`                      | list(any)    | No       | `[]`                          | List including zero or more developer groups                                                                                                      |
| `spn_owners`                            | list(any)    | No       | `[]`                          | List including zero or more SPN owners                                                                                                            |
| `spn_graph_api_application_permissions` | list(string) | No       | `[]`                          | List including zero or more Graph API application permissions to add for the IAC service principal                                                |
| `secret_rotation_time`                  | number       | No       | `26`                          | How many days until Terraform requires SPN secret rotation                                                                                        |
| `budget`                                | object       | No       | `{ feature_enabled = false }` | Configuration object for budget. See [Budget Configuration](#budget-configuration) for details                                                    |
| `network`                               | object       | No       | `{ feature_enabled = false }` | Configuration object for networking. See [Network Configuration](#network-configuration) for details                                              |
| `backend`                               | object       | No       | `{ feature_enabled = false }` | Configuration object for backend. See [Backend Configuration](#backend-configuration) for details                                                 |
| `devops`                                | object       | No       | `{ feature_enabled = false }` | Configuration object for DevOps. See [DevOps Configuration](#devops-configuration) for details                                                    |
| `additional_cicd_spn`                   | list(object) | No       | `[]`                          | List of additional CI/CD SPN accounts. See [Additional CI/CD SPN](#additional-cicd-spn) for details                                               |

### Budget Configuration

| Field                                      | Type         | Required | Default                  | Description                                                       |
| ------------------------------------------ | ------------ | -------- | ------------------------ | ----------------------------------------------------------------- |
| `feature_enabled`                          | bool         | No       | `true`                   | Module internal switch that controls if budget is created         |
| `budget_amount`                            | number       | No       | `200`                    | Budget amount in currency units                                   |
| `time_grain`                               | string       | No       | `"Monthly"`              | Time grain for budget. Valid values: Monthly, Quarterly, Annually |
| `first_budget_notification`                | object       | No       | -                        | First budget notification configuration                           |
| `first_budget_notification.threshold`      | number       | No       | `100`                    | Threshold value for notification                                  |
| `first_budget_notification.operator`       | string       | No       | `"GreaterThanOrEqualTo"` | Comparison operator                                               |
| `first_budget_notification.threshold_type` | string       | No       | `"Forecasted"`           | Threshold type: Actual or Forecasted                              |
| `first_budget_notification.emails`         | list(string) | No       | `[]`                     | List of email addresses for notification                          |
| `first_budget_notification.contact_groups` | list(string) | No       | `[]`                     | List of contact groups for notification                           |
| `first_budget_notification.contact_roles`  | list(string) | No       | `[]`                     | List of contact roles for notification                            |
| `second_budget_notification`               | object       | No       | -                        | Second budget notification configuration (same fields as first)   |
| `second_budget_notification.threshold`     | number       | No       | `150`                    | Threshold value for second notification                           |

### Network Configuration

| Field                            | Type         | Required | Default | Description                                                      |
| -------------------------------- | ------------ | -------- | ------- | ---------------------------------------------------------------- |
| `feature_enabled`                | bool         | No       | `true`  | Module internal switch that controls if networking is created    |
| `address_space`                  | list(string) | No       | `null`  | List of address spaces for the virtual network                   |
| `firewall_ip`                    | string       | No       | `null`  | Azure Firewall IP for routing all traffic through it             |
| `gateway_exists`                 | bool         | No       | `false` | Whether a gateway exists in the hub network                      |
| `dns_servers`                    | list(string) | No       | `null`  | List of custom DNS servers                                       |
| `hub_vwan_id`                    | string       | No       | `null`  | Hub Virtual WAN ID                                               |
| `vwan_internet_security_eanbled` | bool         | No       | `true`  | Enable internet security for Virtual WAN                         |
| `ddos_plan_id`                   | string       | No       | `null`  | DDoS protection plan ID                                          |
| `create_network_watcher`         | bool         | No       | `false` | Whether to create Network Watcher                                |
| `hub_vnet`                       | object       | No       | -       | Hub virtual network configuration for peering                    |
| `hub_vnet.id`                    | string       | Yes*     | -       | Hub VNet ID (*required if hub_vnet is provided)                  |
| `hub_vnet.name`                  | string       | Yes*     | -       | Hub VNet name (*required if hub_vnet is provided)                |
| `hub_vnet.resource_group_name`   | string       | Yes*     | -       | Hub VNet resource group name (*required if hub_vnet is provided) |

### Backend Configuration

| Field                | Type   | Required | Default | Description                                                                                                                 |
| -------------------- | ------ | -------- | ------- | --------------------------------------------------------------------------------------------------------------------------- |
| `feature_enabled`    | bool   | No       | `true`  | Module internal switch that controls if backend is created for Terraform                                                    |
| `key_vault_id`       | string | No       | `null`  | Key Vault ID for storing SPN secrets. **If provided, secrets will be created and stored.** If null, federated identity only |
| `storage_account_id` | string | No       | `null`  | Storage Account ID for Terraform state container                                                                            |

### DevOps Configuration

| Field                     | Type   | Required | Default | Description                                                          |
| ------------------------- | ------ | -------- | ------- | -------------------------------------------------------------------- |
| `feature_enabled`         | bool   | No       | `true`  | Module internal switch that controls if DevOps resources are created |
| `project_id`              | string | No       | `null`  | Azure DevOps project ID                                              |
| `service_connection_name` | string | No       | `null`  | Azure DevOps service connection name                                 |

### Additional CI/CD SPN

| Field                               | Type         | Required | Default | Description                                                       |
| ----------------------------------- | ------------ | -------- | ------- | ----------------------------------------------------------------- |
| `feature_enabled`                   | bool         | No       | `true`  | Module internal switch that controls if additional SPN is created |
| `name`                              | string       | No       | `null`  | Name of the additional SPN                                        |
| `graph_api_application_permissions` | list(string) | No       | `null`  | List of Graph API application permissions for the SPN             |

## Module features
module have 3 main features.
- terraform backend storage with spn
- Networking
- budget 

### Terraform backend storage with SPN
This feature includes variable landing_zone_type and variable object backend.

landing_zone_type can have subscription or resource_group as value. This variable determines the level of access rights granted and if resource group is created for the application
```
  landing_zone_type = "subscription"
```
or

```
  landing_zone_type = "resource_group"
```

variable object backend determine the key vault for Service principal secrets and id, and storage account name for the terraform backend container creation.

Example:
```
  backend = {
    key_vault_id         = data.azurerm_key_vault.backend.id
    storage_account_name = data.azurerm_storage_account.backend.name
  }
```

### Networking
This feature includes variable object network with the desired configuration. Virtual network is not created if network variable is not given to the module. Also the values in the network variable determine what features are used. Values in network object are:

- address_space value include list of address spaces for the virtual network
- firewall_ip value is needed if there is Azure firewall in the environment and all thraffic needs to be routed trough it. The vaule is used in user defined route that can be then assosiated for the subnets as they are created.
- gateway_exists value is needed if there is a gateway in the hub network and spoke network connection want to be routed to it
- hub_vnet value is needed for the peering creation and is givend with azurerm_virtual_network data object

### Budget
This feature includes variable object budget with the desired configuration. Without the variable budget the budget for resource group or subscription will not be created. Budget have default values except for the notification receavers. So at the minium there should be emails, contact_groups or contact_roles list included in the variable object. There can be first and second alert to have two level of notification to separate escalation levels.
Example:

```
  budget = {
    budget_amount   = 200
    time_grain      = "Month"
    first_budget_notification = {
      threshold = 100
      emails = ["example@example.fi"]
    }
    second_budget_notification = {
      threshold = 150
      emails = ["example@example.fi"]
    }
  }
```

### DevOps and Authentication
This feature creates Azure DevOps service connection and service principal for CI/CD automation.

**Service Connection:** Always uses **Workload Identity Federation** (OIDC) - the modern, more secure authentication method that doesn't require secrets.

**Service Principal Secrets:** Automatically created when `backend.key_vault_id` is provided. The presence of Key Vault ID determines whether secrets are needed.

**Secret Creation Logic:**
- **With Key Vault** (`backend.key_vault_id` provided):
  - SPN secrets are created
  - Both secret and client ID stored in Key Vault
  - Developer group RBAC assigned for Key Vault access
  - Secret rotation managed by `secret_rotation_time` variable (default: 26 days)
  - Use case: Local development with secret-based authentication

- **Without Key Vault** (`backend.key_vault_id = null`):
  - No secrets created
  - Federated identity only
  - No Key Vault dependency
  - Simpler, more secure setup
  - Use case: Pure CI/CD with OIDC authentication

**Migration Note:** If you previously used the backend Key Vault only for Terraform state and not for SPN secrets, you can now omit `key_vault_id` to use federated identity only.

Example with Key Vault (secrets enabled):
```hcl
  backend = {
    key_vault_id       = data.azurerm_key_vault.backend.id
    storage_account_id = data.azurerm_storage_account.backend.id
  }
  devops = {
    feature_enabled = true
    project_id      = "12345678-1234-1234-1234-123456789abc"
  }
```

Example without Key Vault (federated identity only):
```hcl
  backend = {
    storage_account_id = data.azurerm_storage_account.backend.id
    # key_vault_id omitted - no secrets will be created
  }
  devops = {
    feature_enabled = true
    project_id      = "12345678-1234-1234-1234-123456789abc"
  }
```

Example with additional SPN:
```hcl
  backend = {
    key_vault_id       = data.azurerm_key_vault.backend.id  # Secrets created for all SPNs
    storage_account_id = data.azurerm_storage_account.backend.id
  }
  additional_cicd_spn = [
    {
      feature_enabled                   = true
      name                              = "example-additional-spn"
      graph_api_application_permissions = ["User.Read.All"]
    }
  ]
```
