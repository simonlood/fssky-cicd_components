# --- This resource keeps track of when the secrets have been last rotated. --- #
resource "time_rotating" "sp_secrets" {
  rotation_days = var.secret_rotation_time
  lifecycle {
    create_before_destroy = true
  }
}

# --- MS Graph Application for tenant --- #
data "azuread_service_principal" "msgraph" {
  client_id = data.azuread_application_published_app_ids.well_known.result.MicrosoftGraph
}

resource "azuread_application" "iac" {
  display_name = var.resource_names.landing_zone_cicd_app
  owners       = concat([data.azuread_client_config.current.object_id], var.spn_owners)
  tags         = ["hide"]

  dynamic "required_resource_access" {
    for_each = toset(var.spn_graph_api_application_permissions)
    content {
      resource_app_id = data.azuread_application_published_app_ids.well_known.result.MicrosoftGraph

      dynamic "resource_access" {
        for_each = toset(var.spn_graph_api_application_permissions)
        content {
          id   = data.azuread_service_principal.msgraph.app_role_ids[resource_access.value]
          type = "Role"
        }
      }
    }
  }
  lifecycle {
    prevent_destroy = false
  }
}
resource "azuread_service_principal" "iac" {
  client_id = azuread_application.iac.client_id
  owners    = concat([data.azuread_client_config.current.object_id], var.spn_owners)
  lifecycle {
    prevent_destroy = false
  }
}
resource "azuread_application_password" "iac" {
  count          = var.backend.key_vault_id != null ? 1 : 0
  application_id = azuread_application.iac.id
  display_name   = "terraform_managed"
  rotate_when_changed = {
    rotation = time_rotating.sp_secrets.id
  }
}

## rbac
resource "azurerm_role_assignment" "state_storage_iac_spn_contributor" {
  scope                = azurerm_storage_container.state_containers.id
  role_definition_name = "Storage Blob Data Contributor"
  principal_id         = azuread_service_principal.iac.object_id
}

resource "azurerm_role_assignment" "iac_owner" {
  scope                = var.landing_zone_type == "resource_group" ? azurerm_resource_group.landing_zone[0].id : data.azurerm_subscription.landing_zone.id
  role_definition_name = "Owner"
  principal_id         = azuread_service_principal.iac.object_id
}

resource "azurerm_role_assignment" "iac_network_contributor" {
  count                = var.network.feature_enabled ? 1 : 0
  scope                = azurerm_resource_group.vnet[0].id
  role_definition_name = "Network Contributor"
  principal_id         = azuread_service_principal.iac.object_id
}

# Additional SPN creations
resource "azuread_application" "additional" {
  for_each     = { for additional_cicd_spn in var.additional_cicd_spn : additional_cicd_spn.name => additional_cicd_spn }
  display_name = each.value.name
  owners       = concat([data.azuread_client_config.current.object_id], var.spn_owners)
  tags         = ["hide"]

  dynamic "required_resource_access" {
    for_each = toset(each.value.graph_api_application_permissions)
    content {
      resource_app_id = data.azuread_application_published_app_ids.well_known.result.MicrosoftGraph

      dynamic "resource_access" {
        for_each = toset(each.value.graph_api_application_permissions)
        content {
          id   = data.azuread_service_principal.msgraph.app_role_ids[resource_access.value]
          type = "Role"
        }
      }
    }
  }
  lifecycle {
    prevent_destroy = false
  }
}
resource "azuread_service_principal" "additional" {
  for_each  = { for additional_cicd_spn in var.additional_cicd_spn : additional_cicd_spn.name => additional_cicd_spn }
  client_id = azuread_application.additional[each.value.name].client_id
  owners    = concat([data.azuread_client_config.current.object_id], var.spn_owners)
  lifecycle {
    prevent_destroy = false
  }
}
resource "azuread_application_password" "additional" {
  for_each       = var.backend.key_vault_id != null ? { for additional_cicd_spn in var.additional_cicd_spn : additional_cicd_spn.name => additional_cicd_spn } : {}
  application_id = azuread_application.additional[each.value.name].id
  display_name   = "terraform_managed"
  rotate_when_changed = {
    rotation = time_rotating.sp_secrets.id
  }
}
