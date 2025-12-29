
resource "azurerm_virtual_network" "demo-vnet"{
    name = var.vnet_name
    address_space = ["10.0.0.0/16"]
    location = var.location
    resource_group_name = var.resource_group_name
}
resource "azurerm_subnet" "public_subnet"{
    name = var.subnet_name
    address_prefixes = ["10.0.0.0/24"]
    virtual_network_name = var.vnet_name
    resource_group_name = var.resource_group_name
}
resource "azurerm_network_security_group" "demo-nsg" {
    name = "demo-nsg-dev"
    location = var.location
    resource_group_name = var.resource_group_name
  
}