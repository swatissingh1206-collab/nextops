environment = "dev"

# Temporary credentials - update these manually before running terraform apply
admin_username = "nextopsuser"
admin_password = "ChangeMe@2026!"

rgs = {
  rg1 = {
    rg_name  = "rg-nextops-dev"
    location = "eastus"
  }
}

vnets = {
  vnet1 = {
    vnet_name     = "vnet-nextops-dev"
    rg_key        = "rg1"
    address_space = ["10.0.0.0/16"]
  }
}

snets = {
  snet1 = {
    snet_name        = "snet-frontend-dev"
    vnet_key         = "vnet1"
    rg_key           = "rg1"
    address_prefixes = ["10.0.1.0/24"]
  }
}

vms = {
  vm1 = {
    vm_name                         = "vm-nextops-dev-01"
    nic_name                        = "nic-nextops-dev-01"
    rg_key                          = "rg1"
    snet_key                        = "snet1"
    size                            = "Standard_B2s"
    os_disk_storage_account_type    = "Standard_LRS"
    disable_password_authentication = false
  }
}
