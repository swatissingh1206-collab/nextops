output "vm_ids" {
  description = "Map of VM keys to virtual machine IDs"
  value       = { for k, v in azurerm_linux_virtual_machine.vm : k => v.id }
}

output "vm_names" {
  description = "Map of VM keys to virtual machine names"
  value       = { for k, v in azurerm_linux_virtual_machine.vm : k => v.name }
}

output "vm_private_ip_addresses" {
  description = "Map of VM keys to primary private IP addresses"
  value       = { for k, v in azurerm_linux_virtual_machine.vm : k => v.private_ip_address }
}
