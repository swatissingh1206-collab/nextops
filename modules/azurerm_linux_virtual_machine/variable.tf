variable "vms" {
  description = "A map of Linux virtual machines to create"
  type = map(object({
    vm_name                         = string
    resource_group_name             = string
    location                        = string
    size                            = optional(string, "Standard_B2s")
    admin_username                  = optional(string, "azureuser")
    network_interface_ids           = list(string)
    disable_password_authentication = optional(bool, true)
    zone                            = optional(string)
    os_disk_caching                 = optional(string, "ReadWrite")
    os_disk_storage_account_type    = optional(string, "Standard_LRS")
    os_disk_size_gb                 = optional(number, 30)
    image_publisher                 = optional(string, "Canonical")
    image_offer                     = optional(string, "0001-com-ubuntu-server-jammy")
    image_sku                       = optional(string, "22_04-lts-gen2")
    image_version                   = optional(string, "latest")
    tags                            = optional(map(string), {})
  }))

  validation {
    condition = alltrue([
      for k, v in var.vms : length(v.network_interface_ids) > 0
    ])
    error_message = "Each VM must have at least one network interface ID."
  }

  validation {
    condition = alltrue([
      for k, v in var.vms : contains(["None", "ReadOnly", "ReadWrite"], v.os_disk_caching)
    ])
    error_message = "os_disk_caching must be 'None', 'ReadOnly', or 'ReadWrite'."
  }
}

variable "admin_ssh_public_key" {
  description = "SSH public key for Linux VM authentication (required when disable_password_authentication is true)"
  type        = string
  default     = null
}

variable "admin_password" {
  description = "Admin password for Linux VM authentication (required when disable_password_authentication is false)."
  type        = string
  default     = null
  sensitive   = true
}
