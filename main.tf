resource "azurerm_resource_group" "demo-rg"{
    name = var.resource_group_name
    location = var.location
}

module "networking" {
    source = "./modules/networking"
    location = var.location
    resource_group_name = var.resource_group_name
    vnet_name = var.vnet_name
    subnet_name = var.subnet_name
}

module "storage" {
    source = "./modules/storage"
    location = var.location
    resource_group_name = var.resource_group_name
    storage_account_name = var.storage_account_name
}

module "vm" {
    source = "./modules/vm"
    location = var.location
    resource_group_name = var.resource_group_name
    vm_name = var.vm_name
    admin_user = var.admin_user
    vm_size = var.vm_size
    nic_name = var.nic_name
    subnet_id = module.networking.subnet_id
}



