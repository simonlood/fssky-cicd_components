data "azurerm_policy_set_definition" "cis2" {
  display_name = "CIS Microsoft Azure Foundations Benchmark v2.0.0"
}

data "azurerm_policy_set_definition" "asb" {
  display_name = "Microsoft cloud security benchmark"
}
