output "vnet_ids" {
  description = "Map of virtual network keys to virtual network IDs"
  value       = { for k, v in azurerm_virtual_network.vnet : k => v.id }
}

output "vnet_names" {
  description = "Map of virtual network keys to virtual network names"
  value       = { for k, v in azurerm_virtual_network.vnet : k => v.name }
}
