### Naming rules for each resource can be checked from here: https://docs.microsoft.com/en-us/azure/azure-resource-manager/management/resource-name-rules
### Abbreviations use MS recommendation when possible https://docs.microsoft.com/en-us/azure/cloud-adoption-framework/ready/azure-best-practices/resource-abbreviations

locals {
  vending_machine_name_stubs = {
    # Key Vault Secrets
    keyvault_cicd_app_secret = var.create_core_compatible_names_for_vending_machine == true ? "cicd-lvl-4-secret" : "cicd-secret"
    keyvault_cicd_app_id     = var.create_core_compatible_names_for_vending_machine == true ? "cicd-lvl-4-app-id" : "cicd-app-id"
    # Networking
    vnet            = "vnet"
    vnet_peering    = "peer"
    hub_peering     = "peer-hub"
    vwan_connection = "con"
    route_table     = "rt"
    network_watcher = "nw"
    # Resource Groups
    landing_zone_rg = "rg"
    vnet_rg         = "rg-vnet"
    # SPN / Application registration
    landing_zone_cicd_app = var.create_core_compatible_names_for_vending_machine == true ? "cicd-level-4" : "cicd-app"
    # Storage
    landing_zone_state_container = "tfstate"
    # Budget
    budget = "budget"
    # DevOps
    service_connection = var.create_core_compatible_names_for_vending_machine == true ? "cicd-level-4" : "cicd-app"
    environment        = "az-cicd"
  }
}
