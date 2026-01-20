parent_rg = {
  rg1 = {
    name     = "todorg"
    location = "West Europe"
  }
  # rg2 = {
  #     name = "nimarg"
  #     location = "westus"
  # }
}

parent_vnet = {
  vnet1 = {
    name                = "todovnet"
    location            = "West Europe"
    resource_group_name = "todorg"
    address_space       = ["10.0.0.0/16"]
  }
  # vnet2 = {
  #     name = "nimavnet"
  #     location = "westus"
  #     resource_group_name = "nimarg"
  #     address_space = ["10.0.0.0/16"]
  # }
}

parent_subnet = {
  subnet1 = {
    name                 = "frontendsubnet"
    resource_group_name  = "todorg"
    virtual_network_name = "todovnet"
    address_prefixes     = ["10.0.1.0/24"]
  }
  subnet2 = {
    name                 = "backendsubnet"
    resource_group_name  = "todorg"
    virtual_network_name = "todovnet"
    address_prefixes     = ["10.0.2.0/24"]
  }
}

parent_publicip = {
  pip1 = {
    name                = "frontendpip"
    resource_group_name = "todorg"
    location            = "West Europe"
    allocation_method   = "Static"
  }
  pip2 = {
    name                = "backendpip"
    resource_group_name = "todorg"
    location            = "West Europe"
    allocation_method   = "Static"
  }
}

parent_nic = {
  nic1 = {
    name                          = "frontendnic"
    location                      = "West Europe"
    resource_group_name           = "todorg"
    virtual_network_name          = "todovnet"
    subnate_name                  = "frontendsubnet"
    public_ip_name                = "frontendpip"
    ip_configuration_name         = "todoipconfig"
    private_ip_address_allocation = "Dynamic"

  }
  nic2 = {
    name                          = "backendnic"
    location                      = "West Europe"
    resource_group_name           = "todorg"
    virtual_network_name          = "todovnet"
    subnate_name                  = "backendsubnet"
    public_ip_name                = "backendpip"
    ip_configuration_name         = "nimaipconfig"
    private_ip_address_allocation = "Dynamic"
  }
}

parent_vm = {
  vm1 = {
    name                 = "frontendvm"
    resource_group_name  = "todorg"
    location             = "West Europe"
    virtual_network_name = "todovnet"
    subnate_name         = "frontendsubnet"
    public_ip_name       = "frontendpip"
    nic_name             = "frontendnic"
    size                 = "Standard_F2"
    admin_username       = "adminuser"
    admin_password       = "devopsinsider@123"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    publisher            = "Canonical"
    offer                = "0001-com-ubuntu-server-jammy"
    sku                  = "22_04-lts"
    version              = "latest"

  }

  vm2 = {
    name                 = "backendvm"
    resource_group_name  = "todorg"
    location             = "West Europe"
    virtual_network_name = "todovnet"
    subnate_name         = "backendsubnet"
    public_ip_name       = "backendpip"
    nic_name             = "backendnic"
    size                 = "Standard_F2"
    admin_username       = "adminuser"
    admin_password       = "devopsinsider@123"
    caching              = "ReadWrite"
    storage_account_type = "Standard_LRS"
    publisher            = "Canonical"
    offer                = "0001-com-ubuntu-server-focal"
    sku                  = "20_04-lts"
    version              = "latest"

  }
}



