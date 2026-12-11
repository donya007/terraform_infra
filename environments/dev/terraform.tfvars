# This bloks conktains resource group code
rgs = {
  rg1 = {
    name     = "tcs-rg"
    location = "Central india"
  }
}


# This block contains Virtual Network code
vnets = {
  vnet-1 = {
    name          = "tcs-vnet"
    location      = "Central india"
    rg_name       = "tcs-rg"
    address_space = ["192.168.0.0/16"]
  }
}

# This block contains subnet code
snets = {
  snet1 = {
    nic_subnet       = "tcs-frontend-subnet"
    vnet_name        = "tcs-vnet"
    rg_name          = "tcs-rg"
    address_prefixes = ["192.168.1.0/24"]
  }

  snet2 = {
    nic_subnet       = "tcs-backend-subnet"
    vnet_name        = "tcs-vnet"
    rg_name          = "tcs-rg"
    address_prefixes = ["192.168.2.0/24"]
  }
}


# This block contains storage account code
chandni = {
  sa-1 = {
    1        = "pulkitdevopsinsiderssa"
    location = "Central India"
    rg_name  = "tcs-rg"
  }

  sa-2 = {
    1        = "ezazdevopsinsiderssa"
    location = "Central India"
    rg_name  = "tcs-rg"
  }
}


# This blocks contains public ips
pips = {
  pip-1 = {
    pip_name          = "frontend-pip"
    location          = "Central India"
    rg_name           = "tcs-rg"
    allocation_method = "Static"

  }


  # pip-2 = {
  #   pip_name          = "backendend-pip"
  #   location          = "Central India"
  #   rg_name           = "tcs-rg"
  #   allocation_method = "Static"
  # }
}


# This block contains network interface
nics = {
  nic1 = {
    nic_name = "tcs-frontend-nic"
    location = "Central India"
    rg_name  = "tcs-rg"
  }
}


#   nic2 = {
#     nic_name = "tcs-backend-nic"
#     location = "Central India"
#     rg_name  = "tcs-rg"
#   }
# }



# This block contains Linux Virtual machine
# vms = {
#   vm-1 = {
#     nic_name   = "tcs-frontend-nic"
#     vnet_name  = "tcs-vnet"
#     nic_subnet = "tcs-frontend-subnet"
#     pip_name   = "frontend-pip"


#     name           = "frontend-vm"
#     location       = "Central India"
#     rg_name        = "tcs-rg"
#     size           = "Standard_D2s_v3"
#     admin_username = "DevopsAdmin"
#     admin_password = "Devops@123"

#     publisher = "Canonical"
#     offer     = "ubuntu-24_04-lts"
#     sku       = "server"
#     version   = "latest"
#   }


  # vm-2 = {
  #   nic_name   = "tcs-backend-nic"
  #   vnet_name  = "tcs-vnet"
  #   nic_subnet = "tcs-backend-subnet"
  #   pip_name   = "backendend-pip"


  #   name           = "backend-vm"
  #   location       = "Central India"
  #   rg_name        = "tcs-rg"
  #   size           = "Standard_D2s_v3"
  #   admin_username = "DevopsAdmin"
  #   admin_password = "Devops@123"

  #   publisher = "Canonical"
  #   offer     = "ubuntu-24_04-lts"
  #   sku       = "server"
  #   version   = "latest"
  # }
# }
