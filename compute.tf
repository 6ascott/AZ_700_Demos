#VM creation for US-East 

#public ip creation for VM 1
resource "azurerm_public_ip" "vm1_public_IP" {
  name = "vm1_public_ip"
  location = var.East
  resource_group_name = azurerm_resource_group.RG1.name
  allocation_method = "Static"
  sku = "Standard"
}

#nic 1 creation
resource "azurerm_network_interface" "vm1_nic" {
  name = "vm1_nic"
  location = var.East
  resource_group_name = azurerm_resource_group.RG1.name
  
  ip_configuration {
    name = "internal1"
    subnet_id = azurerm_subnet.Subnet-PublicServices.id
    private_ip_address_allocation = "Dynamic"
    public_ip_address_id = azurerm_public_ip.vm1_public_IP.id
  }
}

resource "azurerm_linux_virtual_machine" "vm1" {
    name = "East-vm-01"
    location = var.East
    resource_group_name = azurerm_resource_group.RG1.name
    size = "Standard_B1s"
    admin_username = "adminuser"
    network_interface_ids = [
        azurerm_public_ip.vm1_public_IP.id,
    ]

    admin_ssh_key {
      username = "adminuser"
      public_key = file("~/.ssh/id_rsa.pub")
    }

    os_disk {
      caching = "ReadWrite"
      storage_account_type = "Standard_LRS"
    }

    source_image_reference {
      publisher = "Canonical"
      offer = "0001-com-ubuntu-server-jammy"
      sku = "22_04-lts"
      version = "latest"
    }

  
}






