data "azurerm_policy_definition" "audit_security_center_standard_deployment" {
  display_name = "Security Center standard pricing tier should be selected"
}

data "azurerm_policy_definition" "enable_defender_for_sql_server" {
  display_name = "Configure Azure Defender to be enabled on SQL servers"
}

data "azurerm_policy_definition" "enable_defender_for_classic_storage_account" {
  display_name = "Deploy Defender for Storage (Classic) on storage accounts"
}

data "azurerm_policy_definition" "enable_defender_log_export_to_log_analytics" {
  display_name = "Deploy export to Log Analytics workspace for Microsoft Defender for Cloud data"
}

data "azurerm_policy_definition" "configure_cspm_plan" {
  display_name = "Configure Microsoft Defender CSPM plan"
}

data "azurerm_policy_definition" "configure_microsoft_defender_for_servers_plan" {
  display_name = "Configure Microsoft Defender for Servers plan"
}

data "azurerm_policy_definition" "configure_microsoft_defender_for_key_vault_plan" {
  display_name = "Configure Microsoft Defender for Key Vault plan"
}

data "azurerm_policy_definition" "configure_microsoft_defender_for_resource_manager_plan" {
  display_name = "Configure Azure Defender for Resource Manager to be enabled"
}
