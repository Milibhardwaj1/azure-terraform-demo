variable "location" {
    description = "The location where the resources will be created"
    default = "West US"
}
variable "resource_group_name" {
    description = "The name of the resource group"
    default = "demo-dev-rg"
}
variable "vnet_name" {
    description = "The name of the virtual network"
    default = "demo-dev-vnet"
}
variable "subnet_name" {
    description = "The name of the subnet"
    default = "demo-dev-subnet"
}
