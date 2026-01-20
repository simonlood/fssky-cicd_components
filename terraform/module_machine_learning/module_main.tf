terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = ">= 3.27"
    }
  }
}

data "azurerm_client_config" "current" {}
# azurerm_subscription this gives full Azure resource ID for subscription.
data "azurerm_subscription" "current" {}
