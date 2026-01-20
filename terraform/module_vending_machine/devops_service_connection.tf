data "azurerm_subscription" "current" {}

resource "azuredevops_serviceendpoint_azurerm" "deployment_environment_credential" {
  count                                  = var.devops.feature_enabled ? 1 : 0
  project_id                             = var.devops.project_id
  service_endpoint_name                  = var.resource_names.service_connection
  description                            = "Managed by Terraform."
  service_endpoint_authentication_scheme = "WorkloadIdentityFederation"
  environment                            = "AzureCloud"
  credentials {
    serviceprincipalid = azuread_application.iac.client_id
  }
  azurerm_spn_tenantid      = data.azurerm_client_config.current.tenant_id
  azurerm_subscription_id   = data.azurerm_subscription.landing_zone.subscription_id
  azurerm_subscription_name = data.azurerm_subscription.landing_zone.display_name
}

resource "azuread_application_federated_identity_credential" "iac_oidc" {
  count          = var.devops.feature_enabled ? 1 : 0
  display_name   = "iac-oidc-credential"
  application_id = azuread_application.iac.id
  audiences      = ["api://AzureADTokenExchange"]
  issuer         = azuredevops_serviceendpoint_azurerm.deployment_environment_credential[0].workload_identity_federation_issuer
  subject        = azuredevops_serviceendpoint_azurerm.deployment_environment_credential[0].workload_identity_federation_subject
}
