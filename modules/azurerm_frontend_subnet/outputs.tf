output "subnet_ids" {
  description = "Map of subnet keys to subnet IDs"
  value       = { for k, v in azurerm_subnet.snet : k => v.id }
}

output "subnet_names" {
  description = "Map of subnet keys to subnet names"
  value       = { for k, v in azurerm_subnet.snet : k => v.name }
}
