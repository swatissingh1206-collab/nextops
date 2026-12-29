output "resource_group_names" {
  description = "Created resource group names"
  value       = module.rgM.rg_names
}

output "vnet_ids" {
  description = "Created virtual network IDs"
  value       = module.vnetM.vnet_ids
}

output "subnet_ids" {
  description = "Created subnet IDs"
  value       = module.snetM.subnet_ids
}

output "vm_ids" {
  description = "Created virtual machine IDs"
  value       = module.vmM.vm_ids
}

output "vm_names" {
  description = "Created virtual machine names"
  value       = module.vmM.vm_names
}

output "vm_private_ip_addresses" {
  description = "Private IP addresses of created virtual machines"
  value       = module.vmM.vm_private_ip_addresses
}
