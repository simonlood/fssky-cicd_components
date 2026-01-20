terraform {
  required_providers {
    azurerm = {
      source                = "hashicorp/azurerm"
      configuration_aliases = [azurerm.landing_zone, azurerm.management, azurerm.connectivity, ]
    }
    azuread = {
      source  = "hashicorp/azuread"
      version = "~> 2.44"
    }
    azuredevops = {
      source  = "microsoft/azuredevops"
      version = "~> 1.0"
    }
  }
}

data "azuread_client_config" "current" {}
data "azuread_application_published_app_ids" "well_known" {}
data "azurerm_client_config" "current" {}
data "azurerm_subscription" "landing_zone" {
  provider = azurerm.landing_zone
}
