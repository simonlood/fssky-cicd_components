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

provider "azurerm" {
  alias           = "connectivity"
  subscription_id = "8833d569-976c-4292-910e-7fd9230dfb69"
  features {}
}

## "Data" is used to expose resource properties. 
data "azurerm_subscription" "current" {}
data "azurerm_client_config" "current" {}