# get Subnets module
This module is used to provide subnet ip address with subscription name, virtual network name and subnet name.
## locals example
make map per subscription. It should include "key = value" pairs of virtual network name as key and its resource group name as value.
```
locals {
  subscription_1_name =     {
      virtual_network_1_name = "virtual_network_1_resource_group_name"
    }
}
```
## providers example
```
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.31.0"
    }
  }
provider "azurerm" {
  alias           = "subscription_1_name"
  subscription_id = "xxxxxxxx-xxxx-xxxx-xxxx-xxxxxxxxxxxx"
  features {}
}
}
```
## Module calls example
```
module "subscription_1_name" {
  for_each                       = local.subscription_juha
  source                         = "../../cicd_components/terraform/module_get_subnets"
  virtual_network_name           = each.key
  virtual_network_resource_group = each.value
  providers = {
    azurerm = azurerm.subscription_1_name
   }
}
```

## Module output usage
module will output list op subnet ip addresses that can be used in firewall policy with subscription name, virtual network name and subnet name.
Example:
```
...
source_addresses  = module.subscription_1_name["virtual_network_1_name"].subnet["subnet_1_name"]
...
```