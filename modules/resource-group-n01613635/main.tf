
locals {
  tags = {
    assignment      = var.assignment
    name            = var.name
    expirationDate  = var.expirationDate
    environment     = var.environment
  }
}

resource "azurerm_resource_group" "rgroup-n01613635" {
  name     = "n01613635-rg"
  location = "East US"
  tags     = local.tags
}

