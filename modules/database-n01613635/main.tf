

locals {
  tags = {
    assignment      = var.assignment
    name            = var.name
    expirationDate  = var.expirationDate
    environment     = var.environment
  }
}


resource "azurerm_postgresql_flexible_server" "n01613635-db" {
  name                = "n01613635-postgresql"
  location            = var.location
  resource_group_name = var.resource_group_name

  administrator_login          = var.db_admin_username
  administrator_password = var.db_admin_password

  sku_name   = var.sku_name
  version    = var.pg_version
  storage_mb = var.storage_mb
  zone       = "3"

  auto_grow_enabled             = true
  backup_retention_days         = 7
  geo_redundant_backup_enabled  = false
  public_network_access_enabled = true

  tags = local.tags
}
