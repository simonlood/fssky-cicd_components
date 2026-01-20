data "azurerm_policy_definition" "function_app_slot" {
  display_name = "Function app slots should disable public network access"
}
data "azurerm_policy_definition" "key_vault_hsm" {
  display_name = "[Preview]: Azure Key Vault Managed HSM should disable public network access"
}
data "azurerm_policy_definition" "event_grid_topic" {
  display_name = "Azure Event Grid topics should disable public network access"
}
data "azurerm_policy_definition" "nic" {
  display_name = "Network interfaces should not have public IPs"
}
data "azurerm_policy_definition" "managed_disk" {
  display_name = "Managed disks should disable public network access"
}
data "azurerm_policy_definition" "file_sync" {
  display_name = "Public network access should be disabled for Azure File Sync"
}
data "azurerm_policy_definition" "signalir" {
  display_name = "Azure SignalR Service should disable public network access"
}
data "azurerm_policy_definition" "app_service_environment" {
  display_name = "App Service Environment apps should not be reachable over public internet"
}
data "azurerm_policy_definition" "key_vault" {
  display_name = "Azure Key Vault should disable public network access"
}
data "azurerm_policy_definition" "machine_learning" {
  display_name = "Azure Machine Learning Workspaces should disable public network access"
}
data "azurerm_policy_definition" "storage_account" {
  display_name = "Storage account public access should be disallowed"
}
data "azurerm_policy_definition" "databricks" {
  display_name = "Azure Databricks Clusters should disable public IP"
}
data "azurerm_policy_definition" "postgre_sql" {
  display_name = "Public network access should be disabled for PostgreSQL flexible servers"
}
data "azurerm_policy_definition" "log_analytics" {
  display_name = "Log Analytics workspaces should block log ingestion and querying from public networks"
}
data "azurerm_policy_definition" "application_insights" {
  display_name = "Application Insights components should block log ingestion and querying from public networks"
}
data "azurerm_policy_definition" "app_slot" {
  display_name = "App Service app slots should disable public network access"
}
data "azurerm_policy_definition" "automation_account" {
  display_name = "Automation accounts should disable public network access"
}
data "azurerm_policy_definition" "sql_managed_instance" {
  display_name = "Azure SQL Managed Instances should disable public network access"
}
data "azurerm_policy_definition" "virtual_desktop_hostpools" {
  display_name = "Azure Virtual Desktop hostpools should disable public network access only on session hosts"
}
data "azurerm_policy_definition" "mysql_flexible_server" {
  display_name = "Public network access should be disabled for MySQL flexible servers"
}
data "azurerm_policy_definition" "service_bus_namespace" {
  display_name = "Service Bus Namespaces should disable public network access"
}
data "azurerm_policy_definition" "container_apps_environment" {
  display_name = "Container Apps environment should disable public network access"
}
