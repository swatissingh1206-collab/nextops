output "rg_ids" {
  description = "Map of resource group keys to resource group IDs"
  value       = { for k, v in azurerm_resource_group.rg : k => v.id }
}

output "rg_names" {
  description = "Map of resource group keys to resource group names"
  value       = { for k, v in azurerm_resource_group.rg : k => v.name }
}

output "rg_locations" {
  description = "Map of resource group keys to resource group locations"
  value       = { for k, v in azurerm_resource_group.rg : k => v.location }
}
