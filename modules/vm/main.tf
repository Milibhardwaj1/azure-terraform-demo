resource "azurerm_network_interface" "demo-nic" {
  name = var.nic_name
  location = var.location
  resource_group_name = var.resource_group_name
  ip_configuration {
    subnet_id = var.subnet_id
    name = "internal"
    private_ip_address_allocation = "dynamic"
  }
}

resource "azurerm_linux_virtual_machine" "demo-vm"{
    name = var.vm_name
    location = var.location
    resource_group_name = var.resource_group_name
    admin_username = var.admin_user
    size = var.vm_size
    network_interface_ids = [
        azurerm_network_interface.demo-nic.id
    ]
    admin_ssh_key {
        username = var.admin_user
        public_key = file("~/.ssh/id_ed25519.pub")
    }
    os_disk {
        caching = "ReadWrite"
        storage_account_type = "Standard_LRS"
    }
    source_image_reference {
    publisher = "Canonical"
    offer     = "UbuntuServer"
    sku       = "18.04-LTS"
    version   = "latest"
    }
}