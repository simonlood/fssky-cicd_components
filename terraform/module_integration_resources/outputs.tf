output "outputs" {
  description = "A complex map containing useful data for resources"
  value = {
    service_plan_workflow = azurerm_service_plan.workflow
    service_plan_linux    = azurerm_service_plan.linux
    service_plan_windows  = azurerm_service_plan.windows
    function_app_linux    = azurerm_linux_function_app.this
    function_app_windows  = azurerm_windows_function_app.this
    logic_app_standard    = azurerm_logic_app_standard.logic_app_standard
    application_insights  = azurerm_application_insights.app_insights
    storage_account_logs  = azurerm_storage_account.storage_account_logs
  }
}