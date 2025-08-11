locals {
  common_tags = {

    assignment      = var.assignment
    name            = var.name
    expirationDate  = var.expirationDate
    environment     = var.environment
  }
}

resource "azurerm_log_analytics_workspace" "n01613635-log-analytics" {
  name                = var.log_analytics_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "PerGB2018"
  retention_in_days   = var.log_retention_days
  tags                = local.common_tags
}

resource "azurerm_recovery_services_vault" "n01613635-recovery-vault" {
  name                = var.recovery_vault_name
  location            = var.location
  resource_group_name = var.resource_group_name
  sku                 = "Standard"
  tags                = local.common_tags
}

resource "azurerm_storage_account" "n01613635-storage" {
  name                     = var.storage_account_name
  resource_group_name      = var.resource_group_name
  location                 = var.location
  account_tier             = "Standard"
  account_replication_type = "LRS"

  tags                     = local.common_tags
}

