variable "location" {
  type    = string
  default = "West US"
}

variable "resource_group_name" {
  type = string
  description = "The name of the resource group"
  default = "demo-dev-rg"
}

variable "vnet_name" {
    type = string
    description = "The name of the virtual network"
    default = "demo-dev-vnet"
}

variable "subnet_name" {
    type = string
    description = "The name of the subnet"
    default = "demo-dev-subnet" 
}

variable "nic_name" {
    type = string
    description = "The name of the network interface"
    default = "demo-dev-nic"
}
variable "admin_user" {
    type = string
    description = "The admin username for the virtual machine"
    default = "azureuser"
}
variable "vm_name" {
    type = string
    description = "The name of the virtual machine"
    default = "demo-dev-vm"
}
variable "vm_size" {
    type = string
    description = "The size of the virtual machine"
    default     = "Standard_DS1_v2"
}
variable "storage_account_name" {
    type = string
    description = "The name of the storage account"
    default = "demosadev"
}
variable "subnet_id" {
    type = string
    description = "The ID of the subnet"
    default = "subnet-0a1b2c3d4e5f67890"
  
}

