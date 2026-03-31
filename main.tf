terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "=4.1.0"
    }
  }
}

provider "azurerm" {
  resource_provider_registrations = "none"
  features {}
  subscription_id = "11d040c1-d7fe-4546-9126-244e2d4389cc"
}

resource "azurerm_resource_group" "lab" {
  name     = "WindowsVM-group-tf"
  location = "Switzerland North"
  tags = {
    environment = "lab"
  }
}

resource "azurerm_virtual_network" "lab" {
  name                = "WindowsVM-vnet-tf"
  address_space       = ["10.0.0.0/24"] # ← rettet stavefejl
  location            = azurerm_resource_group.lab.location
  resource_group_name = azurerm_resource_group.lab.name
}

resource "azurerm_subnet" "default" { # ← tilføjet
  name                 = "default"
  resource_group_name  = azurerm_resource_group.lab.name
  virtual_network_name = azurerm_virtual_network.lab.name
  address_prefixes     = ["10.0.0.0/24"]
}