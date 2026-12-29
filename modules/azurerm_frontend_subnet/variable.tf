variable "snets" {
  description = "A map of subnets to create"
  type = map(object({
    snet_name           = string
    vnet_name           = string
    resource_group_name = string
    address_prefixes    = list(string)
  }))
}
