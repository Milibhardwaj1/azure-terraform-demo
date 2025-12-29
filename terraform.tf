# We strongly recommend using the required_providers block to set the
# Azure Provider source and version being used
terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=4.1.0"
    }
  }
}

# Configure the Microsoft Azure Provider
provider "azurerm" {
  features {}
  client_id     = "xxxxxxx-748297b0e"
  client_secret = "xxxxxx-iJubS4"
  subscription_id = "xxxxxxx-xxxxxxxf5"
  tenant_id = "xxxxxxxxd170"

}