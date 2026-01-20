terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
    }
  }
}

data "azurerm_management_group" "target" {
  name = var.management_group_name
}
