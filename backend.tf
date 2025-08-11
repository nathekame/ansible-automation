terraform {
  backend "azurerm" {
    resource_group_name  = "tfstaten01613635RG"
    storage_account_name = "tfstaten01613635sa"
    container_name       = "tfstatefiles"
    key                  = "assignment1_terraform.tfstate"
  }
}

