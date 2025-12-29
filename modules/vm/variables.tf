variable "location" {
    description = "The location where the resources will be created"
    default = "East US"
}
variable "resource_group_name" {
    description = "The name of the resource group"
    default = "demo-dev-rg"
}
variable "nic_name" {
    description = "The name of the network interface"
    default = "demo-dev-nic"
}
variable "admin_user" {
    description = "The admin username for the virtual machine"
    default = "azureuser"
}
variable "vm_name" {
  description = "The name of the virtual machine"
  default = "demo-dev-vm"
}
variable "vm_size" {
  description = "The size of the virtual machine"
  default     = "Standard_DS1_v2"
  
}
variable "subnet_id" {
    description = "The ID of the subnet"
    default = "demo-dev-subnet"
}
