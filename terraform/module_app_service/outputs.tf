locals {
  ouputs = {
    app_insights = azurerm_application_insights.app_insights
  }
}

output "resources" {
  description = "all resource outputs"
  value       = local.ouputs
}
