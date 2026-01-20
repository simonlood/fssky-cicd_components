resource "azurerm_monitor_metric_alert" "sqldb_highcpu" {
  for_each            = length(var.sql_database_ids) == 0 ? { for empty in var.sql_database_ids : empty => empty } : { for ag in var.action_groups : ag.name => ag.id }
  name                = replace(lower("tf_alertrule_${each.key}_sqldb_highcpu"), " ", "_")
  description         = "Alert when SQL CPU usage is greater than 90 %"
  resource_group_name = var.resource_group_name
  scopes              = var.sql_database_ids

  frequency   = "PT15M"
  window_size = "PT15M"
  severity    = 3

  criteria {
    metric_namespace = "Microsoft.Sql/servers/databases"
    metric_name      = "cpu_percent"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 90
  }

  action {
    action_group_id = each.value
  }
  lifecycle {
    ignore_changes = [tags]
  }
}

resource "azurerm_monitor_metric_alert" "sqldb_server_highmem" {
  for_each            = length(var.sql_database_ids) == 0 ? { for empty in var.sql_database_ids : empty => empty } : { for ag in var.action_groups : ag.name => ag.id }
  name                = replace(lower("tf_alertrule_${each.key}_sqldb_server_highmem"), " ", "_")
  description         = "Alert when SQL server Memory usage is greater than 90 %"
  resource_group_name = var.resource_group_name
  scopes              = var.sql_database_ids

  frequency   = "PT1M"
  window_size = "PT1M"
  severity    = 3

  criteria {
    metric_namespace = "Microsoft.Sql/servers/databases"
    metric_name      = "sqlserver_process_memory_percent"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 90
  }

  action {
    action_group_id = each.value
  }
  lifecycle {
    ignore_changes = [tags]
  }
}

resource "azurerm_monitor_metric_alert" "sqldb_instance_highmem" {
  for_each            = length(var.sql_database_ids) == 0 ? { for empty in var.sql_database_ids : empty => empty } : { for ag in var.action_groups : ag.name => ag.id }
  name                = replace(lower("tf_alertrule_${each.key}_sqldb_instance_highmem"), " ", "_")
  description         = "Alert when SQL instance Memory usage is greater than 90 %"
  resource_group_name = var.resource_group_name
  scopes              = var.sql_database_ids

  frequency   = "PT1M"
  window_size = "PT1M"
  severity    = 3

  criteria {
    metric_namespace = "Microsoft.Sql/servers/databases"
    metric_name      = "sql_instance_memory_percent"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 90
  }

  action {
    action_group_id = each.value
  }
  lifecycle {
    ignore_changes = [tags]
  }
}

resource "azurerm_monitor_metric_alert" "sqldb_dwu_highmem" {
  for_each            = length(var.sql_dwu_database_ids) == 0 ? { for empty in var.sql_dwu_database_ids : empty => empty } : { for ag in var.action_groups : ag.name => ag.id }
  name                = replace(lower("tf_alertrule_${each.key}_sqldb_dwu_highmem"), " ", "_")
  description         = "Alert when SQL Memory usage is greater than 90 %"
  resource_group_name = var.resource_group_name
  scopes              = var.sql_dwu_database_ids

  frequency   = "PT15M"
  window_size = "PT15M"
  severity    = 3

  criteria {
    metric_namespace = "Microsoft.Sql/servers/databases"
    metric_name      = "memory_usage_percent"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 90
  }

  action {
    action_group_id = each.value
  }
  lifecycle {
    ignore_changes = [tags]
  }
}

resource "azurerm_monitor_metric_alert" "sqldb_highdwu" {
  for_each            = length(var.sql_dwu_database_ids) == 0 ? { for empty in var.sql_dwu_database_ids : empty => empty } : { for ag in var.action_groups : ag.name => ag.id }
  name                = replace(lower("tf_alertrule_${each.key}_sqldb_highdwu"), " ", "_")
  description         = "Alert when SQL DWU usage is greater than 90 %"
  resource_group_name = var.resource_group_name
  scopes              = var.sql_dwu_database_ids

  frequency   = "PT15M"
  window_size = "PT15M"
  severity    = 3

  criteria {
    metric_namespace = "Microsoft.Sql/servers/databases"
    metric_name      = "dwu_consumption_percent"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 90
  }

  action {
    action_group_id = each.value
  }
  lifecycle {
    ignore_changes = [tags]
  }
}

resource "azurerm_monitor_metric_alert" "sqldb_highdtu" {
  for_each            = length(var.sql_dtu_database_ids) == 0 ? { for empty in var.sql_dtu_database_ids : empty => empty } : { for ag in var.action_groups : ag.name => ag.id }
  name                = replace(lower("tf_alertrule_${each.key}_sqldb_highdtu"), " ", "_")
  description         = "Alert when SQL DTU usage is greater than 90 %"
  resource_group_name = var.resource_group_name
  scopes              = var.sql_dtu_database_ids

  frequency   = "PT15M"
  window_size = "PT15M"
  severity    = 3

  criteria {
    metric_namespace = "Microsoft.Sql/servers/databases"
    metric_name      = "dtu_consumption_percent"
    aggregation      = "Average"
    operator         = "GreaterThan"
    threshold        = 90
  }

  action {
    action_group_id = each.value
  }
  lifecycle {
    ignore_changes = [tags]
  }
}
