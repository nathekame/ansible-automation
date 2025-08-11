variable "resource_group_name" {
  type        = string
  description = "Name of the Azure Resource Group"
 default      = "n01613635-rg"
}

variable "location" {
  type        = string
  description = "Azure region for all resources"
  default     = "East US"
}

variable "log_analytics_name" {
  type        = string
  description = "Name of the Log Analytics Workspace"
}

variable "log_retention_days" {
  type        = number
  default     = 30
  description = "Retention period (in days) for Log Analytics"
}

variable "recovery_vault_name" {
  type        = string
  description = "Name of the Recovery Services Vault"
}

variable "storage_account_name" {
  type        = string
  description = "Globally unique name for the Storage Account (must not be the backend one)"
}

variable "environment" {
  type        = string
  description = "Deployment environment"
}

variable "name" {
  type        = string
  description = "Owner of the infrastructure"
}

variable "assignment" {
  type        = string
  description = "Project name or ID"
}

variable "expirationDate" {
  type   = string
  description = "Expiration Date of Project"
}

