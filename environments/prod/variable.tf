variable "environment" {
  description = "Environment name (dev, qa, prod)"
  type        = string
}

variable "rgs" {
  description = "A map of resource groups to create"
  type = map(object({
    rg_name  = string
    location = string
    tags     = optional(map(string), {})
  }))
}

variable "vnets" {
  description = "A map of virtual networks to create"
  type = map(object({
    vnet_name     = string
    address_space = list(string)
    location      = optional(string)
    rg_key        = string
    tags          = optional(map(string), {})
  }))
}

variable "snets" {
  description = "A map of subnets to create"
  type = map(object({
    snet_name        = string
    vnet_key         = string
    rg_key           = string
    address_prefixes = list(string)
  }))
}

variable "vms" {
  description = "A map of virtual machines (and their NICs) to create"
  type = map(object({
    vm_name                         = string
    nic_name                        = string
    rg_key                          = string
    snet_key                        = string
    location                        = optional(string)
    size                            = optional(string, "Standard_D2s_v3")
    admin_username                  = optional(string)
    ip_configuration_name           = optional(string, "internal")
    private_ip_address_allocation   = optional(string, "Dynamic")
    private_ip_address              = optional(string)
    disable_password_authentication = optional(bool, false)
    zone                            = optional(string)
    os_disk_caching                 = optional(string, "ReadWrite")
    os_disk_storage_account_type    = optional(string, "Premium_LRS")
    os_disk_size_gb                 = optional(number, 30)
    image_publisher                 = optional(string, "Canonical")
    image_offer                     = optional(string, "0001-com-ubuntu-server-jammy")
    image_sku                       = optional(string, "22_04-lts-gen2")
    image_version                   = optional(string, "latest")
    tags                            = optional(map(string), {})
  }))
}

variable "admin_username" {
  description = "Admin username for Linux VMs."
  type        = string

  validation {
    condition     = trimspace(var.admin_username) != "" && !contains(["root", "admin", "administrator"], lower(var.admin_username))
    error_message = "admin_username must not be empty or a reserved Azure username (root, admin, administrator)."
  }
}

variable "admin_password" {
  description = "Admin password for Linux VMs (12-72 chars, Azure complexity rules apply)."
  type        = string
  sensitive   = true

  validation {
    condition     = length(var.admin_password) >= 12 && length(var.admin_password) <= 72
    error_message = "admin_password must be between 12 and 72 characters long for Azure Linux VMs."
  }
}
