variable "prefix" {
  type        = string
  description = "Name prefix for DB instance"
}

variable "location" {
  type        = string
  description = "Azure region"
}

variable "resource_group_name" {
  type        = string
  description = "Resource group name"
}

variable "db_name" {
  type        = string
  default     = "n01613635-db"
  description = "The name of the PostgreSQL database"
}

variable "db_admin_username" {
  type        = string
  description = "Admin username for PostgreSQL"
}

variable "db_admin_password" {
  type        = string
  description = "Admin password for PostgreSQL"
  sensitive   = true
}

variable "sku_name" {
  type        = string
  default     = "B_Standard_B1ms"
  description = "SKU name for the PostgreSQL instance"
}

variable "pg_version" {
  type        = string
  default     = "11"
  description = "PostgreSQL version"
}

variable "storage_mb" {
  type        = number
  default     = 32768
  description = "Max storage in MB (default 5GB)"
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

