locals {
  common_tags = {
    project     = "nextops-dashboard"
    environment = var.environment
    managed_by  = "terraform"
  }

  rgs = {
    for k, v in var.rgs : k => merge(v, {
      tags = merge(local.common_tags, v.tags)
    })
  }

  vnets = {
    for k, v in var.vnets : k => {
      vnet_name           = v.vnet_name
      address_space       = v.address_space
      location            = coalesce(v.location, module.rgM.rg_locations[v.rg_key])
      resource_group_name = module.rgM.rg_names[v.rg_key]
      tags                = merge(local.common_tags, v.tags)
    }
  }

  snets = {
    for k, v in var.snets : k => {
      snet_name           = v.snet_name
      vnet_name           = module.vnetM.vnet_names[v.vnet_key]
      resource_group_name = module.rgM.rg_names[v.rg_key]
      address_prefixes    = v.address_prefixes
    }
  }

  nics = {
    for k, v in var.vms : k => {
      nic_name                      = v.nic_name
      location                      = coalesce(v.location, module.rgM.rg_locations[v.rg_key])
      resource_group_name           = module.rgM.rg_names[v.rg_key]
      subnet_id                     = module.snetM.subnet_ids[v.snet_key]
      ip_configuration_name         = v.ip_configuration_name
      private_ip_address_allocation = v.private_ip_address_allocation
      private_ip_address            = v.private_ip_address
      tags                          = merge(local.common_tags, v.tags)
    }
  }

  vms = {
    for k, v in var.vms : k => {
      vm_name                         = v.vm_name
      resource_group_name             = module.rgM.rg_names[v.rg_key]
      location                        = coalesce(v.location, module.rgM.rg_locations[v.rg_key])
      size                            = v.size
      admin_username                  = coalesce(v.admin_username, var.admin_username)
      network_interface_ids           = [module.nicM.nic_ids[k]]
      disable_password_authentication = v.disable_password_authentication
      zone                            = v.zone
      os_disk_caching                 = v.os_disk_caching
      os_disk_storage_account_type    = v.os_disk_storage_account_type
      os_disk_size_gb                 = v.os_disk_size_gb
      image_publisher                 = v.image_publisher
      image_offer                     = v.image_offer
      image_sku                       = v.image_sku
      image_version                   = v.image_version
      tags                            = merge(local.common_tags, v.tags)
    }
  }
}

module "rgM" {
  source = "../../modules/azurerm_resource_group"
  rgs    = local.rgs
}

module "vnetM" {
  source = "../../modules/azurerm_virtual_network"
  vnets  = local.vnets
}

module "snetM" {
  source = "../../modules/azurerm_frontend_subnet"
  snets  = local.snets
}

module "nicM" {
  source = "../../modules/azurerm_network_interface"
  nics   = local.nics
}

module "vmM" {
  source         = "../../modules/azurerm_linux_virtual_machine"
  vms            = local.vms
  admin_password = var.admin_password
}
