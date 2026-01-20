terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0"
      configuration_aliases = [
        azurerm.solution,
        azurerm.access_connector
      ] ## This enables the module to be called with different azurerms. Useful when deploying to multiple subscriptions from one scope
    }
    databricks = {
      source  = "databricks/databricks"
      version = "~> 1.0"
    }
  }
}
data "azurerm_client_config" "current" {}
