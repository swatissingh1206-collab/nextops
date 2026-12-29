variable "nics" {
  description = "A map of network interfaces to create"
  type = map(object({
    nic_name                      = string
    location                      = string
    resource_group_name           = string
    subnet_id                     = string
    ip_configuration_name         = optional(string, "internal")
    private_ip_address_allocation = optional(string, "Dynamic")
    private_ip_address            = optional(string)
    tags                          = optional(map(string), {})
  }))

  validation {
    condition = alltrue([
      for k, v in var.nics : contains(["Dynamic", "Static"], v.private_ip_address_allocation)
    ])
    error_message = "private_ip_address_allocation must be either 'Dynamic' or 'Static'."
  }
}
