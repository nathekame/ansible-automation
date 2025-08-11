output "log_analytics_workspace_name" {
  value       = azurerm_log_analytics_workspace.n01613635-log-analytics.name
  description = "Name of the Log Analytics Workspace"
}

output "recovery_services_vault_name" {
  value       = azurerm_recovery_services_vault.n01613635-recovery-vault.name
  description = "Name of the Recovery Services Vault"
}

output "storage_account_name" {
  value       = azurerm_storage_account.n01613635-storage.name
  description = "Name of the Storage Account"
}

output "storage_account_blob_endpoint" {
  value       = azurerm_storage_account.n01613635-storage.primary_blob_endpoint
  description = "Blob endpoint URI of the storage account used for boot diagnostics"
}
