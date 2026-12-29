environment = "qa"

# Temporary credentials - update these manually before running terraform apply
admin_username = "nextopsuser"
admin_password = "ChangeMe@2026!"

rgs = {
  rg1 = {
    rg_name  = "rg-nextops-qa"
    location = "eastus"
  }
}

vnets = {
  vnet1 = {
    vnet_name     = "vnet-nextops-qa"
    rg_key        = "rg1"
    address_space = ["10.1.0.0/16"]
  }
}

snets = {
  snet1 = {
    snet_name        = "snet-frontend-qa"
    vnet_key         = "vnet1"
    rg_key           = "rg1"
    address_prefixes = ["10.1.1.0/24"]
  }
}

vms = {
  vm1 = {
    vm_name                         = "vm-nextops-qa-01"
    nic_name                        = "nic-nextops-qa-01"
    rg_key                          = "rg1"
    snet_key                        = "snet1"
    size                            = "Standard_B2s"
    os_disk_storage_account_type    = "Standard_LRS"
    disable_password_authentication = false
  }
}
