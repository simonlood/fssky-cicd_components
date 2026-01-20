resource "azurerm_consumption_budget_resource_group" "landing_zone" {
  count             = var.budget.feature_enabled && var.landing_zone_type == "resource_group" ? 1 : 0
  provider          = azurerm.landing_zone
  name              = var.resource_names.budget
  resource_group_id = azurerm_resource_group.landing_zone[0].id
  amount            = var.budget.budget_amount
  time_grain        = var.budget.time_grain

  time_period {
    start_date = formatdate("YYYY-MM-01'T'hh:mm:ssZ", timestamp())
    end_date   = "2050-01-01T00:00:00Z"
  }

  notification {
    enabled   = true
    threshold = var.budget.first_budget_notification.threshold
    operator  = "GreaterThanOrEqualTo"

    contact_emails = var.budget.first_budget_notification.emails
    contact_groups = var.budget.first_budget_notification.contact_groups
    contact_roles  = var.budget.first_budget_notification.contact_roles
  }

  notification {
    enabled   = true
    threshold = var.budget.second_budget_notification.threshold
    operator  = "GreaterThanOrEqualTo"

    contact_emails = var.budget.second_budget_notification.emails
    contact_groups = var.budget.second_budget_notification.contact_groups
    contact_roles  = var.budget.second_budget_notification.contact_roles
  }

  lifecycle {
    ignore_changes = [
      time_period,
    ]
  }
}

resource "azurerm_consumption_budget_subscription" "landing_zone" {
  count           = var.budget.feature_enabled && var.landing_zone_type == "subscription" ? 1 : 0
  provider        = azurerm.landing_zone
  name            = var.resource_names.budget
  subscription_id = data.azurerm_subscription.landing_zone.id
  amount          = var.budget.budget_amount
  time_grain      = var.budget.time_grain

  time_period {
    start_date = formatdate("YYYY-MM-01'T'hh:mm:ssZ", timestamp())
    end_date   = "2050-01-01T00:00:00Z"
  }

  notification {
    enabled        = true
    threshold      = var.budget.first_budget_notification.threshold
    operator       = var.budget.first_budget_notification.operator
    threshold_type = var.budget.first_budget_notification.threshold_type

    contact_emails = var.budget.first_budget_notification.emails
    contact_groups = var.budget.first_budget_notification.contact_groups
    contact_roles  = var.budget.first_budget_notification.contact_roles
  }

  notification {
    enabled        = true
    threshold      = var.budget.second_budget_notification.threshold
    operator       = var.budget.second_budget_notification.operator
    threshold_type = var.budget.second_budget_notification.threshold_type

    contact_emails = var.budget.second_budget_notification.emails
    contact_groups = var.budget.second_budget_notification.contact_groups
    contact_roles  = var.budget.second_budget_notification.contact_roles
  }

  lifecycle {
    ignore_changes = [
      time_period,
    ]
  }
}
