output "resource_group_name" {
  description = "Production resource group"
  value       = azurerm_resource_group.main.name
}

output "vnet_id" {
  description = "Production virtual network ID"
  value       = module.networking.vnet_id
}

output "subnet_id" {
  description = "Production subnet ID"
  value       = module.networking.subnet_id
}

output "nsg_id" {
  description = "Production NSG ID"
  value       = module.networking.nsg_id
}