variable "location" {
    description = "The location where the resources will be created"
    default = "West US"
}
variable "resource_group_name" {
    description = "The name of the resource group"
    default = "demo-dev-rg"
}
variable "storage_account_name" {
    description = "The name of the storage account"
    default = "demosadev"
}
