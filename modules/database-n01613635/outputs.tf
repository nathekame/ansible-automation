output "postgresql_server_name" {
  value       = azurerm_postgresql_flexible_server.n01613635-db.name
  description = "Name of the PostgreSQL server"
}

output "postgresql_fqdn" {
  value       = azurerm_postgresql_flexible_server.n01613635-db.fqdn
  description = "FQDN of the PostgreSQL server"
}

