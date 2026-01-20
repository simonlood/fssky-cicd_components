locals {
    subnets = { for subnet in data.azurerm_subnet.subnet : subnet.name => subnet.address_prefixes }
}

output "subnet" {
  description = "A complex map containing subnets"
  value       = local.subnets
}
