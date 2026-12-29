resource "azurerm_linux_virtual_machine" "vm" {
  for_each = var.vms

  name                            = each.value.vm_name
  resource_group_name             = each.value.resource_group_name
  location                        = each.value.location
  size                            = each.value.size
  admin_username                  = each.value.admin_username
  network_interface_ids           = each.value.network_interface_ids
  disable_password_authentication = each.value.disable_password_authentication
  admin_password                  = each.value.disable_password_authentication ? null : var.admin_password
  zone                            = each.value.zone

  dynamic "admin_ssh_key" {
    for_each = each.value.disable_password_authentication ? [1] : []
    content {
      username   = each.value.admin_username
      public_key = var.admin_ssh_public_key
    }
  }

  os_disk {
    name                 = "${each.value.vm_name}-osdisk"
    caching              = each.value.os_disk_caching
    storage_account_type = each.value.os_disk_storage_account_type
    disk_size_gb         = each.value.os_disk_size_gb
  }

  source_image_reference {
    publisher = each.value.image_publisher
    offer     = each.value.image_offer
    sku       = each.value.image_sku
    version   = each.value.image_version
  }

  tags = each.value.tags

  lifecycle {
    precondition {
      condition     = !each.value.disable_password_authentication || (var.admin_ssh_public_key != null && trimspace(var.admin_ssh_public_key) != "")
      error_message = "admin_ssh_public_key must be provided when disable_password_authentication is true for VM '${each.key}'."
    }

    precondition {
      condition     = each.value.disable_password_authentication || (var.admin_password != null && trimspace(var.admin_password) != "")
      error_message = "admin_password must be provided when disable_password_authentication is false for VM '${each.key}'."
    }
  }
}
